import { useCallback, useEffect } from 'react'
import { useBmsSessionContext } from '@/contexts/BmsSessionContext'
import { useQuery } from '@/hooks/useQuery'
import {
  setCheckupConfig,
  getCheckupSummary,
  getTodayCheckupVisits,
  getHourlyCheckupDistribution,
  getCheckupOverviewStats,
  getCheckupTrend,
  getBpClassification,
  getAbnormalLabItems,
  getAbnormalResultSummary,
  getLabGroupSummary,
  getStationStatus,
  getProgramStats,
  getCompanyStats,
  getCheckupDemographics,
} from '@/services/checkupService'
import { Card, CardContent, CardHeader, CardTitle } from '@/components/ui/card'
import { Skeleton } from '@/components/ui/skeleton'
import { Button } from '@/components/ui/button'
import {
  Users, CheckCircle2, Clock, AlertTriangle, RefreshCw,
  TrendingUp, Calendar, Building2, ClipboardList,
  HeartPulse, FlaskConical, Waypoints, Activity,
} from 'lucide-react'
import {
  BarChart, Bar, XAxis, YAxis, CartesianGrid, Tooltip, ResponsiveContainer,
  AreaChart, Area, PieChart, Pie, Cell,
} from 'recharts'

// ---------------------------------------------------------------------------
// Section wrapper for visual grouping
// ---------------------------------------------------------------------------

function Section({ id, title, icon: Icon, children }: {
  id: string; title: string; icon: React.ElementType; children: React.ReactNode
}) {
  return (
    <section id={id} className="space-y-4 animate-fade-in">
      <div className="flex items-center gap-2.5">
        <div className="flex h-8 w-8 items-center justify-center rounded-lg bg-primary/10">
          <Icon className="h-4 w-4 text-primary" />
        </div>
        <h3 className="text-lg font-bold text-foreground">{title}</h3>
      </div>
      {children}
    </section>
  )
}

// ---------------------------------------------------------------------------
// Main Dashboard
// ---------------------------------------------------------------------------

export default function CheckupDashboard() {
  const { connectionConfig, session } = useBmsSessionContext()

  useEffect(() => {
    if (connectionConfig) setCheckupConfig(connectionConfig)
  }, [connectionConfig])

  const isReady = !!connectionConfig

  // --- Queries ---
  const summaryQ = useQuery({ queryFn: getCheckupSummary, enabled: isReady })
  const visitsQ = useQuery({ queryFn: getTodayCheckupVisits, enabled: isReady })
  const hourlyQ = useQuery({ queryFn: getHourlyCheckupDistribution, enabled: isReady })
  const statsQ = useQuery({ queryFn: getCheckupOverviewStats, enabled: isReady })
  const trendQ = useQuery({ queryFn: useCallback(() => getCheckupTrend(14), []), enabled: isReady })
  const bpQ = useQuery({ queryFn: getBpClassification, enabled: isReady })
  const abnLabQ = useQuery({ queryFn: getAbnormalLabItems, enabled: isReady })
  const abnSumQ = useQuery({ queryFn: getAbnormalResultSummary, enabled: isReady })
  const labGroupQ = useQuery({ queryFn: getLabGroupSummary, enabled: isReady })
  const stationQ = useQuery({ queryFn: getStationStatus, enabled: isReady })
  const progQ = useQuery({ queryFn: getProgramStats, enabled: isReady })
  const compQ = useQuery({ queryFn: getCompanyStats, enabled: isReady })
  const demoQ = useQuery({ queryFn: getCheckupDemographics, enabled: isReady })

  const handleRefresh = () => {
    summaryQ.execute(); visitsQ.execute(); hourlyQ.execute()
    statsQ.execute(); trendQ.execute(); bpQ.execute()
    abnLabQ.execute(); abnSumQ.execute(); labGroupQ.execute()
    stationQ.execute(); progQ.execute(); compQ.execute()
    demoQ.execute()
  }

  const summary = summaryQ.data
  const stats = statsQ.data

  // --- KPI cards data ---
  const kpiCards = [
    { title: 'ลงทะเบียนวันนี้', value: summary?.totalRegistered ?? 0, icon: Users, bgColor: 'bg-blue-500/10', textColor: 'text-blue-600', borderColor: 'border-t-blue-500' },
    { title: 'ตรวจเสร็จแล้ว', value: summary?.totalCompleted ?? 0, icon: CheckCircle2, bgColor: 'bg-emerald-500/10', textColor: 'text-emerald-600', borderColor: 'border-t-emerald-500' },
    { title: 'รอตรวจ', value: summary?.totalWaiting ?? 0, icon: Clock, bgColor: 'bg-amber-500/10', textColor: 'text-amber-600', borderColor: 'border-t-amber-500' },
    { title: 'ผลผิดปกติ', value: summary?.totalAbnormal ?? 0, icon: AlertTriangle, bgColor: 'bg-red-500/10', textColor: 'text-red-600', borderColor: 'border-t-red-500' },
  ]

  const miniStats = [
    { label: 'ตรวจเดือนนี้', value: stats?.totalCheckupsThisMonth ?? 0, icon: Calendar },
    { label: 'เดือนที่แล้ว', value: stats?.totalCheckupsLastMonth ?? 0, icon: Calendar },
    { label: 'เฉลี่ย/วัน', value: stats?.avgDailyThisMonth ?? 0, icon: TrendingUp },
    { label: 'โปรแกรม', value: stats?.totalPrograms ?? 0, icon: ClipboardList },
    { label: 'บริษัท', value: stats?.totalCompanies ?? 0, icon: Building2 },
  ]

  const BP_COLORS = ['#22c55e', '#f59e0b', '#f97316', '#ef4444', '#94a3b8']

  return (
    <div className="space-y-8 pb-12">
      {/* ================================================================= */}
      {/* HEADER BANNER                                                     */}
      {/* ================================================================= */}
      <div className="flex items-center justify-between">
        <div>
          <h2 className="text-2xl font-bold text-foreground">
            Checkup Dashboard
          </h2>
          <p className="text-sm text-muted-foreground mt-0.5">
            สวัสดี, {session?.userInfo.name ?? 'ผู้ใช้'} &mdash; ภาพรวมตรวจสุขภาพวันนี้
          </p>
        </div>
        <Button variant="outline" size="sm" onClick={handleRefresh} className="gap-2">
          <RefreshCw className="h-4 w-4" />
          รีเฟรช
        </Button>
      </div>

      {/* ================================================================= */}
      {/* SECTION 1: KPI CARDS                                              */}
      {/* ================================================================= */}
      <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-4">
        {kpiCards.map((kpi) => {
          const Icon = kpi.icon
          return (
            <Card key={kpi.title} className={`card-shadow-hover overflow-hidden border-t-[3px] ${kpi.borderColor}`}>
              <CardContent className="p-5">
                {summaryQ.isLoading ? (
                  <div className="space-y-3"><Skeleton className="h-4 w-24" /><Skeleton className="h-9 w-16" /></div>
                ) : (
                  <div className="flex items-start justify-between">
                    <div>
                      <p className="text-sm font-medium text-muted-foreground">{kpi.title}</p>
                      <p className="text-3xl font-bold mt-1">{kpi.value.toLocaleString()}</p>
                    </div>
                    <div className={`flex h-11 w-11 items-center justify-center rounded-xl ${kpi.bgColor}`}>
                      <Icon className={`h-5 w-5 ${kpi.textColor}`} />
                    </div>
                  </div>
                )}
              </CardContent>
            </Card>
          )
        })}
      </div>

      {/* Mini stats */}
      <div className="grid grid-cols-2 sm:grid-cols-3 lg:grid-cols-5 gap-3">
        {miniStats.map((stat) => {
          const Icon = stat.icon
          return (
            <Card key={stat.label} className="card-shadow">
              <CardContent className="p-3.5 flex items-center gap-3">
                {statsQ.isLoading ? <Skeleton className="h-10 w-full" /> : (
                  <>
                    <div className="flex h-8 w-8 shrink-0 items-center justify-center rounded-lg bg-primary/10">
                      <Icon className="h-4 w-4 text-primary" />
                    </div>
                    <div className="min-w-0">
                      <p className="text-lg font-bold leading-tight">{stat.value.toLocaleString()}</p>
                      <p className="text-[11px] text-muted-foreground truncate">{stat.label}</p>
                    </div>
                  </>
                )}
              </CardContent>
            </Card>
          )
        })}
      </div>

      {/* Charts: Hourly + 14-day trend */}
      <div className="grid grid-cols-1 lg:grid-cols-5 gap-4">
        <Card className="lg:col-span-3 card-shadow">
          <CardHeader className="pb-2">
            <CardTitle className="text-base font-semibold flex items-center gap-2">
              <Activity className="h-4 w-4 text-primary" />
              จำนวนผู้ตรวจรายชั่วโมง
            </CardTitle>
          </CardHeader>
          <CardContent>
            {hourlyQ.isLoading ? <Skeleton className="h-[220px] w-full" /> : (
              <ResponsiveContainer width="100%" height={220}>
                <BarChart data={hourlyQ.data ?? []}>
                  <CartesianGrid strokeDasharray="3 3" stroke="hsl(var(--border))" />
                  <XAxis dataKey="hour" tick={{ fontSize: 11 }} tickFormatter={(h) => `${h}:00`} />
                  <YAxis tick={{ fontSize: 11 }} />
                  <Tooltip
                    contentStyle={{ borderRadius: '8px', border: '1px solid hsl(var(--border))', background: 'hsl(var(--card))' }}
                    labelFormatter={(h) => `${h}:00 น.`}
                    formatter={(v: unknown) => [`${v} คน`, 'จำนวน']}
                  />
                  <Bar dataKey="count" fill="hsl(210, 100%, 50%)" radius={[4, 4, 0, 0]} />
                </BarChart>
              </ResponsiveContainer>
            )}
          </CardContent>
        </Card>

        <Card className="lg:col-span-2 card-shadow">
          <CardHeader className="pb-2">
            <CardTitle className="text-base font-semibold flex items-center gap-2">
              <TrendingUp className="h-4 w-4 text-primary" />
              แนวโน้ม 14 วัน
            </CardTitle>
          </CardHeader>
          <CardContent>
            {trendQ.isLoading ? <Skeleton className="h-[220px] w-full" /> : (
              <ResponsiveContainer width="100%" height={220}>
                <AreaChart data={trendQ.data ?? []}>
                  <defs>
                    <linearGradient id="trendGrad" x1="0" y1="0" x2="0" y2="1">
                      <stop offset="5%" stopColor="hsl(210,100%,50%)" stopOpacity={0.3} />
                      <stop offset="95%" stopColor="hsl(210,100%,50%)" stopOpacity={0} />
                    </linearGradient>
                  </defs>
                  <CartesianGrid strokeDasharray="3 3" stroke="hsl(var(--border))" />
                  <XAxis dataKey="date" tick={{ fontSize: 10 }} tickFormatter={(d) => d.slice(5)} />
                  <YAxis tick={{ fontSize: 11 }} />
                  <Tooltip
                    contentStyle={{ borderRadius: '8px', border: '1px solid hsl(var(--border))', background: 'hsl(var(--card))' }}
                    formatter={(v: unknown) => [`${v} คน`, 'จำนวน']}
                  />
                  <Area type="monotone" dataKey="count" stroke="hsl(210,100%,50%)" fill="url(#trendGrad)" strokeWidth={2} />
                </AreaChart>
              </ResponsiveContainer>
            )}
          </CardContent>
        </Card>
      </div>

      {/* ================================================================= */}
      {/* SECTION 2: ABNORMAL RESULTS                                       */}
      {/* ================================================================= */}
      <Section id="abnormal" title="ผลตรวจผิดปกติ" icon={AlertTriangle}>
        <div className="grid grid-cols-1 lg:grid-cols-3 gap-4">
          {/* Abnormal summary cards */}
          <Card className="card-shadow">
            <CardHeader className="pb-2">
              <CardTitle className="text-sm font-semibold flex items-center gap-2">
                <HeartPulse className="h-4 w-4 text-red-500" />
                สรุปผลผิดปกติวันนี้
              </CardTitle>
            </CardHeader>
            <CardContent>
              {abnSumQ.isLoading ? <Skeleton className="h-[120px] w-full" /> : (
                <div className="space-y-4">
                  {(abnSumQ.data ?? []).map((item) => (
                    <div key={item.category} className="flex items-center justify-between">
                      <div>
                        <p className="text-sm font-medium">{item.category}</p>
                        <p className="text-xs text-muted-foreground">{item.percentage}% ของทั้งหมด</p>
                      </div>
                      <span className="text-2xl font-bold text-red-600">{item.count}</span>
                    </div>
                  ))}
                  {(!abnSumQ.data || abnSumQ.data.length === 0) && (
                    <p className="text-sm text-muted-foreground text-center py-4">ไม่พบข้อมูล</p>
                  )}
                </div>
              )}
            </CardContent>
          </Card>

          {/* BP Classification Pie */}
          <Card className="card-shadow">
            <CardHeader className="pb-2">
              <CardTitle className="text-sm font-semibold flex items-center gap-2">
                <HeartPulse className="h-4 w-4 text-rose-500" />
                การจำแนกความดันโลหิต
              </CardTitle>
            </CardHeader>
            <CardContent>
              {bpQ.isLoading ? <Skeleton className="h-[200px] w-full" /> : (
                <div className="flex items-center gap-4">
                  <ResponsiveContainer width="50%" height={200}>
                    <PieChart>
                      <Pie data={bpQ.data ?? []} dataKey="count" nameKey="level" cx="50%" cy="50%" innerRadius={40} outerRadius={70} paddingAngle={3}>
                        {(bpQ.data ?? []).map((entry, i) => (
                          <Cell key={entry.level} fill={entry.color || BP_COLORS[i % BP_COLORS.length]} />
                        ))}
                      </Pie>
                      <Tooltip formatter={(v: unknown) => [`${v} คน`, '']} />
                    </PieChart>
                  </ResponsiveContainer>
                  <div className="flex-1 space-y-2">
                    {(bpQ.data ?? []).map((item, i) => (
                      <div key={item.level} className="flex items-center gap-2 text-sm">
                        <span className="h-3 w-3 rounded-full shrink-0" style={{ backgroundColor: item.color || BP_COLORS[i % BP_COLORS.length] }} />
                        <span className="truncate">{item.level}</span>
                        <span className="ml-auto font-semibold">{item.count}</span>
                      </div>
                    ))}
                  </div>
                </div>
              )}
            </CardContent>
          </Card>

          {/* Lab group summary */}
          <Card className="card-shadow">
            <CardHeader className="pb-2">
              <CardTitle className="text-sm font-semibold flex items-center gap-2">
                <FlaskConical className="h-4 w-4 text-purple-500" />
                สรุปผล Lab ตามกลุ่ม (30 วัน)
              </CardTitle>
            </CardHeader>
            <CardContent>
              {labGroupQ.isLoading ? <Skeleton className="h-[200px] w-full" /> : (
                <div className="space-y-3 max-h-[220px] overflow-y-auto pr-1">
                  {(labGroupQ.data ?? []).map((g) => {
                    const abnPct = g.totalCount > 0 ? Math.round((g.abnormalCount / g.totalCount) * 100) : 0
                    return (
                      <div key={g.groupName}>
                        <div className="flex items-center justify-between text-sm mb-1">
                          <span className="truncate mr-2">{g.groupName}</span>
                          <span className="text-xs text-muted-foreground shrink-0">
                            {g.abnormalCount}/{g.totalCount} ({abnPct}%)
                          </span>
                        </div>
                        <div className="h-2 bg-muted rounded-full overflow-hidden">
                          <div className="h-full rounded-full bg-gradient-to-r from-emerald-500 to-emerald-400" style={{ width: `${100 - abnPct}%` }} />
                        </div>
                      </div>
                    )
                  })}
                  {(!labGroupQ.data || labGroupQ.data.length === 0) && (
                    <p className="text-sm text-muted-foreground text-center py-4">ไม่พบข้อมูล</p>
                  )}
                </div>
              )}
            </CardContent>
          </Card>
        </div>

        {/* Top abnormal lab items */}
        <Card className="card-shadow">
          <CardHeader className="pb-2">
            <CardTitle className="text-sm font-semibold flex items-center gap-2">
              <FlaskConical className="h-4 w-4 text-orange-500" />
              Top Lab ผิดปกติ (30 วัน)
            </CardTitle>
          </CardHeader>
          <CardContent>
            {abnLabQ.isLoading ? <Skeleton className="h-[200px] w-full" /> : (
              <ResponsiveContainer width="100%" height={Math.max(200, (abnLabQ.data?.length ?? 0) * 32)}>
                <BarChart data={abnLabQ.data ?? []} layout="vertical" margin={{ left: 120 }}>
                  <CartesianGrid strokeDasharray="3 3" stroke="hsl(var(--border))" />
                  <XAxis type="number" tick={{ fontSize: 11 }} />
                  <YAxis dataKey="labName" type="category" tick={{ fontSize: 11 }} width={110} />
                  <Tooltip
                    contentStyle={{ borderRadius: '8px', border: '1px solid hsl(var(--border))', background: 'hsl(var(--card))' }}
                    formatter={(v: unknown, name: unknown) => [
                      `${v} ${name === 'abnormalCount' ? 'ผิดปกติ' : 'ทั้งหมด'}`,
                      name === 'abnormalCount' ? 'ผิดปกติ' : 'ทั้งหมด'
                    ]}
                  />
                  <Bar dataKey="totalCount" fill="hsl(var(--muted))" radius={[0, 4, 4, 0]} name="ทั้งหมด" />
                  <Bar dataKey="abnormalCount" fill="hsl(0, 84%, 60%)" radius={[0, 4, 4, 0]} name="ผิดปกติ" />
                </BarChart>
              </ResponsiveContainer>
            )}
          </CardContent>
        </Card>
      </Section>

      {/* ================================================================= */}
      {/* SECTION 3: STATION TRACKING                                       */}
      {/* ================================================================= */}
      <Section id="stations" title="สถานะ Station" icon={Waypoints}>
        <Card className="card-shadow">
          <CardContent className="p-5">
            {stationQ.isLoading ? (
              <div className="space-y-3">{Array.from({ length: 5 }).map((_, i) => <Skeleton key={i} className="h-14 w-full" />)}</div>
            ) : stationQ.data && stationQ.data.length > 0 ? (
              <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4">
                {stationQ.data.map((station) => (
                  <div key={station.serviceName} className="rounded-xl border p-4 card-shadow-hover">
                    <div className="flex items-center justify-between mb-3">
                      <h4 className="text-sm font-semibold truncate mr-2">{station.serviceName}</h4>
                      <span className={`text-xs font-bold px-2 py-0.5 rounded-full ${
                        station.completionRate >= 80 ? 'bg-emerald-100 text-emerald-700' :
                        station.completionRate >= 50 ? 'bg-amber-100 text-amber-700' :
                        'bg-red-100 text-red-700'
                      }`}>
                        {station.completionRate}%
                      </span>
                    </div>
                    <div className="h-2 bg-muted rounded-full overflow-hidden mb-2">
                      <div
                        className={`h-full rounded-full transition-all duration-700 ${
                          station.completionRate >= 80 ? 'bg-emerald-500' :
                          station.completionRate >= 50 ? 'bg-amber-500' :
                          'bg-red-500'
                        }`}
                        style={{ width: `${station.completionRate}%` }}
                      />
                    </div>
                    <div className="flex items-center justify-between text-xs text-muted-foreground">
                      <span className="text-emerald-600 font-medium">เสร็จ {station.completed}</span>
                      <span className="text-amber-600 font-medium">รอ {station.pending}</span>
                      <span>ทั้งหมด {station.total}</span>
                    </div>
                  </div>
                ))}
              </div>
            ) : (
              <div className="flex flex-col items-center justify-center py-12 text-muted-foreground">
                <Waypoints className="h-10 w-10 mb-3 opacity-40" />
                <p className="text-sm">ไม่พบข้อมูล Station</p>
              </div>
            )}
          </CardContent>
        </Card>
      </Section>

      {/* ================================================================= */}
      {/* SECTION 4: PROGRAMS & COMPANIES                                   */}
      {/* ================================================================= */}
      <Section id="programs" title="โปรแกรม & บริษัท" icon={Building2}>
        <div className="grid grid-cols-1 lg:grid-cols-2 gap-4">
          {/* Programs */}
          <Card className="card-shadow">
            <CardHeader className="pb-2">
              <CardTitle className="text-sm font-semibold flex items-center gap-2">
                <ClipboardList className="h-4 w-4 text-indigo-500" />
                โปรแกรมตรวจสุขภาพ (90 วัน)
              </CardTitle>
            </CardHeader>
            <CardContent>
              {progQ.isLoading ? (
                <div className="space-y-2">{Array.from({ length: 4 }).map((_, i) => <Skeleton key={i} className="h-12 w-full" />)}</div>
              ) : progQ.data && progQ.data.length > 0 ? (
                <div className="space-y-3 max-h-[300px] overflow-y-auto pr-1">
                  {progQ.data.map((prog) => {
                    const pct = prog.totalParticipants > 0 ? Math.round((prog.completed / prog.totalParticipants) * 100) : 0
                    return (
                      <div key={prog.programName} className="rounded-lg border p-3">
                        <div className="flex items-center justify-between mb-1.5">
                          <span className="text-sm font-medium truncate mr-2">{prog.programName}</span>
                          <span className="text-sm font-bold text-primary">{prog.totalParticipants}</span>
                        </div>
                        <div className="h-1.5 bg-muted rounded-full overflow-hidden mb-1.5">
                          <div className="h-full rounded-full bg-indigo-500" style={{ width: `${pct}%` }} />
                        </div>
                        <div className="flex items-center justify-between text-[11px] text-muted-foreground">
                          <span>เสร็จ {prog.completed}</span>
                          <span>รอ {prog.pending}</span>
                          <span>{pct}%</span>
                        </div>
                      </div>
                    )
                  })}
                </div>
              ) : (
                <p className="text-sm text-muted-foreground text-center py-8">ไม่พบข้อมูลโปรแกรม</p>
              )}
            </CardContent>
          </Card>

          {/* Companies */}
          <Card className="card-shadow">
            <CardHeader className="pb-2">
              <CardTitle className="text-sm font-semibold flex items-center gap-2">
                <Building2 className="h-4 w-4 text-teal-500" />
                บริษัทที่มาตรวจ (90 วัน)
              </CardTitle>
            </CardHeader>
            <CardContent>
              {compQ.isLoading ? (
                <div className="space-y-2">{Array.from({ length: 4 }).map((_, i) => <Skeleton key={i} className="h-12 w-full" />)}</div>
              ) : compQ.data && compQ.data.length > 0 ? (
                <div className="overflow-x-auto max-h-[300px] overflow-y-auto">
                  <table className="w-full text-sm">
                    <thead className="sticky top-0 bg-card">
                      <tr className="border-b text-left text-muted-foreground">
                        <th className="pb-2 pr-3 font-medium">บริษัท</th>
                        <th className="pb-2 pr-3 font-medium text-right">พนักงาน</th>
                        <th className="pb-2 pr-3 font-medium text-right">ตรวจแล้ว</th>
                        <th className="pb-2 font-medium text-right">ผิดปกติ</th>
                      </tr>
                    </thead>
                    <tbody>
                      {compQ.data.map((comp) => (
                        <tr key={comp.companyName} className="border-b last:border-0 hover:bg-muted/50">
                          <td className="py-2.5 pr-3 font-medium truncate max-w-[180px]">{comp.companyName}</td>
                          <td className="py-2.5 pr-3 text-right">{comp.totalEmployees}</td>
                          <td className="py-2.5 pr-3 text-right text-emerald-600 font-medium">{comp.checkedUp}</td>
                          <td className="py-2.5 text-right">
                            {comp.abnormalCount > 0 ? (
                              <span className="text-red-600 font-medium">{comp.abnormalCount}</span>
                            ) : (
                              <span className="text-muted-foreground">0</span>
                            )}
                          </td>
                        </tr>
                      ))}
                    </tbody>
                  </table>
                </div>
              ) : (
                <p className="text-sm text-muted-foreground text-center py-8">ไม่พบข้อมูลบริษัท</p>
              )}
            </CardContent>
          </Card>
        </div>
      </Section>

      {/* ================================================================= */}
      {/* SECTION 5: DEMOGRAPHICS                                           */}
      {/* ================================================================= */}
      <Section id="demographics" title="ข้อมูลประชากรผู้ตรวจ" icon={Users}>
        <Card className="card-shadow">
          <CardHeader className="pb-2">
            <CardTitle className="text-sm font-semibold">กลุ่มอายุ & เพศ (90 วัน)</CardTitle>
          </CardHeader>
          <CardContent>
            {demoQ.isLoading ? <Skeleton className="h-[250px] w-full" /> : (
              <ResponsiveContainer width="100%" height={250}>
                <BarChart data={demoQ.data ?? []}>
                  <CartesianGrid strokeDasharray="3 3" stroke="hsl(var(--border))" />
                  <XAxis dataKey="group" tick={{ fontSize: 11 }} />
                  <YAxis tick={{ fontSize: 11 }} />
                  <Tooltip
                    contentStyle={{ borderRadius: '8px', border: '1px solid hsl(var(--border))', background: 'hsl(var(--card))' }}
                    formatter={(v: unknown) => [`${v} คน`]}
                  />
                  <Bar dataKey="male" name="ชาย" fill="hsl(210, 100%, 50%)" radius={[4, 4, 0, 0]} />
                  <Bar dataKey="female" name="หญิง" fill="hsl(340, 75%, 55%)" radius={[4, 4, 0, 0]} />
                </BarChart>
              </ResponsiveContainer>
            )}
          </CardContent>
        </Card>
      </Section>

      {/* ================================================================= */}
      {/* SECTION 6: TODAY'S VISIT TABLE                                    */}
      {/* ================================================================= */}
      <Section id="visits" title="รายชื่อผู้ตรวจวันนี้" icon={ClipboardList}>
        <Card className="card-shadow">
          <CardContent className="p-5">
            {visitsQ.isLoading ? (
              <div className="space-y-2">{Array.from({ length: 5 }).map((_, i) => <Skeleton key={i} className="h-12 w-full" />)}</div>
            ) : visitsQ.data && visitsQ.data.length > 0 ? (
              <div className="overflow-x-auto">
                <table className="w-full text-sm">
                  <thead>
                    <tr className="border-b text-left text-muted-foreground">
                      <th className="pb-3 pr-4 font-medium">HN</th>
                      <th className="pb-3 pr-4 font-medium">ชื่อ-สกุล</th>
                      <th className="pb-3 pr-4 font-medium">อายุ</th>
                      <th className="pb-3 pr-4 font-medium">เพศ</th>
                      <th className="pb-3 pr-4 font-medium">เวลา</th>
                      <th className="pb-3 pr-4 font-medium">โปรแกรม</th>
                      <th className="pb-3 pr-4 font-medium">บริษัท</th>
                      <th className="pb-3 font-medium">สถานะ</th>
                    </tr>
                  </thead>
                  <tbody>
                    {visitsQ.data.map((v) => (
                      <tr key={v.vn} className="border-b last:border-0 hover:bg-muted/50 transition-colors">
                        <td className="py-2.5 pr-4 font-mono text-xs">{v.hn}</td>
                        <td className="py-2.5 pr-4 font-medium">{v.patientName}</td>
                        <td className="py-2.5 pr-4">{v.age}</td>
                        <td className="py-2.5 pr-4">
                          <span className={`inline-flex items-center rounded-full px-2 py-0.5 text-xs font-medium ${v.sex === 'ชาย' ? 'bg-blue-100 text-blue-700' : 'bg-pink-100 text-pink-700'}`}>
                            {v.sex}
                          </span>
                        </td>
                        <td className="py-2.5 pr-4 text-xs text-muted-foreground">{v.vsttime}</td>
                        <td className="py-2.5 pr-4 text-muted-foreground">{v.programName}</td>
                        <td className="py-2.5 pr-4 text-muted-foreground">{v.companyName}</td>
                        <td className="py-2.5">
                          <span className={`inline-flex items-center rounded-full px-2.5 py-0.5 text-xs font-medium ${
                            v.status.includes('เสร็จ')
                              ? 'bg-emerald-100 text-emerald-700'
                              : 'bg-amber-100 text-amber-700'
                          }`}>
                            {v.status}
                          </span>
                        </td>
                      </tr>
                    ))}
                  </tbody>
                </table>
                <p className="text-xs text-muted-foreground mt-3 text-right">
                  แสดง {visitsQ.data.length} รายการ (สูงสุด 50)
                </p>
              </div>
            ) : (
              <div className="flex flex-col items-center justify-center py-12 text-muted-foreground">
                <Users className="h-10 w-10 mb-3 opacity-40" />
                <p className="text-sm">ยังไม่มีข้อมูลผู้ตรวจวันนี้</p>
              </div>
            )}
          </CardContent>
        </Card>
      </Section>
    </div>
  )
}
