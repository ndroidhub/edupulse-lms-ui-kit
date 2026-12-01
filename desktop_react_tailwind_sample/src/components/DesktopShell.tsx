import React, { useState } from 'react';
import { Link } from 'react-router-dom';
import {
  Bolt,
  Calendar,
  Code2,
  Compass,
  Grid,
  Moon,
  Search,
  Settings,
  Sparkles,
  Sun,
  Users,
  Video,
  Briefcase,
  BarChart3,
  X,
} from 'lucide-react';
import { COHORT_USER } from '../data/cohortData';
import { DESKTOP_SCREENS, DesktopScreenMeta } from '../data/desktopScreens';

const NAV_ITEMS = [
  { label: 'Bento Hub', icon: Grid, target: '/preview/D001' },
  { label: 'Timetable', icon: Calendar, target: '/preview/D002' },
  { label: 'Live Studio', icon: Video, target: '/preview/D004' },
  { label: 'Courses', icon: Compass, target: '/preview/D007' },
  { label: 'Mentors', icon: Users, target: '/preview/D015' },
  { label: 'Projects', icon: Code2, target: '/preview/D019' },
  { label: 'Telemetry', icon: BarChart3, target: '/preview/D025' },
  { label: 'PulseAI', icon: Sparkles, target: '/preview/D031' },
  { label: 'Careers', icon: Briefcase, target: '/preview/D037' },
  { label: 'Settings', icon: Settings, target: '/preview/D041' },
];

interface DesktopShellProps {
  screen: DesktopScreenMeta;
  isDark: boolean;
  onToggleTheme: () => void;
  children: React.ReactNode;
}

export const DesktopShell: React.FC<DesktopShellProps> = ({
  screen,
  isDark,
  onToggleTheme,
  children,
}) => {
  const [cmdOpen, setCmdOpen] = useState(false);
  const [cmdQuery, setCmdQuery] = useState('');

  const filteredCmd = DESKTOP_SCREENS.filter(
    (s) =>
      s.id.toLowerCase().includes(cmdQuery.toLowerCase()) ||
      s.title.toLowerCase().includes(cmdQuery.toLowerCase()),
  ).slice(0, 8);

  return (
    <div className="min-h-screen w-full min-w-[1280px] bg-[#F5F6F8] dark:bg-[#0B1120] text-[#0F172A] dark:text-[#F8FAFC] flex relative overflow-x-auto">
      {/* Persistent 240px Sidebar */}
      <aside className="w-[240px] shrink-0 bg-white dark:bg-[#131C31] border-r border-[#E5E7EB] dark:border-[#26334D] flex flex-col justify-between p-4">
        <div>
          <Link to="/" className="flex items-center gap-3 px-2 py-3 mb-4">
            <div className="w-9 h-9 rounded-xl bg-[#0F172A] dark:bg-[#F8FAFC] flex items-center justify-center">
              <Bolt className="w-5 h-5 text-[#4ADE80]" />
            </div>
            <div>
              <div className="font-bold text-sm leading-tight">EduPulse</div>
              <div className="text-[11px] text-[#64748B] font-semibold">
                Desktop • {screen.id}
              </div>
            </div>
          </Link>

          <nav className="space-y-1">
            {NAV_ITEMS.map((item, idx) => {
              const Icon = item.icon;
              const active = idx === screen.navIndex;
              return (
                <Link
                  key={item.label}
                  to={item.target}
                  className={`flex items-center gap-3 px-3 py-2.5 rounded-2xl text-sm font-semibold transition ${
                    active
                      ? 'bg-[#0F172A] text-white dark:bg-[#F8FAFC] dark:text-[#0B1120]'
                      : 'text-[#475569] dark:text-[#94A3B8] hover:bg-[#F5F6F8] dark:hover:bg-[#1E293B]'
                  }`}
                >
                  <Icon className="w-4 h-4" />
                  <span>{item.label}</span>
                </Link>
              );
            })}
          </nav>
        </div>

        <div className="p-3 rounded-2xl bg-[#D8F8B8] dark:bg-[#132F25] flex items-center gap-3">
          <div className="w-8 h-8 rounded-full bg-[#0F172A] text-white flex items-center justify-center text-xs font-extrabold">
            {COHORT_USER.initials}
          </div>
          <div className="min-w-0">
            <div className="text-xs font-bold text-[#14532D] dark:text-[#D8F8B8] truncate">
              {COHORT_USER.name}
            </div>
            <div className="text-[11px] text-[#14532D]/80 dark:text-[#D8F8B8]/80">
              {COHORT_USER.timezone} • {COHORT_USER.xp} XP
            </div>
          </div>
        </div>
      </aside>

      {/* Main Content Area */}
      <div className="flex-1 flex flex-col min-w-0">
        <header className="h-[68px] px-7 bg-white/85 dark:bg-[#131C31]/85 backdrop-blur border-b border-[#E5E7EB] dark:border-[#26334D] flex items-center justify-between">
          <div>
            <h1 className="text-lg font-bold tracking-tight">{screen.title}</h1>
            <p className="text-xs text-[#64748B] dark:text-[#94A3B8]">
              {screen.subtitle}
            </p>
          </div>
          <div className="flex items-center gap-3">
            <button
              onClick={() => setCmdOpen(true)}
              className="flex items-center gap-2 px-3.5 py-2 rounded-full bg-[#F5F6F8] dark:bg-[#1E293B] border border-[#E5E7EB] dark:border-[#26334D] text-xs font-semibold text-[#475569] dark:text-[#94A3B8]"
            >
              <Search className="w-3.5 h-3.5" />
              <span>⌘K Quick Jump</span>
            </button>
            <button
              onClick={onToggleTheme}
              aria-label="Toggle theme"
              className="p-2.5 rounded-full bg-[#F5F6F8] dark:bg-[#1E293B] border border-[#E5E7EB] dark:border-[#26334D]"
            >
              {isDark ? (
                <Sun className="w-4 h-4 text-amber-400" />
              ) : (
                <Moon className="w-4 h-4 text-slate-700" />
              )}
            </button>
            <Link
              to="/"
              className="px-3.5 py-2 rounded-full bg-[#0F172A] text-white dark:bg-[#F8FAFC] dark:text-[#0B1120] text-xs font-bold"
            >
              All 50 Screens
            </Link>
          </div>
        </header>

        <main className="p-7 max-w-[1200px] w-full mx-auto">{children}</main>
      </div>

      {/* Command Palette Modal */}
      {cmdOpen && (
        <div className="fixed inset-0 z-50 bg-black/40 backdrop-blur-sm flex items-start justify-center pt-24">
          <div className="w-full max-w-lg rounded-3xl bg-white dark:bg-[#131C31] border border-[#E5E7EB] dark:border-[#26334D] shadow-2xl p-5">
            <div className="flex items-center gap-3 border-b border-[#E5E7EB] dark:border-[#26334D] pb-3 mb-3">
              <Search className="w-4 h-4 text-[#64748B]" />
              <input
                autoFocus
                value={cmdQuery}
                onChange={(e) => setCmdQuery(e.target.value)}
                placeholder="Jump to D001..D050..."
                className="flex-1 bg-transparent outline-none text-sm"
              />
              <button onClick={() => setCmdOpen(false)}>
                <X className="w-4 h-4" />
              </button>
            </div>
            <div className="space-y-1 max-h-72 overflow-y-auto">
              {filteredCmd.map((s) => (
                <Link
                  key={s.id}
                  to={`/preview/${s.id}`}
                  onClick={() => setCmdOpen(false)}
                  className="flex items-center justify-between px-3 py-2 rounded-xl hover:bg-[#F5F6F8] dark:hover:bg-[#1E293B] text-sm"
                >
                  <span className="font-semibold">
                    {s.id} — {s.title}
                  </span>
                  <span className="text-xs text-[#64748B]">{s.category}</span>
                </Link>
              ))}
            </div>
          </div>
        </div>
      )}
    </div>
  );
};
