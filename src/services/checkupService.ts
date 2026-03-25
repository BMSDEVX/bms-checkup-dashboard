// =============================================================================
// BMS Checkup Dashboard - Checkup Service
// SQL queries for health checkup data from HOSxP tables
// Verified against Delphi_Checkup source code
// =============================================================================

import { executeSqlViaApi } from '@/services/bmsSession';
import { queryBuilder } from '@/services/queryBuilder';
import type {
  ConnectionConfig,
  CheckupSummary,
  CheckupVisit,
  AbnormalResult,
  BpClassification,
  AbnormalLabItem,
  StationStatus,
  ProgramStat,
  CompanyStat,
  CheckupDemographic,
  CheckupTrend,
  LabGroupSummary,
  HourlyCheckup,
  CheckupOverviewStats,
} from '@/types';

// ---------------------------------------------------------------------------
// Internal helper
// ---------------------------------------------------------------------------

let _config: ConnectionConfig | null = null;

export function setCheckupConfig(config: ConnectionConfig) {
  _config = config;
}

function getConfig(): ConnectionConfig {
  if (!_config) throw new Error('Checkup service not configured. Call setCheckupConfig first.');
  return _config;
}

async function query(sql: string) {
  const config = getConfig();
  return executeSqlViaApi(sql, config);
}

// ---------------------------------------------------------------------------
// US1: Today's Overview
// ---------------------------------------------------------------------------

export async function getCheckupSummary(): Promise<CheckupSummary> {
  const config = getConfig();
  const today = queryBuilder.currentDate(config.databaseType);

  // Checkup visits are identified by having a record in ckup_ovst (join by vn)
  const [regRes, completedRes, abnormalRes] = await Promise.all([
    query(`
      SELECT COUNT(DISTINCT co.vn) AS total
      FROM ckup_ovst co
      INNER JOIN ovst o ON o.vn = co.vn
      WHERE DATE(o.vstdate) = ${today}
    `),
    query(`
      SELECT COUNT(DISTINCT co.vn) AS total
      FROM ckup_ovst co
      INNER JOIN ovst o ON o.vn = co.vn
      WHERE DATE(o.vstdate) = ${today}
        AND co.ckup_visit_status_type_id = 4
    `),
    query(`
      SELECT COUNT(DISTINCT lo.lab_order_number) AS total
      FROM lab_order lo
      INNER JOIN lab_head lh ON lh.lab_order_number = lo.lab_order_number
      INNER JOIN ovst o ON o.vn = lh.vn
      WHERE DATE(o.vstdate) = ${today}
        AND lh.form_name LIKE 'CHECKUP%'
        AND lo.abnormal_result IS NOT NULL AND lo.abnormal_result != ''
        AND lo.confirm = 'Y'
    `),
  ]);

  const totalRegistered = Number(regRes.data?.[0]?.['total'] ?? 0);
  const totalCompleted = Number(completedRes.data?.[0]?.['total'] ?? 0);
  const totalAbnormal = Number(abnormalRes.data?.[0]?.['total'] ?? 0);

  return {
    totalRegistered,
    totalCompleted,
    totalWaiting: totalRegistered - totalCompleted,
    totalAbnormal,
    timestamp: new Date(),
  };
}

export async function getTodayCheckupVisits(): Promise<CheckupVisit[]> {
  const config = getConfig();
  const today = queryBuilder.currentDate(config.databaseType);
  const age = queryBuilder.ageCalc(config.databaseType, 'pt.birthday');

  const res = await query(`
    SELECT o.vn, o.hn,
      CONCAT(pt.pname, pt.fname, ' ', pt.lname) AS patient_name,
      ${age} AS age,
      CASE WHEN pt.sex = '1' THEN 'ชาย' ELSE 'หญิง' END AS sex,
      ${queryBuilder.dateFormat(config.databaseType, 'o.vstdate', '%Y-%m-%d')} AS vstdate,
      o.vsttime,
      COALESCE(cp.ckup_prog_name, '-') AS program_name,
      COALESCE(cc.ckup_comp_name, '-') AS company_name,
      COALESCE(vst.ckup_visit_status_type_name, 'รอตรวจ') AS status
    FROM ckup_ovst co
    INNER JOIN ovst o ON o.vn = co.vn
    INNER JOIN patient pt ON pt.hn = o.hn
    LEFT JOIN ckup_prog cp ON cp.ckup_prog_id = co.ckup_prog_id
    LEFT JOIN ckup_patient_comp cpc ON cpc.hn = o.hn
    LEFT JOIN ckup_comp cc ON cc.ckup_comp_id = cpc.ckup_comp_id
    LEFT JOIN ckup_visit_status_type vst ON vst.ckup_visit_status_type_id = co.ckup_visit_status_type_id
    WHERE DATE(o.vstdate) = ${today}
    ORDER BY o.vsttime DESC
    LIMIT 50
  `);

  return (res.data ?? []).map((row) => ({
    vn: String(row['vn'] ?? ''),
    hn: String(row['hn'] ?? ''),
    patientName: String(row['patient_name'] ?? ''),
    age: Number(row['age'] ?? 0),
    sex: String(row['sex'] ?? ''),
    vstdate: String(row['vstdate'] ?? ''),
    vsttime: String(row['vsttime'] ?? ''),
    programName: String(row['program_name'] ?? '-'),
    companyName: String(row['company_name'] ?? '-'),
    status: String(row['status'] ?? 'รอตรวจ'),
  }));
}

export async function getHourlyCheckupDistribution(): Promise<HourlyCheckup[]> {
  const config = getConfig();
  const today = queryBuilder.currentDate(config.databaseType);
  const hour = queryBuilder.hourExtract(config.databaseType, 'o.vsttime');

  const res = await query(`
    SELECT ${hour} AS hr, COUNT(*) AS cnt
    FROM ckup_ovst co
    INNER JOIN ovst o ON o.vn = co.vn
    WHERE DATE(o.vstdate) = ${today}
    GROUP BY ${hour}
    ORDER BY hr
  `);

  return (res.data ?? []).map((row) => ({
    hour: Number(row['hr'] ?? 0),
    count: Number(row['cnt'] ?? 0),
  }));
}

// ---------------------------------------------------------------------------
// US2: Abnormal Results
// ---------------------------------------------------------------------------

export async function getBpClassification(): Promise<BpClassification[]> {
  const config = getConfig();
  const today = queryBuilder.currentDate(config.databaseType);

  // Use opdscreen_bp joined via ovst for all checkup visits today
  const res = await query(`
    SELECT
      CASE
        WHEN bp.bps < 120 AND bp.bpd < 80 THEN 'ปกติ'
        WHEN bp.bps BETWEEN 120 AND 129 AND bp.bpd < 80 THEN 'สูงเล็กน้อย'
        WHEN bp.bps BETWEEN 130 AND 139 OR bp.bpd BETWEEN 80 AND 89 THEN 'ความดันสูงระดับ 1'
        WHEN bp.bps >= 140 OR bp.bpd >= 90 THEN 'ความดันสูงระดับ 2'
        ELSE 'ไม่ระบุ'
      END AS bp_level,
      COUNT(*) AS cnt
    FROM opdscreen_bp bp
    INNER JOIN ckup_ovst co ON co.vn = bp.vn
    INNER JOIN ovst o ON o.vn = co.vn
    WHERE DATE(o.vstdate) = ${today}
      AND bp.bps > 0 AND bp.bpd > 0
    GROUP BY bp_level
    ORDER BY cnt DESC
  `);

  const colorMap: Record<string, string> = {
    'ปกติ': '#22c55e',
    'สูงเล็กน้อย': '#f59e0b',
    'ความดันสูงระดับ 1': '#f97316',
    'ความดันสูงระดับ 2': '#ef4444',
    'ไม่ระบุ': '#94a3b8',
  };

  return (res.data ?? []).map((row) => {
    const level = String(row['bp_level'] ?? 'ไม่ระบุ');
    return {
      level,
      count: Number(row['cnt'] ?? 0),
      color: colorMap[level] ?? '#94a3b8',
    };
  });
}

export async function getAbnormalLabItems(): Promise<AbnormalLabItem[]> {
  const config = getConfig();
  const startDate = queryBuilder.dateSubtract(config.databaseType, 30);

  const res = await query(`
    SELECT
      i.lab_items_name AS lab_name,
      SUM(CASE WHEN lo.abnormal_result IS NOT NULL AND lo.abnormal_result != '' THEN 1 ELSE 0 END) AS abnormal_count,
      COUNT(*) AS total_count
    FROM lab_order lo
    INNER JOIN lab_head lh ON lh.lab_order_number = lo.lab_order_number
    INNER JOIN lab_items i ON i.lab_items_code = lo.lab_items_code
    INNER JOIN ovst o ON o.vn = lh.vn
    INNER JOIN ckup_ovst co ON co.vn = o.vn
    WHERE lh.form_name LIKE 'CHECKUP%'
      AND lo.confirm = 'Y'
      AND DATE(o.vstdate) >= ${startDate}
    GROUP BY i.lab_items_code, i.lab_items_name
    HAVING abnormal_count > 0
    ORDER BY abnormal_count DESC
    LIMIT 15
  `);

  return (res.data ?? []).map((row) => {
    const abnormalCount = Number(row['abnormal_count'] ?? 0);
    const totalCount = Number(row['total_count'] ?? 1);
    return {
      labName: String(row['lab_name'] ?? ''),
      abnormalCount,
      totalCount,
      abnormalPercent: Math.round((abnormalCount / totalCount) * 100),
    };
  });
}

export async function getAbnormalResultSummary(): Promise<AbnormalResult[]> {
  const config = getConfig();
  const today = queryBuilder.currentDate(config.databaseType);

  const [bpRes, labRes] = await Promise.all([
    query(`
      SELECT
        COUNT(*) AS total,
        SUM(CASE WHEN bp.bps >= 140 OR bp.bpd >= 90 THEN 1 ELSE 0 END) AS high_bp
      FROM opdscreen_bp bp
      INNER JOIN ckup_ovst co ON co.vn = bp.vn
      INNER JOIN ovst o ON o.vn = co.vn
      WHERE DATE(o.vstdate) = ${today} AND bp.bps > 0
    `),
    query(`
      SELECT
        COUNT(*) AS total,
        SUM(CASE WHEN lo.abnormal_result IS NOT NULL AND lo.abnormal_result != '' THEN 1 ELSE 0 END) AS abnormal
      FROM lab_order lo
      INNER JOIN lab_head lh ON lh.lab_order_number = lo.lab_order_number
      INNER JOIN ckup_ovst co ON co.vn = lh.vn
      INNER JOIN ovst o ON o.vn = co.vn
      WHERE DATE(o.vstdate) = ${today}
        AND lh.form_name LIKE 'CHECKUP%'
        AND lo.confirm = 'Y'
    `),
  ]);

  const bpTotal = Number(bpRes.data?.[0]?.['total'] ?? 0);
  const highBp = Number(bpRes.data?.[0]?.['high_bp'] ?? 0);
  const labTotal = Number(labRes.data?.[0]?.['total'] ?? 0);
  const labAbnormal = Number(labRes.data?.[0]?.['abnormal'] ?? 0);

  return [
    {
      category: 'ความดันโลหิตสูง',
      count: highBp,
      percentage: bpTotal > 0 ? Math.round((highBp / bpTotal) * 100) : 0,
    },
    {
      category: 'ผล Lab ผิดปกติ',
      count: labAbnormal,
      percentage: labTotal > 0 ? Math.round((labAbnormal / labTotal) * 100) : 0,
    },
  ];
}

export async function getLabGroupSummary(): Promise<LabGroupSummary[]> {
  const config = getConfig();
  const startDate = queryBuilder.dateSubtract(config.databaseType, 30);

  const res = await query(`
    SELECT
      los.lab_name AS group_name,
      SUM(CASE WHEN lo.abnormal_result IS NULL OR lo.abnormal_result = '' THEN 1 ELSE 0 END) AS normal_count,
      SUM(CASE WHEN lo.abnormal_result IS NOT NULL AND lo.abnormal_result != '' THEN 1 ELSE 0 END) AS abnormal_count,
      COUNT(*) AS total_count
    FROM lab_order lo
    INNER JOIN lab_head lh ON lh.lab_order_number = lo.lab_order_number
    INNER JOIN lab_order_service los ON los.lab_order_number = lh.lab_order_number
    INNER JOIN ckup_ovst co ON co.vn = lh.vn
    INNER JOIN ovst o ON o.vn = co.vn
    WHERE lh.form_name LIKE 'CHECKUP%'
      AND lo.confirm = 'Y'
      AND DATE(o.vstdate) >= ${startDate}
    GROUP BY los.lab_name
    ORDER BY abnormal_count DESC
    LIMIT 10
  `);

  return (res.data ?? []).map((row) => ({
    groupName: String(row['group_name'] ?? ''),
    normalCount: Number(row['normal_count'] ?? 0),
    abnormalCount: Number(row['abnormal_count'] ?? 0),
    totalCount: Number(row['total_count'] ?? 0),
  }));
}

// ---------------------------------------------------------------------------
// US3: Station Tracking
// ---------------------------------------------------------------------------

export async function getStationStatus(): Promise<StationStatus[]> {
  const config = getConfig();
  const today = queryBuilder.currentDate(config.databaseType);

  const res = await query(`
    SELECT
      cs.ckup_service_name AS service_name,
      SUM(CASE WHEN cms.ckup_medical_stamp_check = 'Y' THEN 1 ELSE 0 END) AS completed,
      SUM(CASE WHEN cms.ckup_medical_stamp_check IS NULL OR cms.ckup_medical_stamp_check != 'Y' THEN 1 ELSE 0 END) AS pending
    FROM ckup_ovst co
    INNER JOIN ovst o ON o.vn = co.vn
    INNER JOIN ckup_prog_service cps ON cps.ckup_prog_id = co.ckup_prog_id
    INNER JOIN ckup_service cs ON cs.ckup_service_id = cps.ckup_service_id
    LEFT JOIN ckup_medical_stamp cms ON cms.vn = co.vn AND cms.ckup_service_id = cs.ckup_service_id
    WHERE DATE(o.vstdate) = ${today}
    GROUP BY cs.ckup_service_name
    ORDER BY completed DESC
  `);

  return (res.data ?? []).map((row) => {
    const completed = Number(row['completed'] ?? 0);
    const pending = Number(row['pending'] ?? 0);
    const total = completed + pending;
    return {
      serviceName: String(row['service_name'] ?? ''),
      completed,
      pending,
      total,
      completionRate: total > 0 ? Math.round((completed / total) * 100) : 0,
    };
  });
}

// ---------------------------------------------------------------------------
// US4: Program & Company Stats
// ---------------------------------------------------------------------------

export async function getProgramStats(): Promise<ProgramStat[]> {
  const config = getConfig();
  const startDate = queryBuilder.dateSubtract(config.databaseType, 90);

  const res = await query(`
    SELECT
      cp.ckup_prog_name AS program_name,
      COUNT(DISTINCT co.vn) AS total_participants,
      SUM(CASE WHEN co.ckup_visit_status_type_id = 4 THEN 1 ELSE 0 END) AS completed,
      SUM(CASE WHEN co.ckup_visit_status_type_id != 4 OR co.ckup_visit_status_type_id IS NULL THEN 1 ELSE 0 END) AS pending
    FROM ckup_ovst co
    INNER JOIN ovst o ON o.vn = co.vn
    INNER JOIN ckup_prog cp ON cp.ckup_prog_id = co.ckup_prog_id
    WHERE DATE(o.vstdate) >= ${startDate}
    GROUP BY cp.ckup_prog_name
    ORDER BY total_participants DESC
    LIMIT 20
  `);

  return (res.data ?? []).map((row) => ({
    programName: String(row['program_name'] ?? ''),
    totalParticipants: Number(row['total_participants'] ?? 0),
    completed: Number(row['completed'] ?? 0),
    pending: Number(row['pending'] ?? 0),
  }));
}

export async function getCompanyStats(): Promise<CompanyStat[]> {
  const config = getConfig();
  const startDate = queryBuilder.dateSubtract(config.databaseType, 90);

  const res = await query(`
    SELECT
      cc.ckup_comp_name AS company_name,
      COUNT(DISTINCT cpc.hn) AS total_employees,
      COUNT(DISTINCT co.vn) AS checked_up,
      COUNT(DISTINCT CASE WHEN lo.abnormal_result IS NOT NULL AND lo.abnormal_result != '' THEN lo.lab_order_number END) AS abnormal_count
    FROM ckup_comp cc
    LEFT JOIN ckup_patient_comp cpc ON cpc.ckup_comp_id = cc.ckup_comp_id
    LEFT JOIN ckup_ovst co ON co.vn IN (SELECT o2.vn FROM ovst o2 WHERE o2.hn = cpc.hn AND DATE(o2.vstdate) >= ${startDate})
    LEFT JOIN lab_head lh ON lh.vn = co.vn AND lh.form_name LIKE 'CHECKUP%'
    LEFT JOIN lab_order lo ON lo.lab_order_number = lh.lab_order_number AND lo.confirm = 'Y'
    WHERE cc.ckup_comp_name IS NOT NULL AND cc.ckup_comp_name != ''
    GROUP BY cc.ckup_comp_name
    ORDER BY total_employees DESC
    LIMIT 20
  `);

  return (res.data ?? []).map((row) => ({
    companyName: String(row['company_name'] ?? ''),
    totalEmployees: Number(row['total_employees'] ?? 0),
    checkedUp: Number(row['checked_up'] ?? 0),
    abnormalCount: Number(row['abnormal_count'] ?? 0),
  }));
}

// ---------------------------------------------------------------------------
// Demographics & Trends
// ---------------------------------------------------------------------------

export async function getCheckupDemographics(): Promise<CheckupDemographic[]> {
  const config = getConfig();
  const age = queryBuilder.ageCalc(config.databaseType, 'pt.birthday');
  const startDate = queryBuilder.dateSubtract(config.databaseType, 90);

  const res = await query(`
    SELECT
      CASE
        WHEN ${age} < 20 THEN 'ต่ำกว่า 20'
        WHEN ${age} BETWEEN 20 AND 29 THEN '20-29'
        WHEN ${age} BETWEEN 30 AND 39 THEN '30-39'
        WHEN ${age} BETWEEN 40 AND 49 THEN '40-49'
        WHEN ${age} BETWEEN 50 AND 59 THEN '50-59'
        WHEN ${age} >= 60 THEN '60 ขึ้นไป'
      END AS age_group,
      SUM(CASE WHEN pt.sex = '1' THEN 1 ELSE 0 END) AS male,
      SUM(CASE WHEN pt.sex = '2' THEN 1 ELSE 0 END) AS female,
      COUNT(*) AS total
    FROM ckup_ovst co
    INNER JOIN ovst o ON o.vn = co.vn
    INNER JOIN patient pt ON pt.hn = o.hn
    WHERE DATE(o.vstdate) >= ${startDate}
    GROUP BY age_group
    ORDER BY age_group
  `);

  return (res.data ?? []).map((row) => ({
    group: String(row['age_group'] ?? ''),
    male: Number(row['male'] ?? 0),
    female: Number(row['female'] ?? 0),
    total: Number(row['total'] ?? 0),
  }));
}

export async function getCheckupTrend(days: number = 30): Promise<CheckupTrend[]> {
  const config = getConfig();
  const startDate = queryBuilder.dateSubtract(config.databaseType, days);
  const dateFmt = queryBuilder.dateFormat(config.databaseType, 'o.vstdate', '%Y-%m-%d');

  const res = await query(`
    SELECT ${dateFmt} AS visit_date, COUNT(*) AS cnt
    FROM ckup_ovst co
    INNER JOIN ovst o ON o.vn = co.vn
    WHERE DATE(o.vstdate) >= ${startDate}
    GROUP BY visit_date
    ORDER BY visit_date
  `);

  return (res.data ?? []).map((row) => ({
    date: String(row['visit_date'] ?? ''),
    count: Number(row['cnt'] ?? 0),
  }));
}

export async function getCheckupOverviewStats(): Promise<CheckupOverviewStats> {
  const config = getConfig();
  const today = queryBuilder.currentDate(config.databaseType);
  const dateFmt = queryBuilder.dateFormat(config.databaseType, 'o.vstdate', '%Y-%m');
  const currentMonth = queryBuilder.dateFormat(config.databaseType, `${today}`, '%Y-%m');

  const [todayRes, monthRes, lastMonthRes, progRes, compRes] = await Promise.all([
    query(`
      SELECT COUNT(*) AS cnt
      FROM ckup_ovst co
      INNER JOIN ovst o ON o.vn = co.vn
      WHERE DATE(o.vstdate) = ${today}
    `),
    query(`
      SELECT COUNT(*) AS cnt, COUNT(DISTINCT DATE(o.vstdate)) AS days
      FROM ckup_ovst co
      INNER JOIN ovst o ON o.vn = co.vn
      WHERE ${dateFmt} = ${currentMonth}
    `),
    query(`
      SELECT COUNT(*) AS cnt
      FROM ckup_ovst co
      INNER JOIN ovst o ON o.vn = co.vn
      WHERE ${dateFmt} = ${queryBuilder.dateFormat(config.databaseType, queryBuilder.dateSubtract(config.databaseType, 30), '%Y-%m')}
    `),
    query(`SELECT COUNT(*) AS cnt FROM ckup_prog WHERE ckup_prog_active = 'Y'`),
    query(`SELECT COUNT(*) AS cnt FROM ckup_comp WHERE ckup_comp_name IS NOT NULL AND ckup_comp_name != ''`),
  ]);

  const thisMonthCount = Number(monthRes.data?.[0]?.['cnt'] ?? 0);
  const daysCount = Number(monthRes.data?.[0]?.['days'] ?? 1);

  return {
    totalCheckupsToday: Number(todayRes.data?.[0]?.['cnt'] ?? 0),
    totalCheckupsThisMonth: thisMonthCount,
    totalCheckupsLastMonth: Number(lastMonthRes.data?.[0]?.['cnt'] ?? 0),
    avgDailyThisMonth: daysCount > 0 ? Math.round(thisMonthCount / daysCount) : 0,
    totalPrograms: Number(progRes.data?.[0]?.['cnt'] ?? 0),
    totalCompanies: Number(compRes.data?.[0]?.['cnt'] ?? 0),
  };
}
