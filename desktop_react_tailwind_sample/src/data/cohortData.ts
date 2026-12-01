export const COHORT_USER = {
  name: 'Alex Morgan',
  initials: 'AM',
  role: 'Product Design & Front-End Fellow',
  city: 'San Francisco, CA',
  timezone: 'PST',
  cohort: "Winter Cohort '26",
  xp: 4820,
  streakDays: 14,
  hoursSpent: '21:30',
  goalHours: 24,
};

export const MENTORS = [
  { id: 'm1', name: 'Sarah Jenkins', initials: 'SJ', role: 'Staff Front-End Architect', company: 'Stripe • San Francisco', tz: 'PST', rating: 4.95, rate: 120, online: true },
  { id: 'm2', name: 'Marcus Vance', initials: 'MV', role: 'Principal Product Designer', company: 'Linear • New York', tz: 'EST', rating: 4.92, rate: 135, online: true },
  { id: 'm3', name: 'Elena Rostova', initials: 'ER', role: 'Senior AI & Full-Stack Lead', company: 'Vercel • Seattle', tz: 'PST', rating: 4.89, rate: 140, online: false },
  { id: 'm4', name: 'David Miller', initials: 'DM', role: 'Engineering Manager', company: 'Atlassian • Austin', tz: 'EST', rating: 4.90, rate: 115, online: true },
];

export const ACTIVE_LESSONS = [
  { id: 'l1', title: 'Intro to Front-End Development', subtitle: '28 lessons • 17 hours', left: '5 lessons left', filled: 8, total: 10, mentor: 'Sarah Jenkins', color: '#4ADE80', bg: '#D8F8B8' },
  { id: 'l2', title: 'Digital Product Creation', subtitle: '24 lessons • 14 hours', left: '7 lessons left', filled: 7, total: 10, mentor: 'Marcus Vance', color: '#3B82F6', bg: '#DCEEFF' },
  { id: 'l3', title: 'Applied AI Interface Systems', subtitle: '18 lessons • 11 hours', left: '9 lessons left', filled: 5, total: 10, mentor: 'Elena Rostova', color: '#EC4899', bg: '#F9E2F4' },
];

export const THURSDAY_SLOTS = [
  { hour: '9 AM', range: '09:15–11:45 AM PST', title: 'Intro to Front-End Development', mentor: 'Sarah Jenkins', room: 'Live Studio A', tone: 'mint', video: true },
  { hour: '12 PM', range: '12:45–03:00 PM PST', title: 'Digital Product Creation', mentor: 'Marcus Vance', room: 'Live Studio B', tone: 'sky', video: true },
  { hour: '4 PM', range: '04:00–05:15 PM PST', title: '1:1 Portfolio & Code Review', mentor: 'David Miller', room: 'Mentor Pod #4', tone: 'pink', video: true },
  { hour: '6 PM', range: '06:00–07:00 PM PST', title: 'Peer Study Pod: State & Tokens', mentor: 'Elena Rostova', room: 'Austin / SF Pod', tone: 'amber', video: false },
];

export const INVOICES = [
  { id: '#EP-2026-8841', item: "Winter Cohort '26 Tuition", amount: 699, date: 'Jan 05, 2026', status: 'Paid' },
  { id: '#EP-2026-8912', item: '1:1 Mentor Pack (Sarah Jenkins)', amount: 120, date: 'Jan 11, 2026', status: 'Paid' },
  { id: '#EP-2026-9004', item: 'AI Engineering Workshop Pass', amount: 89, date: 'Jan 14, 2026', status: 'Pending' },
];
