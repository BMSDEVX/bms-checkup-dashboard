// =============================================================================
// BMS Checkup Dashboard - Checkup Service
// SQL queries for health checkup data from HOSxP tables
// Supports both MySQL and PostgreSQL via queryBuilder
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
// Internal helpers
// ---------------------------------------------------------------------------

let _config: ConnectionConfig | null = null;

export function setCheckupConfig(config: ConnectionConfig) {
  _config = config;
}

function getConfig(): ConnectionConfig {
  if (!_config) throw new Error('Checkup service not configured. Call setCheckupConfig first.');
  return _config;
}

function db() { return getConfig().databaseType; }
function today() { return queryBuilder.currentDate(db()); }
function sub(days: number) { return queryBuilder.dateSubtract(db(), days); }
function dateFmt(col: string, fmt: string) { return queryBuilder.dateFormat(db(), col, fmt); }
function age(col: string) { return queryBuilder.ageCalc(db(), col); }
function hour(col: string) { return queryBuilder.hourExtract(db(), col); }

async function sql(query: string) {
  const config = getConfig();
  try {
    return await executeSqlViaApi(query, config);
  } catch {
    return { data: [], record_count: 0, MessageCode: 0, Message: '', RequestTime: '', result: {} };
  }
}

// ---------------------------------------------------------------------------
// US1: Today's Overview
// ---------------------------------------------------------------------------

export async function getCheckupSummary(): Promise<CheckupSummary> {
  const t = today();

  const [regRes, completedRes, abnormalRes] = await Promise.all([
    sql(`SELECT COUNT(DISTINCT co.vn) AS total FROM ckup_ovst co INNER JOIN ovst o ON o.vn = co.vn WHERE o.vstdate = ${t}`),
    sql(`SELECT COUNT(DISTINCT co.vn) AS total FROM ckup_ovst co INNER JOIN ovst o ON o.vn = co.vn WHERE o.vstdate = ${t} AND co.ckup_visit_status_type_id = 4`),
    sql(`SELECT COUNT(DISTINCT lo.lab_order_number) AS total FROM lab_order lo INNER JOIN lab_head lh ON lh.lab_order_number = lo.lab_order_number INNER JOIN ovst o ON o.vn = lh.vn WHERE o.vstdate = ${t} AND lh.form_name LIKE 'CHECKUP%' AND lo.abnormal_result IS NOT NULL AND lo.abnormal_result != '' AND lo.confirm = 'Y'`),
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
  const t = today();
  const a = age('pt.birthday');
  const df = dateFmt('o.vstdate', '%Y-%m-%d');

  const res = await sql(
    `SELECT o.vn, o.hn, CONCAT(pt.pname, pt.fname, ' ', pt.lname) AS patient_name, ${a} AS age, CASE WHEN pt.sex = '1' THEN 'ชาย' ELSE 'หญิง' END AS sex, ${df} AS vstdate, o.vsttime, COALESCE(cp.ckup_prog_name, '-') AS program_name, '-' AS company_name, COALESCE(vst.ckup_visit_status_type_name, 'รอตรวจ') AS status FROM ckup_ovst co INNER JOIN ovst o ON o.vn = co.vn INNER JOIN patient pt ON pt.hn = o.hn LEFT JOIN ckup_prog cp ON cp.ckup_prog_id = co.ckup_prog_id LEFT JOIN ckup_visit_status_type vst ON vst.ckup_visit_status_type_id = co.ckup_visit_status_type_id WHERE o.vstdate = ${t} ORDER BY o.vsttime DESC LIMIT 50`
  );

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
  const t = today();
  const h = hour('o.vsttime');

  const res = await sql(
    `SELECT ${h} AS hr, COUNT(*) AS cnt FROM ckup_ovst co INNER JOIN ovst o ON o.vn = co.vn WHERE o.vstdate = ${t} GROUP BY ${h} ORDER BY hr`
  );

  return (res.data ?? []).map((row) => ({
    hour: Number(row['hr'] ?? 0),
    count: Number(row['cnt'] ?? 0),
  }));
}

// ---------------------------------------------------------------------------
// US2: Abnormal Results
// ---------------------------------------------------------------------------

export async function getBpClassification(): Promise<BpClassification[]> {
  const t = today();

  const res = await sql(
    `SELECT CASE WHEN bp.bps < 120 AND bp.bpd < 80 THEN 'ปกติ' WHEN bp.bps BETWEEN 120 AND 129 AND bp.bpd < 80 THEN 'สูงเล็กน้อย' WHEN bp.bps BETWEEN 130 AND 139 OR bp.bpd BETWEEN 80 AND 89 THEN 'ความดันสูงระดับ 1' WHEN bp.bps >= 140 OR bp.bpd >= 90 THEN 'ความดันสูงระดับ 2' ELSE 'ไม่ระบุ' END AS bp_level, COUNT(*) AS cnt FROM opdscreen_bp bp INNER JOIN ckup_ovst co ON co.vn = bp.vn INNER JOIN ovst o ON o.vn = co.vn WHERE o.vstdate = ${t} AND bp.bps > 0 AND bp.bpd > 0 GROUP BY bp_level ORDER BY cnt DESC`
  );

  const colorMap: Record<string, string> = {
    'ปกติ': '#22c55e',
    'สูงเล็กน้อย': '#f59e0b',
    'ความดันสูงระดับ 1': '#f97316',
    'ความดันสูงระดับ 2': '#ef4444',
    'ไม่ระบุ': '#94a3b8',
  };

  return (res.data ?? []).map((row) => {
    const level = String(row['bp_level'] ?? 'ไม่ระบุ');
    return { level, count: Number(row['cnt'] ?? 0), color: colorMap[level] ?? '#94a3b8' };
  });
}

export async function getAbnormalLabItems(): Promise<AbnormalLabItem[]> {
  const res = await sql(
    `SELECT i.lab_items_name AS lab_name, SUM(CASE WHEN lo.abnormal_result != '' THEN 1 ELSE 0 END) AS abnormal_count, COUNT(*) AS total_count FROM lab_order lo INNER JOIN lab_head lh ON lh.lab_order_number = lo.lab_order_number INNER JOIN lab_items i ON i.lab_items_code = lo.lab_items_code WHERE lh.form_name LIKE 'CHECKUP%' AND lo.confirm = 'Y' AND lo.abnormal_result IS NOT NULL GROUP BY i.lab_items_code, i.lab_items_name HAVING SUM(CASE WHEN lo.abnormal_result != '' THEN 1 ELSE 0 END) > 0 ORDER BY SUM(CASE WHEN lo.abnormal_result != '' THEN 1 ELSE 0 END) DESC LIMIT 15`
  );

  return (res.data ?? []).map((row) => {
    const abnormalCount = Number(row['abnormal_count'] ?? 0);
    const totalCount = Number(row['total_count'] ?? 1);
    return {
      labName: String(row['lab_name'] ?? ''),
      abnormalCount,
      totalCount,
      abnormalPercent: totalCount > 0 ? Math.round((abnormalCount / totalCount) * 100) : 0,
    };
  });
}

export async function getAbnormalResultSummary(): Promise<AbnormalResult[]> {
  const t = today();

  const [bpRes, labRes] = await Promise.all([
    sql(`SELECT COUNT(*) AS total, SUM(CASE WHEN bp.bps >= 140 OR bp.bpd >= 90 THEN 1 ELSE 0 END) AS high_bp FROM opdscreen_bp bp INNER JOIN ckup_ovst co ON co.vn = bp.vn INNER JOIN ovst o ON o.vn = co.vn WHERE o.vstdate = ${t} AND bp.bps > 0`),
    sql(`SELECT COUNT(*) AS total, SUM(CASE WHEN lo.abnormal_result IS NOT NULL AND lo.abnormal_result != '' THEN 1 ELSE 0 END) AS abnormal FROM lab_order lo INNER JOIN lab_head lh ON lh.lab_order_number = lo.lab_order_number INNER JOIN ckup_ovst co ON co.vn = lh.vn INNER JOIN ovst o ON o.vn = co.vn WHERE o.vstdate = ${t} AND lh.form_name LIKE 'CHECKUP%' AND lo.confirm = 'Y'`),
  ]);

  const bpTotal = Number(bpRes.data?.[0]?.['total'] ?? 0);
  const highBp = Number(bpRes.data?.[0]?.['high_bp'] ?? 0);
  const labTotal = Number(labRes.data?.[0]?.['total'] ?? 0);
  const labAbnormal = Number(labRes.data?.[0]?.['abnormal'] ?? 0);

  return [
    { category: 'ความดันโลหิตสูง', count: highBp, percentage: bpTotal > 0 ? Math.round((highBp / bpTotal) * 100) : 0 },
    { category: 'ผล Lab ผิดปกติ', count: labAbnormal, percentage: labTotal > 0 ? Math.round((labAbnormal / labTotal) * 100) : 0 },
  ];
}

export async function getLabGroupSummary(): Promise<LabGroupSummary[]> {
  const s = sub(30);

  const res = await sql(
    `SELECT los.lab_name AS group_name, SUM(CASE WHEN lo.abnormal_result IS NULL OR lo.abnormal_result = '' THEN 1 ELSE 0 END) AS normal_count, SUM(CASE WHEN lo.abnormal_result IS NOT NULL AND lo.abnormal_result != '' THEN 1 ELSE 0 END) AS abnormal_count, COUNT(*) AS total_count FROM lab_order lo INNER JOIN lab_head lh ON lh.lab_order_number = lo.lab_order_number INNER JOIN lab_order_service los ON los.lab_order_number = lh.lab_order_number INNER JOIN ckup_ovst co ON co.vn = lh.vn INNER JOIN ovst o ON o.vn = co.vn WHERE lh.form_name LIKE 'CHECKUP%' AND lo.confirm = 'Y' AND o.vstdate >= ${s} GROUP BY los.lab_name ORDER BY SUM(CASE WHEN lo.abnormal_result IS NOT NULL AND lo.abnormal_result != '' THEN 1 ELSE 0 END) DESC LIMIT 10`
  );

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
  const t = today();

  const res = await sql(
    `SELECT cs.ckup_service_name AS service_name, SUM(CASE WHEN cms.ckup_medical_stamp_check = 'Y' THEN 1 ELSE 0 END) AS completed, SUM(CASE WHEN cms.ckup_medical_stamp_check IS NULL OR cms.ckup_medical_stamp_check != 'Y' THEN 1 ELSE 0 END) AS pending FROM ckup_ovst co INNER JOIN ovst o ON o.vn = co.vn INNER JOIN ckup_prog_service cps ON cps.ckup_prog_id = co.ckup_prog_id INNER JOIN ckup_service cs ON cs.ckup_service_id = cps.ckup_service_id LEFT JOIN ckup_medical_stamp cms ON cms.vn = co.vn AND cms.ckup_service_id = cs.ckup_service_id WHERE o.vstdate = ${t} GROUP BY cs.ckup_service_name ORDER BY SUM(CASE WHEN cms.ckup_medical_stamp_check = 'Y' THEN 1 ELSE 0 END) DESC`
  );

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
  const s = sub(90);

  const res = await sql(
    `SELECT cp.ckup_prog_name AS program_name, COUNT(DISTINCT co.vn) AS total_participants, SUM(CASE WHEN co.ckup_visit_status_type_id = 4 THEN 1 ELSE 0 END) AS completed, SUM(CASE WHEN co.ckup_visit_status_type_id != 4 OR co.ckup_visit_status_type_id IS NULL THEN 1 ELSE 0 END) AS pending FROM ckup_ovst co INNER JOIN ovst o ON o.vn = co.vn INNER JOIN ckup_prog cp ON cp.ckup_prog_id = co.ckup_prog_id WHERE o.vstdate >= ${s} GROUP BY cp.ckup_prog_name ORDER BY COUNT(DISTINCT co.vn) DESC LIMIT 20`
  );

  return (res.data ?? []).map((row) => ({
    programName: String(row['program_name'] ?? ''),
    totalParticipants: Number(row['total_participants'] ?? 0),
    completed: Number(row['completed'] ?? 0),
    pending: Number(row['pending'] ?? 0),
  }));
}

export async function getCompanyStats(): Promise<CompanyStat[]> {
  const res = await sql(
    `SELECT cc.ckup_comp_name AS company_name, COUNT(DISTINCT cpc.patient_hn) AS total_employees, 0 AS checked_up, 0 AS abnormal_count FROM ckup_comp cc LEFT JOIN ckup_patient_comp cpc ON cpc.ckup_comp_id = cc.ckup_comp_id WHERE cc.ckup_comp_name IS NOT NULL AND cc.ckup_comp_name != '' GROUP BY cc.ckup_comp_name ORDER BY COUNT(DISTINCT cpc.patient_hn) DESC LIMIT 20`
  );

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
  const a = age('pt.birthday');
  const s = sub(90);

  const res = await sql(
    `SELECT CASE WHEN ${a} < 20 THEN 'ต่ำกว่า 20' WHEN ${a} BETWEEN 20 AND 29 THEN '20-29' WHEN ${a} BETWEEN 30 AND 39 THEN '30-39' WHEN ${a} BETWEEN 40 AND 49 THEN '40-49' WHEN ${a} BETWEEN 50 AND 59 THEN '50-59' WHEN ${a} >= 60 THEN '60 ขึ้นไป' END AS age_group, SUM(CASE WHEN pt.sex = '1' THEN 1 ELSE 0 END) AS male, SUM(CASE WHEN pt.sex = '2' THEN 1 ELSE 0 END) AS female, COUNT(*) AS total FROM ckup_ovst co INNER JOIN ovst o ON o.vn = co.vn INNER JOIN patient pt ON pt.hn = o.hn WHERE o.vstdate >= ${s} GROUP BY age_group ORDER BY age_group`
  );

  return (res.data ?? []).map((row) => ({
    group: String(row['age_group'] ?? ''),
    male: Number(row['male'] ?? 0),
    female: Number(row['female'] ?? 0),
    total: Number(row['total'] ?? 0),
  }));
}

export async function getCheckupTrend(days: number = 30): Promise<CheckupTrend[]> {
  const s = sub(days);
  const df = dateFmt('o.vstdate', '%Y-%m-%d');

  const res = await sql(
    `SELECT ${df} AS visit_date, COUNT(*) AS cnt FROM ckup_ovst co INNER JOIN ovst o ON o.vn = co.vn WHERE o.vstdate >= ${s} GROUP BY ${df} ORDER BY visit_date`
  );

  return (res.data ?? []).map((row) => ({
    date: String(row['visit_date'] ?? ''),
    count: Number(row['cnt'] ?? 0),
  }));
}

export async function getCheckupOverviewStats(): Promise<CheckupOverviewStats> {
  const t = today();
  const df = dateFmt('o.vstdate', '%Y-%m');
  const cm = dateFmt(t, '%Y-%m');
  const lm = dateFmt(sub(30), '%Y-%m');

  const [todayRes, monthRes, lastMonthRes, progRes, compRes] = await Promise.all([
    sql(`SELECT COUNT(*) AS cnt FROM ckup_ovst co INNER JOIN ovst o ON o.vn = co.vn WHERE o.vstdate = ${t}`),
    sql(`SELECT COUNT(*) AS cnt, COUNT(DISTINCT o.vstdate) AS days FROM ckup_ovst co INNER JOIN ovst o ON o.vn = co.vn WHERE ${df} = ${cm}`),
    sql(`SELECT COUNT(*) AS cnt FROM ckup_ovst co INNER JOIN ovst o ON o.vn = co.vn WHERE ${df} = ${lm}`),
    sql(`SELECT COUNT(*) AS cnt FROM ckup_prog WHERE ckup_prog_active = 'Y'`),
    sql(`SELECT COUNT(*) AS cnt FROM ckup_comp WHERE ckup_comp_name IS NOT NULL AND ckup_comp_name != ''`),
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
