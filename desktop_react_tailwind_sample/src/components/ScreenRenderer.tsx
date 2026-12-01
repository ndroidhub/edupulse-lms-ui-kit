import React, { useState } from 'react';
import {
  ACTIVE_LESSONS,
  COHORT_USER,
  INVOICES,
  MENTORS,
  THURSDAY_SLOTS,
} from '../data/cohortData';
import { DesktopScreenMeta } from '../data/desktopScreens';
import { ArrowUpDown, MessageCircle, Play, Video } from 'lucide-react';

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
          {/* Wide Green Schedule Card */}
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

          {/* Pink Mentor Chat Card */}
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

          {/* Sky Blue Ring Gauge Card */}
          <div className="col-span-3 rounded-bento bg-[#DCEEFF] dark:bg-[#132542] border border-[#3B82F6]/35 p-6 flex flex-col items-center justify-center">
            <div className="relative w-28 h-28 flex items-center justify-center">
              <svg className="w-28 h-28 -rotate-90" viewBox="0 0 100 100">
                <circle
                  cx="50"
                  cy="50"
                  r="40"
                  stroke="#3B82F6"
                  strokeOpacity="0.2"
                  strokeWidth="10"
                  fill="none"
                />
                <circle
                  cx="50"
                  cy="50"
                  r="40"
                  stroke="#3B82F6"
                  strokeWidth="10"
                  strokeDasharray="251"
                  strokeDashoffset="55"
                  strokeLinecap="round"
                  fill="none"
                />
              </svg>
              <div className="absolute text-center">
                <div className="text-xl font-extrabold">{COHORT_USER.hoursSpent}</div>
                <div className="text-[11px] text-[#475569] dark:text-[#94A3B8]">
                  Hours spent
                </div>
              </div>
            </div>
          </div>
        </div>

        <div>
          <h2 className="text-lg font-bold mb-3">Active lessons</h2>
          <div className="grid grid-cols-3 gap-5">
            {ACTIVE_LESSONS.map((lesson) => (
              <div
                key={lesson.id}
                className="rounded-bento bg-white dark:bg-[#131C31] border border-[#E5E7EB] dark:border-[#26334D] p-5 space-y-4"
              >
                <div className="flex items-start justify-between gap-3">
                  <div>
                    <div className="font-bold text-sm">{lesson.title}</div>
                    <div className="text-xs text-[#64748B]">{lesson.subtitle}</div>
                  </div>
                  <span
                    className="px-2.5 py-1 rounded-full text-[11px] font-bold"
                    style={{ backgroundColor: lesson.bg, color: '#0F172A' }}
                  >
                    {lesson.left}
                  </span>
                </div>
                <div className="flex gap-1">
                  {Array.from({ length: lesson.total }).map((_, idx) => (
                    <div
                      key={idx}
                      className="h-3 flex-1 rounded-full"
                      style={{
                        backgroundColor:
                          idx < lesson.filled ? lesson.color : '#E5E7EB',
                      }}
                    />
                  ))}
                </div>
                <div className="text-xs text-[#64748B]">
                  Mentor: {lesson.mentor}
                </div>
              </div>
            ))}
          </div>
        </div>
      </div>
    );
  }

  if (screen.archetype === 'timetable') {
    const days = ['13 Tue', '14 Wed', '15 Thu', '16 Fri', '17 Sun'];
    return (
      <div className="space-y-6">
        <div className="flex gap-2">
          {days.map((d, i) => (
            <button
              key={d}
              onClick={() => setSelectedDay(i)}
              className={`px-5 py-2.5 rounded-full text-xs font-bold border transition ${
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
                <div className="text-xs text-[#64748B] mt-1">
                  {slot.mentor} • {slot.room}
                </div>
              </div>
            </div>
          ))}
        </div>
      </div>
    );
  }

  if (screen.archetype === 'table') {
    const rows = [...INVOICES].sort((a, b) =>
      sortAsc ? a.amount - b.amount : b.amount - a.amount,
    );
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
              <tr
                key={r.id}
                className="border-t border-[#E5E7EB] dark:border-[#26334D]"
              >
                <td className="px-6 py-4 font-semibold">{r.id}</td>
                <td className="px-6 py-4">{r.item}</td>
                <td className="px-6 py-4 text-[#64748B]">{r.date}</td>
                <td className="px-6 py-4 font-bold">${r.amount}.00</td>
                <td className="px-6 py-4">
                  <span className="px-2.5 py-1 rounded-full text-xs font-bold bg-[#D8F8B8] text-[#14532D]">
                    {r.status}
                  </span>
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
            <input
              type="checkbox"
              checked={installments}
              onChange={(e) => setInstallments(e.target.checked)}
              className="w-5 h-5"
            />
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

  // Interactive Split / Analytics / Live / Kanban views
  return (
    <div className="grid grid-cols-12 gap-6">
      <div className="col-span-8 rounded-bento bg-white dark:bg-[#131C31] border border-[#E5E7EB] dark:border-[#26334D] p-7 space-y-5">
        <div className="flex items-center justify-between">
          <div>
            <span className="px-3 py-1 rounded-full bg-[#D8F8B8] text-[#14532D] text-xs font-bold">
              {screen.category}
            </span>
            <h2 className="text-xl font-bold mt-2">{screen.title}</h2>
          </div>
          <div className="text-2xl font-extrabold text-[#3B82F6]">
            {screen.metric}
          </div>
        </div>
        <div className="grid grid-cols-2 gap-4">
          {MENTORS.map((m) => (
            <div
              key={m.id}
              className="p-4 rounded-2xl bg-[#F5F6F8] dark:bg-[#1E293B] flex items-center gap-3"
            >
              <div className="w-10 h-10 rounded-full bg-[#3B82F6] text-white flex items-center justify-center font-bold text-xs">
                {m.initials}
              </div>
              <div className="min-w-0">
                <div className="font-bold text-sm truncate">{m.name}</div>
                <div className="text-xs text-[#64748B] truncate">
                  {m.company} • ${m.rate}/hr
                </div>
              </div>
            </div>
          ))}
        </div>
      </div>
      <div className="col-span-4 rounded-bento bg-[#DCEEFF] dark:bg-[#132542] p-7 flex flex-col justify-between space-y-5">
        <div>
          <div className="text-xs font-bold uppercase text-[#1E3A8A] dark:text-[#DCEEFF]">
            Interactive Goal Slider
          </div>
          <div className="text-3xl font-extrabold mt-2">{goalHours} hrs/wk</div>
          <input
            type="range"
            min={6}
            max={35}
            value={goalHours}
            onChange={(e) => setGoalHours(Number(e.target.value))}
            className="w-full mt-4"
          />
        </div>
        <button className="inline-flex items-center justify-center gap-2 w-full py-3 rounded-full bg-[#0F172A] text-white dark:bg-[#F8FAFC] dark:text-[#0B1120] text-xs font-bold">
          <Play className="w-3.5 h-3.5" /> {screen.cta}
        </button>
      </div>
    </div>
  );
};
