import React, { useState } from 'react';
import {
  ACTIVE_LESSONS,
  COHORT_USER,
  INVOICES,
  MENTORS,
  THURSDAY_SLOTS,
} from '../data/cohortData';
import { DesktopScreenMeta } from '../data/desktopScreens';
import {
  ArrowUpDown,
  Award,
  Code2,
  MessageCircle,
  Play,
  QrCode,
  Video,
} from 'lucide-react';

export const ScreenRenderer: React.FC<{ screen: DesktopScreenMeta }> = ({
  screen,
}) => {
  const [selectedDay, setSelectedDay] = useState(2);
  const [sortAsc, setSortAsc] = useState(true);
  const [goalHours, setGoalHours] = useState(24);
  const [installments, setInstallments] = useState(false);

  if (screen.archetype === 'bento') {
    return (
      <div className="space-y-6">
        <div className="grid grid-cols-12 gap-5">
          <div className="col-span-6 rounded-bento bg-[#D8F8B8] dark:bg-[#132F25] border border-[#4ADE80]/40 p-6 flex flex-col justify-between">
            <div className="flex items-center justify-between">
              <span className="px-3 py-1 rounded-full bg-[#0F172A] text-white text-xs font-bold">
                Jan 15 • Thursday
              </span>
              <span className="text-xs font-bold text-[#14532D] dark:text-[#D8F8B8]">
                Live Studio Schedule
              </span>
            </div>
            <div className="mt-5 space-y-2 text-[#14532D] dark:text-[#D8F8B8]">
              <div className="font-bold text-base">
                Intro to Front-End Development • 09:15–11:45 AM PST
              </div>
              <div className="font-semibold text-sm opacity-85">
                Digital Product Creation • 12:45–03:00 PM PST
              </div>
            </div>
          </div>

          <div className="col-span-3 rounded-bento bg-[#F9E2F4] dark:bg-[#2E1630] border border-[#EC4899]/35 p-6 flex flex-col justify-between">
            <div className="w-10 h-10 rounded-2xl bg-white dark:bg-[#131C31] flex items-center justify-center">
              <MessageCircle className="w-5 h-5 text-[#EC4899]" />
            </div>
            <div className="font-bold text-lg text-[#831843] dark:text-[#F9E2F4] mt-3">
              Let&apos;s talk right now!
            </div>
            <button className="mt-4 w-full py-2.5 rounded-full bg-[#0F172A] text-white dark:bg-[#F8FAFC] dark:text-[#0B1120] text-xs font-bold">
              Start chat →
            </button>
          </div>

          <div className="col-span-3 rounded-bento bg-[#DCEEFF] dark:bg-[#132542] border border-[#3B82F6]/35 p-6 flex flex-col items-center justify-center">
            <div className="relative w-28 h-28 flex items-center justify-center">
              <svg className="w-28 h-28 -rotate-90" viewBox="0 0 100 100">
                <circle cx="50" cy="50" r="40" stroke="#3B82F6" strokeOpacity="0.2" strokeWidth="10" fill="none" />
                <circle cx="50" cy="50" r="40" stroke="#3B82F6" strokeWidth="10" strokeDasharray="251" strokeDashoffset="55" strokeLinecap="round" fill="none" />
              </svg>
              <div className="absolute text-center">
                <div className="text-xl font-extrabold">{COHORT_USER.hoursSpent}</div>
                <div className="text-[11px] text-[#475569] dark:text-[#94A3B8]">Hours spent</div>
              </div>
            </div>
          </div>
        </div>

        <div className="grid grid-cols-12 gap-5">
          <div className="col-span-8">
            <h2 className="text-lg font-bold mb-3">Active lessons</h2>
            <div className="grid grid-cols-3 gap-4">
              {ACTIVE_LESSONS.map((lesson) => (
                <div
                  key={lesson.id}
                  className="rounded-bento bg-white dark:bg-[#131C31] border border-[#E5E7EB] dark:border-[#26334D] p-5 space-y-4"
                >
                  <div>
                    <div className="font-bold text-sm">{lesson.title}</div>
                    <div className="text-xs text-[#64748B]">{lesson.subtitle}</div>
                  </div>
                  <div className="flex gap-1">
                    {Array.from({ length: lesson.total }).map((_, idx) => (
                      <div
                        key={idx}
                        className="h-3 flex-1 rounded-full"
                        style={{ backgroundColor: idx < lesson.filled ? lesson.color : '#E5E7EB' }}
                      />
                    ))}
                  </div>
                  <div className="text-xs text-[#64748B]">Mentor: {lesson.mentor}</div>
                </div>
              ))}
            </div>
          </div>
          <div className="col-span-4">
            <h2 className="text-lg font-bold mb-3">Upcoming Deadlines</h2>
            <div className="rounded-bento bg-white dark:bg-[#131C31] border border-[#E5E7EB] dark:border-[#26334D] p-5 space-y-3">
              <div>
                <div className="font-bold text-sm">Bento Design Token Lab</div>
                <div className="text-xs text-[#64748B]">Due Jan 18 • 100 pts • PR #42</div>
              </div>
              <div className="border-t border-[#E5E7EB] dark:border-[#26334D] pt-3">
                <div className="font-bold text-sm">1:1 Portfolio Critique</div>
                <div className="text-xs text-[#64748B]">Thu 4:00 PM PST • David Miller</div>
              </div>
            </div>
          </div>
        </div>
      </div>
    );
  }

  if (screen.archetype === 'timetable') {
    const days = ['12 Mon', '13 Tue', '14 Wed', '15 Thu', '16 Fri', '17 Sat', '18 Sun'];
    return (
      <div className="space-y-6">
        <div className="grid grid-cols-7 gap-2">
          {days.map((d, i) => (
            <button
              key={d}
              onClick={() => setSelectedDay(i)}
              className={`py-2.5 rounded-full text-xs font-bold border transition ${
                selectedDay === i
                  ? 'bg-[#0F172A] text-white border-[#0F172A] dark:bg-[#F8FAFC] dark:text-[#0B1120]'
                  : 'bg-white dark:bg-[#131C31] border-[#E5E7EB] dark:border-[#26334D]'
              }`}
            >
              {d}
            </button>
          ))}
        </div>
        <div className="grid grid-cols-2 gap-5">
          {THURSDAY_SLOTS.map((slot) => (
            <div
              key={slot.hour}
              className="rounded-bento bg-white dark:bg-[#131C31] border border-[#E5E7EB] dark:border-[#26334D] p-6 flex flex-col justify-between gap-4"
            >
              <div className="flex items-center justify-between">
                <span className="text-xs font-bold text-[#64748B]">
                  {slot.hour} • {slot.range}
                </span>
                {slot.video && (
                  <span className="inline-flex items-center gap-1.5 px-3 py-1 rounded-full bg-[#0F172A] text-white text-xs font-bold">
                    <Video className="w-3.5 h-3.5" /> Video
                  </span>
                )}
              </div>
              <div>
                <div className="font-bold text-base">{slot.title}</div>
                <div className="text-xs text-[#64748B] mt-1">{slot.mentor} • {slot.room}</div>
              </div>
            </div>
          ))}
        </div>
      </div>
    );
  }

  if (screen.archetype === 'live') {
    return (
      <div className="grid grid-cols-12 gap-6">
        <div className="col-span-8 h-[400px] rounded-bento bg-[#0F172A] text-white p-7 flex flex-col justify-between">
          <div className="flex items-center justify-between">
            <span className="px-3 py-1 rounded-full bg-[#EF4444] text-xs font-extrabold">1080p60 LIVE</span>
            <span className="text-xs text-white/70">{screen.metric}</span>
          </div>
          <div className="mx-auto w-16 h-16 rounded-full bg-[#4ADE80] text-[#0F172A] flex items-center justify-center">
            <Play className="w-7 h-7" />
          </div>
          <div className="font-bold text-base">{screen.title} • {screen.subtitle}</div>
        </div>
        <div className="col-span-4 space-y-3">
          {MENTORS.slice(0, 3).map((m) => (
            <div key={m.id} className="p-4 rounded-2xl bg-[#DCEEFF] dark:bg-[#132542] flex items-center gap-3">
              <div className="w-9 h-9 rounded-full bg-[#3B82F6] text-white flex items-center justify-center text-xs font-bold">{m.initials}</div>
              <div className="min-w-0">
                <div className="font-bold text-sm truncate">{m.name}</div>
                <div className="text-xs opacity-80 truncate">{m.company}</div>
              </div>
            </div>
          ))}
        </div>
      </div>
    );
  }

  if (screen.archetype === 'kanban') {
    const cols = ['Up Next', 'In Progress', 'Completed'];
    return (
      <div className="grid grid-cols-3 gap-5">
        {cols.map((col, cIdx) => (
          <div
            key={col}
            className={`rounded-bento p-5 border border-[#E5E7EB] dark:border-[#26334D] space-y-3 ${
              cIdx === 1 ? 'bg-[#DCEEFF] dark:bg-[#132542]' : 'bg-white dark:bg-[#131C31]'
            }`}
          >
            <div className="font-bold text-sm">{col}</div>
            {ACTIVE_LESSONS.map((l) => (
              <div key={l.id} className="p-4 rounded-2xl bg-white dark:bg-[#0B1120] border border-[#E5E7EB] dark:border-[#26334D] space-y-2">
                <div className="font-bold text-xs">{l.title}</div>
                <div className="text-[11px] text-[#64748B]">{l.subtitle}</div>
              </div>
            ))}
          </div>
        ))}
      </div>
    );
  }

  if (screen.archetype === 'analytics') {
    const bars = [50, 80, 65, 95, 72, 48, 40];
    const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return (
      <div className="grid grid-cols-12 gap-6">
        <div className="col-span-6 rounded-bento bg-[#DCEEFF] dark:bg-[#132542] p-7 flex items-center gap-6">
          <div className="text-4xl font-extrabold text-[#3B82F6]">{screen.metric}</div>
          <div>
            <div className="text-lg font-bold">{screen.title}</div>
            <div className="text-xs opacity-80">{screen.subtitle}</div>
          </div>
        </div>
        <div className="col-span-6 rounded-bento bg-[#F9E2F4] dark:bg-[#2E1630] p-7 flex items-end justify-around h-44">
          {bars.map((h, i) => (
            <div key={days[i]} className="flex flex-col items-center gap-2">
              <div
                className="w-6 rounded-full"
                style={{ height: `${h}px`, backgroundColor: i === 3 ? '#0F172A' : '#EC4899' }}
              />
              <span className="text-[11px] font-bold">{days[i]}</span>
            </div>
          ))}
        </div>
      </div>
    );
  }

  if (screen.archetype === 'table') {
    const rows = [...INVOICES].sort((a, b) => (sortAsc ? a.amount - b.amount : b.amount - a.amount));
    return (
      <div className="rounded-bento bg-white dark:bg-[#131C31] border border-[#E5E7EB] dark:border-[#26334D] overflow-hidden">
        <div className="px-6 py-4 border-b border-[#E5E7EB] dark:border-[#26334D] flex items-center justify-between">
          <div className="font-bold text-sm">{screen.title}</div>
          <button
            onClick={() => setSortAsc(!sortAsc)}
            className="inline-flex items-center gap-1.5 px-3 py-1.5 rounded-full bg-[#F5F6F8] dark:bg-[#1E293B] text-xs font-semibold"
          >
            <ArrowUpDown className="w-3.5 h-3.5" /> Sort Amount
          </button>
        </div>
        <table className="w-full text-left text-sm">
          <thead className="bg-[#F9FAFB] dark:bg-[#1E293B] text-xs text-[#64748B]">
            <tr>
              <th className="px-6 py-3">Reference</th>
              <th className="px-6 py-3">Description</th>
              <th className="px-6 py-3">Date</th>
              <th className="px-6 py-3">Amount (USD)</th>
              <th className="px-6 py-3">Status</th>
            </tr>
          </thead>
          <tbody>
            {rows.map((r) => (
              <tr key={r.id} className="border-t border-[#E5E7EB] dark:border-[#26334D]">
                <td className="px-6 py-4 font-semibold">{r.id}</td>
                <td className="px-6 py-4">{r.item}</td>
                <td className="px-6 py-4 text-[#64748B]">{r.date}</td>
                <td className="px-6 py-4 font-bold">${r.amount}.00</td>
                <td className="px-6 py-4">
                  <span className="px-2.5 py-1 rounded-full text-xs font-bold bg-[#D8F8B8] text-[#14532D]">{r.status}</span>
                </td>
              </tr>
            ))}
          </tbody>
        </table>
      </div>
    );
  }

  if (screen.archetype === 'checkout') {
    const due = installments ? '$233.00/mo × 3' : '$699.00 USD';
    return (
      <div className="grid grid-cols-12 gap-6">
        <div className="col-span-7 rounded-bento bg-white dark:bg-[#131C31] border border-[#E5E7EB] dark:border-[#26334D] p-7 space-y-5">
          <h2 className="text-lg font-bold">Stripe USD Tuition Checkout</h2>
          <label className="flex items-center justify-between p-4 rounded-2xl bg-[#F5F6F8] dark:bg-[#1E293B] cursor-pointer">
            <div>
              <div className="font-bold text-sm">Split into 3 monthly payments</div>
              <div className="text-xs text-[#64748B]">0% APR • $233/mo USD</div>
            </div>
            <input type="checkbox" checked={installments} onChange={(e) => setInstallments(e.target.checked)} className="w-5 h-5" />
          </label>
          <button className="w-full py-3.5 rounded-full bg-[#0F172A] text-white dark:bg-[#F8FAFC] dark:text-[#0B1120] text-sm font-bold">
            Confirm & Pay {due}
          </button>
        </div>
        <div className="col-span-5 rounded-bento bg-[#D8F8B8] dark:bg-[#132F25] p-7 text-[#14532D] dark:text-[#D8F8B8] space-y-3">
          <div className="text-xs font-bold uppercase">Order Summary</div>
          <div className="text-2xl font-extrabold">{due}</div>
          <div className="text-sm">Includes 8 weeks live studio + 1:1 mentor access</div>
        </div>
      </div>
    );
  }

  if (['D063', 'D098'].includes(screen.id)) {
    return (
      <div className="space-y-6">
        <div className="grid grid-cols-3 gap-5">
          <div className="rounded-bento bg-[#D8F8B8] dark:bg-[#132F25] p-6 text-[#14532D] dark:text-[#D8F8B8]">
            <div className="text-xs font-bold uppercase">Monthly Recurring Revenue</div>
            <div className="text-3xl font-extrabold mt-2">$148,500 USD</div>
            <div className="text-xs mt-1">+18.4% MoM • 4 US Cohorts</div>
          </div>
          <div className="rounded-bento bg-[#DCEEFF] dark:bg-[#132542] p-6 text-[#1E3A8A] dark:text-[#DCEEFF]">
            <div className="text-xs font-bold uppercase">Active Cohort Seats</div>
            <div className="text-3xl font-extrabold mt-2">142 / 150</div>
            <div className="text-xs mt-1">94.6% Occupancy</div>
          </div>
          <div className="rounded-bento bg-[#F9E2F4] dark:bg-[#2E1630] p-6 text-[#831843] dark:text-[#F9E2F4]">
            <div className="text-xs font-bold uppercase">Enterprise B2B Contracts</div>
            <div className="text-3xl font-extrabold mt-2">$64,200</div>
            <div className="text-xs mt-1">Stripe, Linear &amp; Vercel Teams</div>
          </div>
        </div>
      </div>
    );
  }

  if (['D067', 'D100'].includes(screen.id)) {
    return (
      <div className="grid grid-cols-12 gap-6">
        <div className="col-span-7 rounded-bento bg-white dark:bg-[#131C31] border border-[#E5E7EB] dark:border-[#26334D] p-7 space-y-4">
          <div className="font-bold text-lg">White-Label Academy Branding Studio</div>
          <div className="p-4 rounded-2xl bg-[#F5F6F8] dark:bg-[#1E293B] text-sm font-semibold">
            Custom Domain: learn.youracademy.io (SSL Active)
          </div>
          <div className="flex gap-3">
            {['#D8F8B8', '#DCEEFF', '#F9E2F4', '#4ADE80', '#3B82F6'].map((hex) => (
              <div key={hex} className="flex items-center gap-2 px-3 py-2 rounded-xl border border-[#E5E7EB] dark:border-[#26334D] text-xs font-bold">
                <span className="w-4 h-4 rounded-full" style={{ backgroundColor: hex }} />
                {hex}
              </div>
            ))}
          </div>
        </div>
        <div className="col-span-5 rounded-bento bg-[#D8F8B8] dark:bg-[#132F25] p-7 text-[#14532D] dark:text-[#D8F8B8] flex flex-col justify-between">
          <div className="text-xs font-bold uppercase">1:1 Token Export</div>
          <div className="text-xl font-extrabold">AppTokens + Tailwind + Figma</div>
          <button className="py-3 rounded-full bg-[#0F172A] text-white text-xs font-bold">Save Brand Theme</button>
        </div>
      </div>
    );
  }

  // Code Sandbox, Diff Viewer & Split Workspace (Full-Height Rich IDE)
  if (['D009', 'D022', 'D035', 'D075', 'D081'].includes(screen.id)) {
    const codeLines = [
      { ln: 368, kind: 'ctx', text: 'child: AnimatedContainer(' },
      { ln: 369, kind: 'ctx', text: '  duration: const Duration(milliseconds: 220),' },
      { ln: 370, kind: 'del', text: '- onGenerateRoute: (_) => MaterialPageRoute(builder: (_) => const Splash()),' },
      { ln: 371, kind: 'add', text: '+ key: ValueKey(\'${activeScreen.id}_$_appPreview\'),' },
      { ln: 372, kind: 'add', text: '+ pages: [MaterialPage<void>(key: ValueKey(activeScreen.id), child: view)],' },
      { ln: 373, kind: 'add', text: '+ onDidRemovePage: (_) {},' },
      { ln: 374, kind: 'ctx', text: '),' },
    ];
    return (
      <div className="space-y-6">
        <div className="grid grid-cols-12 gap-6">
          <div className="col-span-7 rounded-bento bg-[#0F172A] text-white p-6 font-mono text-xs space-y-2 border border-[#26334D]">
            <div className="flex items-center justify-between pb-3 border-b border-[#1E293B]">
              <div className="text-[#4ADE80] font-bold flex items-center gap-2">
                <Code2 className="w-4 h-4" /> lib/main.dart • {screen.title}
              </div>
              <span className="px-2.5 py-1 rounded-full bg-[#132F25] text-[#4ADE80] text-[10px] font-bold">PR #42 • +3 / -1</span>
            </div>
            {codeLines.map((l) => (
              <div
                key={l.ln}
                className={`flex items-center gap-3 px-3 py-1.5 rounded-lg ${
                  l.kind === 'del'
                    ? 'bg-[#EF4444]/20 text-[#FCA5A5]'
                    : l.kind === 'add'
                      ? 'bg-[#4ADE80]/20 text-[#86EFAC]'
                      : 'text-[#CBD5E1]'
                }`}
              >
                <span className="w-7 text-[#64748B] select-none">{l.ln}</span>
                <span>{l.text}</span>
              </div>
            ))}
            <div className="pt-3 border-t border-[#1E293B] flex items-center justify-between text-[11px] text-[#94A3B8]">
              <span>flutter test: 200/200 screens passed (0 RenderFlex overflows)</span>
              <span className="text-[#4ADE80] font-bold">✓ CI Green</span>
            </div>
          </div>
          <div className="col-span-5 rounded-bento bg-[#D8F8B8] dark:bg-[#132F25] p-6 text-[#14532D] dark:text-[#D8F8B8] flex flex-col justify-between space-y-4">
            <div className="flex items-center justify-between">
              <span className="px-3 py-1 rounded-full bg-[#0F172A] text-white text-[10px] font-bold">RUBRIC SCORE</span>
              <span className="text-3xl font-extrabold">96 / 100</span>
            </div>
            <div>
              <div className="font-bold text-lg">Live Preview • {screen.metric}</div>
              <div className="text-xs opacity-85 mt-1">{screen.subtitle}</div>
            </div>
            <div className="space-y-2">
              {[
                { label: 'State Isolation & ValueKey', pct: '100%' },
                { label: 'Light/Dark AppTokens Parity', pct: '98%' },
                { label: 'Automated Widget Coverage', pct: '94%' },
              ].map((r) => (
                <div key={r.label} className="p-2.5 rounded-xl bg-white/70 dark:bg-[#0B1120]/50 flex items-center justify-between text-xs font-bold">
                  <span>{r.label}</span>
                  <span>{r.pct}</span>
                </div>
              ))}
            </div>
          </div>
        </div>
        <div className="grid grid-cols-3 gap-5">
          <div className="rounded-bento bg-white dark:bg-[#131C31] border border-[#E5E7EB] dark:border-[#26334D] p-5 space-y-2">
            <div className="text-xs font-bold text-[#3B82F6]">MENTOR INLINE NOTE</div>
            <div className="text-sm font-bold">Sarah Jenkins • Staff Engineer</div>
            <div className="text-xs text-[#64748B]">Declarative pages eliminate route caching bugs on Flutter Web release builds.</div>
          </div>
          <div className="rounded-bento bg-[#DCEEFF] dark:bg-[#132542] p-5 space-y-2 text-[#1E3A8A] dark:text-[#DCEEFF]">
            <div className="text-xs font-bold">UNIT TEST RUNNER</div>
            <div className="text-lg font-extrabold">0.42s • 3 Suites Passed</div>
            <div className="text-xs opacity-80">390×844 Mobile + 1440×900 Desktop</div>
          </div>
          <div className="rounded-bento bg-[#F9E2F4] dark:bg-[#2E1630] p-5 space-y-2 text-[#831843] dark:text-[#F9E2F4]">
            <div className="text-xs font-bold">NEXT CHECKPOINT</div>
            <div className="text-lg font-extrabold">Deploy to GitHub Pages</div>
            <div className="text-xs opacity-80">Auto-Adaptive Single-URL Showcase</div>
          </div>
        </div>
      </div>
    );
  }

  if (screen.id === 'D030' || screen.id === 'D086') {
    return (
      <div className="space-y-6">
        <div className="rounded-bento bg-gradient-to-br from-[#D8F8B8] via-[#DCEEFF] to-[#F9E2F4] p-10 text-[#0F172A] flex items-center justify-between">
          <div className="space-y-2">
            <div className="inline-flex items-center gap-2 text-xs font-extrabold">
              <Award className="w-4 h-4 text-[#3B82F6]" /> VERIFIED GRADUATION CERTIFICATE • EP-US-2026-042
            </div>
            <div className="text-3xl font-extrabold">{COHORT_USER.name}</div>
            <div className="text-sm font-semibold">{screen.subtitle} • {COHORT_USER.city}</div>
          </div>
          <QrCode className="w-24 h-24" />
        </div>
        <div className="grid grid-cols-3 gap-5">
          {[
            { label: 'Flutter 3.x Architecture', score: '98%', bg: 'bg-white dark:bg-[#131C31]' },
            { label: 'React 18 & Tailwind UI', score: '96%', bg: 'bg-white dark:bg-[#131C31]' },
            { label: 'Figma Variables & Tokens', score: '100%', bg: 'bg-white dark:bg-[#131C31]' },
          ].map((s) => (
            <div key={s.label} className={`rounded-bento ${s.bg} border border-[#E5E7EB] dark:border-[#26334D] p-6`}>
              <div className="text-xs text-[#64748B] font-bold">VERIFIED SKILL</div>
              <div className="text-lg font-bold mt-1">{s.label}</div>
              <div className="text-2xl font-extrabold text-[#3B82F6] mt-2">{s.score}</div>
            </div>
          ))}
        </div>
      </div>
    );
  }

  return (
    <div className="space-y-6">
      <div className="grid grid-cols-12 gap-6">
        <div className="col-span-8 rounded-bento bg-white dark:bg-[#131C31] border border-[#E5E7EB] dark:border-[#26334D] p-7 space-y-5">
          <div className="flex items-center justify-between">
            <div>
              <span className="px-3 py-1 rounded-full bg-[#D8F8B8] text-[#14532D] text-xs font-bold">{screen.category}</span>
              <h2 className="text-xl font-bold mt-2">{screen.title}</h2>
            </div>
            <div className="text-2xl font-extrabold text-[#3B82F6]">{screen.metric}</div>
          </div>
          <div className="grid grid-cols-2 gap-4">
            {MENTORS.map((m) => (
              <div key={m.id} className="p-4 rounded-2xl bg-[#F5F6F8] dark:bg-[#1E293B] flex items-center gap-3">
                <div className="w-10 h-10 rounded-full bg-[#3B82F6] text-white flex items-center justify-center font-bold text-xs">{m.initials}</div>
                <div className="min-w-0">
                  <div className="font-bold text-sm truncate">{m.name}</div>
                  <div className="text-xs text-[#64748B] truncate">{m.company} • ${m.rate}/hr</div>
                </div>
              </div>
            ))}
          </div>
        </div>
        <div className="col-span-4 rounded-bento bg-[#DCEEFF] dark:bg-[#132542] p-7 flex flex-col justify-between space-y-5">
          <div>
            <div className="text-xs font-bold uppercase text-[#1E3A8A] dark:text-[#DCEEFF]">Interactive Goal Slider</div>
            <div className="text-3xl font-extrabold mt-2">{goalHours} hrs/wk</div>
            <input type="range" min={6} max={35} value={goalHours} onChange={(e) => setGoalHours(Number(e.target.value))} className="w-full mt-4" />
          </div>
          <button className="inline-flex items-center justify-center gap-2 w-full py-3 rounded-full bg-[#0F172A] text-white dark:bg-[#F8FAFC] dark:text-[#0B1120] text-xs font-bold">
            <Play className="w-3.5 h-3.5" /> {screen.cta}
          </button>
        </div>
      </div>

      <div className="grid grid-cols-3 gap-5">
        {ACTIVE_LESSONS.map((l) => (
          <div key={l.id} className="rounded-bento bg-white dark:bg-[#131C31] border border-[#E5E7EB] dark:border-[#26334D] p-5 space-y-3">
            <div className="flex items-center justify-between">
              <div className="font-bold text-sm">{l.title}</div>
              <span className="text-xs font-bold text-[#3B82F6]">{l.left}</span>
            </div>
            <div className="flex gap-1.5">
              {Array.from({ length: l.total }).map((_, idx) => (
                <div key={idx} className="h-2.5 flex-1 rounded-full" style={{ backgroundColor: idx < l.filled ? l.color : '#E5E7EB' }} />
              ))}
            </div>
            <div className="text-xs text-[#64748B]">Lead Mentor: {l.mentor} • PST Cohort</div>
          </div>
        ))}
      </div>
    </div>
  );
};
