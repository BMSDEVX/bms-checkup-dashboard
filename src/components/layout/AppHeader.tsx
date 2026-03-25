import { useState, useRef, useEffect } from 'react';
import { useBmsSessionContext } from '@/contexts/BmsSessionContext';
import { ClipboardCheck, LogOut, ChevronDown } from 'lucide-react';

export function AppHeader() {
  const { session, disconnectSession } = useBmsSessionContext();
  const [menuOpen, setMenuOpen] = useState(false);
  const menuRef = useRef<HTMLDivElement>(null);

  const databaseLabel =
    session?.databaseType === 'postgresql' ? 'PostgreSQL' : 'MySQL';

  const userInitial = session?.userInfo.name?.charAt(0).toUpperCase() ?? '?';

  // Close menu on outside click
  useEffect(() => {
    function handleClick(e: MouseEvent) {
      if (menuRef.current && !menuRef.current.contains(e.target as Node)) {
        setMenuOpen(false);
      }
    }
    document.addEventListener('mousedown', handleClick);
    return () => document.removeEventListener('mousedown', handleClick);
  }, []);

  return (
    <header className="sticky top-0 z-50 flex h-14 items-center justify-between gradient-header px-6 shadow-xl">
      {/* Left: Logo + title */}
      <div className="flex items-center gap-3">
        <div className="flex h-9 w-9 items-center justify-center rounded-xl bg-blue-500/20 ring-1 ring-blue-400/30">
          <ClipboardCheck className="h-5 w-5 text-blue-400" />
        </div>
        <div className="flex flex-col">
          <h1 className="text-base font-bold leading-tight tracking-tight text-white">
            Checkup Dashboard
          </h1>
          <span className="text-[10px] leading-tight text-blue-300/60">
            ระบบตรวจสุขภาพ
          </span>
        </div>
      </div>

      {/* Right: Status + User dropdown */}
      <div className="flex items-center gap-4">
        {session && (
          <>
            {/* Connection dot */}
            <div className="flex items-center gap-2">
              <span className="relative flex h-2 w-2">
                <span className="absolute inline-flex h-full w-full animate-ping rounded-full bg-emerald-400 opacity-75" />
                <span className="relative inline-flex h-2 w-2 rounded-full bg-emerald-500" />
              </span>
              <span className="text-xs font-medium text-emerald-300/80">
                เชื่อมต่อแล้ว
              </span>
            </div>

            {/* Avatar + dropdown */}
            <div className="relative" ref={menuRef}>
              <button
                onClick={() => setMenuOpen(!menuOpen)}
                className="flex items-center gap-2 rounded-lg px-2 py-1.5 transition-colors hover:bg-white/5"
              >
                <div className="flex h-8 w-8 items-center justify-center rounded-full bg-gradient-to-br from-blue-500 to-indigo-600 text-sm font-semibold text-white shadow-md">
                  {userInitial}
                </div>
                <ChevronDown className={`h-3.5 w-3.5 text-white/40 transition-transform duration-200 ${menuOpen ? 'rotate-180' : ''}`} />
              </button>

              {/* Dropdown menu */}
              {menuOpen && (
                <div className="absolute right-0 top-full mt-2 w-56 rounded-xl border border-white/10 bg-slate-800/95 p-1.5 shadow-2xl backdrop-blur-xl animate-fade-in">
                  {/* User info */}
                  <div className="px-3 py-2.5 border-b border-white/5 mb-1">
                    <p className="text-sm font-medium text-white">{session.userInfo.name}</p>
                    <p className="text-[11px] text-white/40 mt-0.5">{session.userInfo.position}</p>
                    <p className="text-[11px] text-white/30">{session.userInfo.department}</p>
                  </div>

                  {/* Session info */}
                  <div className="px-3 py-2 border-b border-white/5 mb-1 space-y-1">
                    <div className="flex items-center justify-between text-[11px]">
                      <span className="text-white/30">ประเภท</span>
                      <span className="text-white/60">{databaseLabel}</span>
                    </div>
                    {session.databaseName && (
                      <div className="flex items-center justify-between text-[11px]">
                        <span className="text-white/30">ฐานข้อมูล</span>
                        <span className="text-white/60">{session.databaseName}</span>
                      </div>
                    )}
                  </div>

                  {/* Logout button */}
                  <button
                    onClick={() => {
                      setMenuOpen(false);
                      disconnectSession();
                    }}
                    className="flex w-full items-center gap-2.5 rounded-lg px-3 py-2.5 text-sm text-red-400 transition-colors hover:bg-red-500/10"
                  >
                    <LogOut className="h-4 w-4" />
                    ออกจากระบบ
                  </button>
                </div>
              )}
            </div>
          </>
        )}
      </div>
    </header>
  );
}
