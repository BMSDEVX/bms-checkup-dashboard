// =============================================================================
// BMS Checkup Dashboard - Type Definitions
// =============================================================================

// ---------------------------------------------------------------------------
// Enums / Union Types
// ---------------------------------------------------------------------------

export type DatabaseType = 'mysql' | 'postgresql';
export type SessionState = 'disconnected' | 'connecting' | 'connected' | 'expired';
export type QueryState = 'idle' | 'loading' | 'success' | 'error';

// ---------------------------------------------------------------------------
// Core domain models
// ---------------------------------------------------------------------------

export interface SystemInfo {
  version: string;
  environment: string;
}

export interface UserInfo {
  name: string;
  position: string;
  positionId: number;
  hospitalCode: string;
  doctorCode: string;
  department: string;
  location: string;
  isHrAdmin: boolean;
  isDirector: boolean;
}

export interface ConnectionConfig {
  apiUrl: string;
  bearerToken: string;
  databaseType: DatabaseType;
  appIdentifier: string;
}

// ---------------------------------------------------------------------------
// Raw API response shapes
// ---------------------------------------------------------------------------

export interface BmsSessionResponse {
  MessageCode: number;
  Message: string;
  RequestTime: string;
  result?: {
    system_info?: {
      version?: string;
      environment?: string;
    };
    user_info?: {
      name?: string;
      position?: string;
      position_id?: number;
      hospital_code?: string;
      doctor_code?: string;
      department?: string;
      location?: string;
      is_hr_admin?: boolean;
      is_director?: boolean;
      bms_url?: string;
      bms_session_port?: number;
      bms_session_code?: string;
      bms_database_name?: string;
      bms_database_type?: string;
    };
    key_value?: string;
    expired_second?: number;
  };
}

export interface SqlApiResponse {
  result: Record<string, unknown>;
  MessageCode: number;
  Message: string;
  RequestTime: string;
  data?: Record<string, unknown>[];
  field?: number[];
  field_name?: string[];
  record_count?: number;
}

export interface SqlApiRequest {
  sql: string;
  app: string;
  params?: Record<string, { value: string; value_type: string }>;
}

// ---------------------------------------------------------------------------
// Parsed / normalised models
// ---------------------------------------------------------------------------

export interface QueryResult<T> {
  data: T[];
  fieldNames: string[];
  fieldTypes: number[];
  recordCount: number;
  messageCode: number;
  message: string;
  requestTime: string;
}

export interface Session {
  sessionId: string;
  apiUrl: string;
  bearerToken: string;
  databaseType: DatabaseType;
  databaseName: string;
  expirySeconds: number;
  connectedAt: Date;
  userInfo: UserInfo;
  systemInfo: SystemInfo;
}

// ---------------------------------------------------------------------------
// Checkup Dashboard data models
// ---------------------------------------------------------------------------

/** Today's checkup summary KPIs */
export interface CheckupSummary {
  totalRegistered: number;
  totalCompleted: number;
  totalWaiting: number;
  totalAbnormal: number;
  timestamp: Date;
}

/** Checkup visit record */
export interface CheckupVisit {
  vn: string;
  hn: string;
  patientName: string;
  age: number;
  sex: string;
  vstdate: string;
  vsttime: string;
  programName: string;
  companyName: string;
  status: string;
}

/** Blood pressure reading */
export interface BpReading {
  bps: number;
  bpd: number;
  pulse: number;
  temperature: number;
}

/** Abnormal result summary */
export interface AbnormalResult {
  category: string;
  count: number;
  percentage: number;
}

/** BP classification breakdown */
export interface BpClassification {
  level: string;
  count: number;
  color: string;
}

/** Abnormal lab item */
export interface AbnormalLabItem {
  labName: string;
  abnormalCount: number;
  totalCount: number;
  abnormalPercent: number;
}

/** Station/service completion status */
export interface StationStatus {
  serviceName: string;
  completed: number;
  pending: number;
  total: number;
  completionRate: number;
}

/** Checkup program statistics */
export interface ProgramStat {
  programName: string;
  totalParticipants: number;
  completed: number;
  pending: number;
}

/** Company checkup statistics */
export interface CompanyStat {
  companyName: string;
  totalEmployees: number;
  checkedUp: number;
  abnormalCount: number;
}

/** Age-gender distribution for checkup */
export interface CheckupDemographic {
  group: string;
  male: number;
  female: number;
  total: number;
}

/** Daily checkup trend */
export interface CheckupTrend {
  date: string;
  count: number;
}

/** Lab result group summary */
export interface LabGroupSummary {
  groupName: string;
  normalCount: number;
  abnormalCount: number;
  totalCount: number;
}

/** Hourly checkup distribution */
export interface HourlyCheckup {
  hour: number;
  count: number;
}

/** Overview quick stats */
export interface CheckupOverviewStats {
  totalCheckupsToday: number;
  totalCheckupsThisMonth: number;
  totalCheckupsLastMonth: number;
  avgDailyThisMonth: number;
  totalPrograms: number;
  totalCompanies: number;
}
