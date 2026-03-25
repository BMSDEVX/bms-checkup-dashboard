import { BrowserRouter } from 'react-router-dom'
import { BmsSessionProvider } from '@/contexts/BmsSessionContext'
import { SessionValidator } from '@/components/session/SessionValidator'
import { AppLayout } from '@/components/layout/AppLayout'
import CheckupDashboard from '@/pages/CheckupDashboard'

export default function App() {
  return (
    <BrowserRouter>
      <BmsSessionProvider>
        <SessionValidator>
          <AppLayout>
            <CheckupDashboard />
          </AppLayout>
        </SessionValidator>
      </BmsSessionProvider>
    </BrowserRouter>
  )
}
