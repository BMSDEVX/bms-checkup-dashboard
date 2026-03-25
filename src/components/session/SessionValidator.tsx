import type { ReactNode } from 'react'
import { useBmsSessionContext } from '@/contexts/BmsSessionContext'
import { LoginForm } from './LoginForm'
import { SessionExpired } from './SessionExpired'
import { ClipboardCheck, Loader2, Wifi, Database, ShieldCheck } from 'lucide-react'

interface SessionValidatorProps {
  children: ReactNode
}

const STEPS = [
  { icon: Wifi, label: 'เชื่อมต่อเซิร์ฟเวอร์', delay: '0s' },
  { icon: ShieldCheck, label: 'ตรวจสอบสิทธิ์', delay: '0.6s' },
  { icon: Database, label: 'เตรียมฐานข้อมูล', delay: '1.2s' },
]

export function SessionValidator({ children }: SessionValidatorProps) {
  const { sessionState, error, connectSession } = useBmsSessionContext()

  if (sessionState === 'connecting') {
    return (
      <div className="flex min-h-screen items-center justify-center bg-gradient-to-br from-slate-900 via-blue-950 to-slate-900">
        {/* Background glow */}
        <div className="absolute inset-0 overflow-hidden pointer-events-none">
          <div className="absolute top-1/2 left-1/2 -translate-x-1/2 -translate-y-1/2 h-[500px] w-[500px] rounded-full bg-blue-500/5 blur-3xl" />
        </div>

        <div className="relative z-10 flex flex-col items-center gap-8 w-full max-w-xs">
          {/* Animated logo */}
          <div className="relative">
            <div className="h-20 w-20 rounded-2xl bg-gradient-to-br from-blue-500 to-indigo-600 flex items-center justify-center shadow-2xl shadow-blue-500/30 animate-pulse-glow">
              <ClipboardCheck className="h-10 w-10 text-white" />
            </div>
            <div className="absolute -bottom-1.5 -right-1.5 h-7 w-7 rounded-full bg-slate-900 ring-2 ring-slate-800 flex items-center justify-center">
              <Loader2 className="h-4 w-4 text-blue-400 animate-spin" />
            </div>
          </div>

          {/* Title */}
          <div className="text-center">
            <h2 className="text-lg font-bold text-white">กำลังเชื่อมต่อ</h2>
            <p className="text-xs text-white/40 mt-1">Checkup Dashboard</p>
          </div>

          {/* Step indicators */}
          <div className="w-full space-y-3">
            {STEPS.map((step) => {
              const Icon = step.icon
              return (
                <div
                  key={step.label}
                  className="flex items-center gap-3 rounded-xl border border-white/5 bg-white/[0.03] px-4 py-3 animate-slide-up"
                  style={{ animationDelay: step.delay, opacity: 0 }}
                >
                  <div className="h-8 w-8 rounded-lg bg-blue-500/10 flex items-center justify-center shrink-0">
                    <Icon className="h-4 w-4 text-blue-400" />
                  </div>
                  <span className="text-sm text-white/60">{step.label}</span>
                  <Loader2 className="h-3.5 w-3.5 text-white/20 animate-spin ml-auto" />
                </div>
              )
            })}
          </div>

          {/* Progress bar */}
          <div className="w-full">
            <div className="h-1 w-full rounded-full bg-white/5 overflow-hidden">
              <div className="h-full rounded-full bg-gradient-to-r from-blue-500 to-indigo-500 animate-[progress_2s_ease-in-out_infinite]" style={{ width: '60%', animation: 'progress 2s ease-in-out infinite' }} />
            </div>
          </div>
        </div>

        {/* Progress bar animation */}
        <style>{`
          @keyframes progress {
            0% { width: 0%; opacity: 0.5; }
            50% { width: 80%; opacity: 1; }
            100% { width: 100%; opacity: 0.5; }
          }
        `}</style>
      </div>
    )
  }

  if (sessionState === 'expired') {
    return (
      <SessionExpired
        onReconnect={connectSession}
        error={error}
        isConnecting={false}
      />
    )
  }

  if (sessionState === 'disconnected') {
    return (
      <LoginForm
        onConnect={connectSession}
        error={error}
        isConnecting={false}
      />
    )
  }

  return <>{children}</>
}
