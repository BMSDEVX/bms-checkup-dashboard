// =============================================================================
// Type Validation Tests - Checkup Dashboard
// Verifies that all type definitions compile correctly and accept valid values
// =============================================================================

import { describe, it, expect, expectTypeOf } from 'vitest';
import type {
  DatabaseType,
  SessionState,
  QueryState,
  Session,
  BmsSessionResponse,
  SystemInfo,
  UserInfo,
  ConnectionConfig,
  SqlApiResponse,
  SqlApiRequest,
  QueryResult,
  CheckupSummary,
  CheckupVisit,
  BpClassification,
  AbnormalLabItem,
  AbnormalResult,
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
// Enums / Unions
// ---------------------------------------------------------------------------

describe('DatabaseType', () => {
  it('accepts "mysql" and "postgresql"', () => {
    const a: DatabaseType = 'mysql';
    const b: DatabaseType = 'postgresql';
    expect(a).toBe('mysql');
    expect(b).toBe('postgresql');
  });

  it('is a union of exactly 2 types', () => {
    expectTypeOf<DatabaseType>().toEqualTypeOf<'mysql' | 'postgresql'>();
  });
});

describe('SessionState', () => {
  it('accepts all valid states', () => {
    const states: SessionState[] = ['disconnected', 'connecting', 'connected', 'expired'];
    expect(states).toHaveLength(4);
  });
});

describe('QueryState', () => {
  it('accepts all valid states', () => {
    const states: QueryState[] = ['idle', 'loading', 'success', 'error'];
    expect(states).toHaveLength(4);
  });
});

// ---------------------------------------------------------------------------
// Session
// ---------------------------------------------------------------------------

describe('Session', () => {
  it('can be constructed with all required fields', () => {
    const session: Session = {
      sessionId: 'abc-123',
      apiUrl: 'https://example.com/api',
      bearerToken: 'token-xyz',
      databaseType: 'mysql',
      databaseName: 'hospital_db',
      expirySeconds: 3600,
      connectedAt: new Date('2026-01-01T00:00:00Z'),
      userInfo: {
        name: 'Dr. Smith', position: 'Physician', positionId: 1,
        hospitalCode: 'H001', doctorCode: 'D001', department: 'Internal Medicine',
        location: 'Building A', isHrAdmin: false, isDirector: false,
      },
      systemInfo: { version: '1.0.0', environment: 'production' },
    };

    expect(session.sessionId).toBe('abc-123');
    expect(session.databaseType).toBe('mysql');
    expect(session.connectedAt).toBeInstanceOf(Date);
  });
});

// ---------------------------------------------------------------------------
// BmsSessionResponse
// ---------------------------------------------------------------------------

describe('BmsSessionResponse', () => {
  it('can represent a full API response', () => {
    const response: BmsSessionResponse = {
      MessageCode: 200, Message: 'success', RequestTime: '2026-01-01',
      result: {
        system_info: { version: '2.0', environment: 'staging' },
        user_info: { name: 'Dr. Jane', bms_url: 'https://bms.example.com', bms_session_code: 'token' },
        key_value: 'fallback', expired_second: 7200,
      },
    };
    expect(response.result?.user_info?.bms_url).toBe('https://bms.example.com');
  });

  it('can represent a minimal response', () => {
    const response: BmsSessionResponse = { MessageCode: 500, Message: 'error', RequestTime: '' };
    expect(response.result).toBeUndefined();
  });
});

// ---------------------------------------------------------------------------
// Supporting types
// ---------------------------------------------------------------------------

describe('SystemInfo', () => {
  it('has version and environment', () => {
    const info: SystemInfo = { version: '1.0', environment: 'dev' };
    expectTypeOf<SystemInfo['version']>().toBeString();
    expectTypeOf<SystemInfo['environment']>().toBeString();
    expect(info.version).toBe('1.0');
  });
});

describe('UserInfo', () => {
  it('has all required fields', () => {
    expectTypeOf<UserInfo['name']>().toBeString();
    expectTypeOf<UserInfo['positionId']>().toBeNumber();
    expectTypeOf<UserInfo['isHrAdmin']>().toBeBoolean();
  });
});

describe('ConnectionConfig', () => {
  it('can be constructed', () => {
    const config: ConnectionConfig = {
      apiUrl: 'https://api.example.com', bearerToken: 'abc',
      databaseType: 'postgresql', appIdentifier: 'TestApp',
    };
    expect(config.databaseType).toBe('postgresql');
  });
});

describe('SqlApiResponse', () => {
  it('can represent a full SQL response', () => {
    const response: SqlApiResponse = {
      result: {}, MessageCode: 200, Message: 'OK', RequestTime: '',
      data: [{ id: 1 }], field: [3], field_name: ['id'], record_count: 1,
    };
    expect(response.data).toHaveLength(1);
  });
});

describe('SqlApiRequest', () => {
  it('can represent a request with and without params', () => {
    const simple: SqlApiRequest = { sql: 'SELECT 1', app: 'TestApp' };
    expect(simple.params).toBeUndefined();

    const withParams: SqlApiRequest = {
      sql: 'SELECT * FROM t WHERE id = :id', app: 'TestApp',
      params: { id: { value: '1', value_type: 'int' } },
    };
    expect(withParams.params?.id.value).toBe('1');
  });
});

describe('QueryResult', () => {
  it('is generic and wraps typed data arrays', () => {
    const result: QueryResult<{ name: string }> = {
      data: [{ name: 'Alice' }], fieldNames: ['name'], fieldTypes: [6],
      recordCount: 1, messageCode: 200, message: 'OK', requestTime: '',
    };
    expect(result.data[0].name).toBe('Alice');
  });
});

// ---------------------------------------------------------------------------
// Checkup Dashboard types
// ---------------------------------------------------------------------------

describe('CheckupSummary', () => {
  it('can be constructed', () => {
    const s: CheckupSummary = {
      totalRegistered: 26, totalCompleted: 15, totalWaiting: 11,
      totalAbnormal: 18, timestamp: new Date(),
    };
    expect(s.totalRegistered).toBe(26);
    expect(s.timestamp).toBeInstanceOf(Date);
  });
});

describe('CheckupVisit', () => {
  it('has all required fields', () => {
    const v: CheckupVisit = {
      vn: '690327001', hn: '000123', patientName: 'Test', age: 35,
      sex: 'ชาย', vstdate: '2026-03-27', vsttime: '08:00',
      programName: 'General', companyName: '-', status: 'รอตรวจ',
    };
    expect(v.vn).toBe('690327001');
  });
});

describe('BpClassification', () => {
  it('can be constructed', () => {
    const bp: BpClassification = { level: 'ปกติ', count: 10, color: '#22c55e' };
    expect(bp.level).toBe('ปกติ');
  });
});

describe('AbnormalLabItem', () => {
  it('can be constructed', () => {
    const item: AbnormalLabItem = { labName: 'FBS', abnormalCount: 5, totalCount: 20, abnormalPercent: 25 };
    expect(item.abnormalPercent).toBe(25);
  });
});

describe('AbnormalResult', () => {
  it('can be constructed', () => {
    const r: AbnormalResult = { category: 'BP สูง', count: 14, percentage: 56 };
    expect(r.count).toBe(14);
  });
});

describe('StationStatus', () => {
  it('can be constructed', () => {
    const s: StationStatus = { serviceName: 'Lab', completed: 19, pending: 7, total: 26, completionRate: 73 };
    expect(s.completionRate).toBe(73);
  });
});

describe('ProgramStat', () => {
  it('can be constructed', () => {
    const p: ProgramStat = { programName: 'ตรวจทั่วไป', totalParticipants: 100, completed: 80, pending: 20 };
    expect(p.totalParticipants).toBe(100);
  });
});

describe('CompanyStat', () => {
  it('can be constructed', () => {
    const c: CompanyStat = { companyName: 'ABC Corp', totalEmployees: 50, checkedUp: 45, abnormalCount: 5 };
    expect(c.totalEmployees).toBe(50);
  });
});

describe('CheckupDemographic', () => {
  it('can be constructed', () => {
    const d: CheckupDemographic = { group: '30-39', male: 10, female: 15, total: 25 };
    expect(d.total).toBe(25);
  });
});

describe('CheckupTrend', () => {
  it('can be constructed', () => {
    const t: CheckupTrend = { date: '2026-03-27', count: 26 };
    expect(t.count).toBe(26);
  });
});

describe('LabGroupSummary', () => {
  it('can be constructed', () => {
    const g: LabGroupSummary = { groupName: 'Chemistry', normalCount: 80, abnormalCount: 20, totalCount: 100 };
    expect(g.abnormalCount).toBe(20);
  });
});

describe('HourlyCheckup', () => {
  it('can be constructed', () => {
    const h: HourlyCheckup = { hour: 9, count: 5 };
    expect(h.hour).toBe(9);
  });
});

describe('CheckupOverviewStats', () => {
  it('can be constructed', () => {
    const s: CheckupOverviewStats = {
      totalCheckupsToday: 26, totalCheckupsThisMonth: 44,
      totalCheckupsLastMonth: 3, avgDailyThisMonth: 9,
      totalPrograms: 62, totalCompanies: 10,
    };
    expect(s.totalCheckupsToday).toBe(26);
  });
});
