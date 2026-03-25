import { useState } from 'react'
import { LoadingSpinner } from '@/components/layout/LoadingSpinner'
import { ClipboardCheck, KeyRound, ArrowRight, Stethoscope, HeartPulse, FlaskConical, ShieldCheck } from 'lucide-react'

interface LoginFormProps {
  onConnect: (sessionId: string) => Promise<boolean>
  error?: Error | null
  isConnecting: boolean
}

const FEATURES = [
  { icon: Stethoscope, label: 'ติดตามผลตรวจสุขภาพ' },
  { icon: HeartPulse, label: 'วิเคราะห์ผลผิดปกติ' },
  { icon: FlaskConical, label: 'สรุปผล Lab อัตโนมัติ' },
  { icon: ShieldCheck, label: 'เชื่อมต่อปลอดภัย' },
]

export function LoginForm({ onConnect, error, isConnecting }: LoginFormProps) {
  const [sessionId, setSessionId] = useState('')

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault()
    const trimmed = sessionId.trim()
    if (!trimmed) return
    await onConnect(trimmed)
  }

  return (
    <div className="flex min-h-screen items-center justify-center bg-gradient-to-br from-slate-900 via-blue-950 to-slate-900 p-4">
      {/* Subtle background pattern */}
      <div className="absolute inset-0 overflow-hidden">
        <div className="absolute -top-40 -right-40 h-80 w-80 rounded-full bg-blue-500/10 blur-3xl" />
        <div className="absolute -bottom-40 -left-40 h-80 w-80 rounded-full bg-indigo-500/10 blur-3xl" />
      </div>

      <div className="relative z-10 w-full max-w-md">
        {/* Logo & Title Card */}
        <div className="text-center mb-8">
          <div className="inline-flex h-16 w-16 items-center justify-center rounded-2xl bg-gradient-to-br from-blue-500 to-indigo-600 shadow-lg shadow-blue-500/25 mb-4">
            <ClipboardCheck className="h-8 w-8 text-white" />
          </div>
          <h1 className="text-3xl font-bold text-white tracking-tight">
            Checkup Dashboard
          </h1>
          <p className="mt-2 text-sm text-blue-200/60">
            ระบบแดชบอร์ดตรวจสุขภาพ
          </p>
        </div>

        {/* Login Card */}
        <div className="rounded-2xl border border-white/10 bg-white/5 p-6 shadow-2xl backdrop-blur-xl">
          <form onSubmit={handleSubmit} className="space-y-5">
            <div>
              <label htmlFor="session-id" className="flex items-center gap-2 text-sm font-medium text-white/80 mb-2">
                <KeyRound className="h-4 w-4 text-blue-400" />
                รหัสเซสชัน BMS
              </label>
              <input
                id="session-id"
                type="text"
                value={sessionId}
                onChange={(e) => setSessionId(e.target.value)}
                placeholder="02FA45D1-91EF-4D6E-B341-ED1436343807"
                disabled={isConnecting}
                className="flex h-12 w-full rounded-xl border border-white/10 bg-white/5 px-4 py-2 text-sm text-white placeholder:text-white/25 focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-blue-500/50 focus-visible:border-blue-500/50 disabled:cursor-not-allowed disabled:opacity-50 transition-all"
              />
            </div>

            {error && (
              <div className="rounded-xl border border-red-500/20 bg-red-500/10 p-3 text-sm text-red-300 flex items-start gap-2">
                <span className="shrink-0 mt-0.5 h-4 w-4 rounded-full bg-red-500/20 flex items-center justify-center text-red-400 text-xs">!</span>
                {error.message}
              </div>
            )}

            <button
              type="submit"
              disabled={isConnecting || !sessionId.trim()}
              className="group relative inline-flex w-full items-center justify-center gap-2 rounded-xl bg-gradient-to-r from-blue-500 to-indigo-600 px-4 py-3 text-sm font-semibold text-white shadow-lg shadow-blue-500/25 hover:shadow-blue-500/40 hover:from-blue-600 hover:to-indigo-700 disabled:pointer-events-none disabled:opacity-40 transition-all duration-300"
            >
              {isConnecting ? (
                <LoadingSpinner size="sm" message="กำลังเชื่อมต่อ..." />
              ) : (
                <>
                  เชื่อมต่อ
                  <ArrowRight className="h-4 w-4 transition-transform group-hover:translate-x-1" />
                </>
              )}
            </button>
          </form>

          {/* Divider */}
          <div className="my-5 flex items-center gap-3">
            <div className="h-px flex-1 bg-white/10" />
            <span className="text-[11px] uppercase tracking-widest text-white/20">คุณสมบัติ</span>
            <div className="h-px flex-1 bg-white/10" />
          </div>

          {/* Feature badges */}
          <div className="grid grid-cols-2 gap-2">
            {FEATURES.map((f) => {
              const Icon = f.icon
              return (
                <div key={f.label} className="flex items-center gap-2 rounded-lg border border-white/5 bg-white/[0.02] px-3 py-2">
                  <Icon className="h-4 w-4 text-blue-400/70 shrink-0" />
                  <span className="text-xs text-white/50">{f.label}</span>
                </div>
              )
            })}
          </div>
        </div>

        {/* Footer */}
        <p className="text-center text-[11px] text-white/25 mt-6">
          รหัสเซสชันได้รับจาก URL ของระบบ HOSxP หรือผู้ดูแลระบบ
        </p>
      </div>
    </div>
  )
}
