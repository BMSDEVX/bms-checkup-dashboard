import { LoginForm } from './LoginForm'
import { TimerOff } from 'lucide-react'

interface SessionExpiredProps {
  onReconnect: (sessionId: string) => Promise<boolean>
  error?: Error | null
  isConnecting: boolean
}

export function SessionExpired({ onReconnect, error, isConnecting }: SessionExpiredProps) {
  return (
    <div className="flex min-h-screen items-center justify-center bg-gradient-to-br from-slate-900 via-blue-950 to-slate-900 p-4">
      <div className="absolute inset-0 overflow-hidden">
        <div className="absolute -top-40 -right-40 h-80 w-80 rounded-full bg-red-500/10 blur-3xl" />
        <div className="absolute -bottom-40 -left-40 h-80 w-80 rounded-full bg-orange-500/10 blur-3xl" />
      </div>

      <div className="relative z-10 w-full max-w-md space-y-6">
        {/* Expired banner */}
        <div className="rounded-2xl border border-amber-500/20 bg-amber-500/5 p-5 text-center backdrop-blur-xl">
          <div className="inline-flex h-12 w-12 items-center justify-center rounded-full bg-amber-500/10 mb-3">
            <TimerOff className="h-6 w-6 text-amber-400" />
          </div>
          <h2 className="text-lg font-semibold text-white">เซสชันหมดอายุ</h2>
          <p className="mt-1.5 text-sm text-amber-200/60">
            เซสชัน BMS ของคุณหมดอายุแล้ว กรุณาป้อนรหัสเซสชันใหม่
          </p>
        </div>

        <LoginForm onConnect={onReconnect} error={error} isConnecting={isConnecting} />
      </div>
    </div>
  )
}
