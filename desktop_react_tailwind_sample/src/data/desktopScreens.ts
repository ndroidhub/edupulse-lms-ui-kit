export type DesktopArchetype =
  | 'bento'
  | 'timetable'
  | 'live'
  | 'table'
  | 'kanban'
  | 'analytics'
  | 'split'
  | 'checkout';

export interface DesktopScreenMeta {
  id: string;
  title: string;
  subtitle: string;
  category: string;
  archetype: DesktopArchetype;
  navIndex: number;
  metric: string;
  cta: string;
  isDarkShowcase?: boolean;
}

export const DESKTOP_SCREENS: DesktopScreenMeta[] = [
  { id: 'D001', title: 'Desktop Student Bento Dashboard', subtitle: "Winter Cohort '26 • San Francisco, CA (PST)", category: 'Home & Live', archetype: 'bento', navIndex: 0, metric: '21:30', cta: 'Start chat' },
  { id: 'D002', title: 'Desktop Weekly Timetable Grid', subtitle: 'January 2026 • PST & EST Studios', category: 'Home & Live', archetype: 'timetable', navIndex: 1, metric: '4 Live', cta: 'Join Video' },
  { id: 'D004', title: 'Desktop Live Classroom Stage', subtitle: 'Sarah Jenkins • 1080p60 HD Studio A', category: 'Home & Live', archetype: 'live', navIndex: 2, metric: '01:14:22', cta: 'Raise Hand' },
  { id: 'D007', title: 'Desktop Course Syllabus Hub', subtitle: 'Intro to Front-End Development • 28 Lessons', category: 'Courses', archetype: 'split', navIndex: 3, metric: '82%', cta: 'Resume Lesson' },
  { id: 'D008', title: 'Desktop Theater Video Player', subtitle: 'Module 2.4 • Bento Layout Systems (1.25x)', category: 'Courses', archetype: 'live', navIndex: 3, metric: '16:20', cta: 'Bookmark Note' },
  { id: 'D009', title: 'Desktop Split Code Sandbox', subtitle: 'app_tokens.dart • Live Preview', category: 'Courses', archetype: 'split', navIndex: 5, metric: '0 Errors', cta: 'Run Preview' },
  { id: 'D011', title: 'Desktop Active Lessons Kanban', subtitle: 'Track Your Cohort Modules', category: 'Courses', archetype: 'kanban', navIndex: 3, metric: '3 Tracks', cta: 'New Goal' },
  { id: 'D012', title: 'Desktop Cohort Catalog Explorer', subtitle: 'Spring & Winter 2026 Enrollment', category: 'Explore', archetype: 'table', navIndex: 3, metric: '$449–$899', cta: 'Enroll Now' },
  { id: 'D014', title: 'Desktop Enrollment Checkout Split', subtitle: 'Stripe USD Billing • 0% APR Split Available', category: 'Checkout', archetype: 'checkout', navIndex: 9, metric: '$699.00', cta: 'Confirm & Pay' },
  { id: 'D015', title: 'Desktop Mentor Directory Grid', subtitle: 'Stripe, Linear, Vercel & Atlassian Leads', category: 'Mentors', archetype: 'table', navIndex: 4, metric: '4 Online', cta: 'Book 1:1' },
  { id: 'D017', title: 'Desktop Mentor Omnibox Chat', subtitle: 'Direct Threads with Sarah & Marcus', category: 'Mentors', archetype: 'split', navIndex: 4, metric: 'Online', cta: 'Send Message' },
  { id: 'D019', title: 'Desktop Capstone Projects Hub', subtitle: '3 Cohort Milestones • GitHub Integrated', category: 'Projects', archetype: 'kanban', navIndex: 5, metric: '96/100', cta: 'Submit PR' },
  { id: 'D022', title: 'Desktop Code Review Diff Viewer', subtitle: 'Reviewed by Sarah Jenkins • Approved', category: 'Projects', archetype: 'split', navIndex: 5, metric: '96/100', cta: 'Resolve All' },
  { id: 'D025', title: 'Desktop Study Hours Telemetry', subtitle: '21:30 hrs logged • Weekly Goal 24h', category: 'Analytics', archetype: 'analytics', navIndex: 6, metric: '21:30', cta: 'Adjust Goal' },
  { id: 'D028', title: 'Desktop Collaborative Whiteboard', subtitle: 'Marcus Vance + 4 Fellows Live', category: 'Community', archetype: 'split', navIndex: 5, metric: '5 Cursors', cta: 'Export SVG' },
  { id: 'D030', title: 'Desktop Certificate Studio', subtitle: 'Credential ID: EP-US-2026-042', category: 'Community', archetype: 'split', navIndex: 6, metric: 'Verified', cta: 'Download PDF' },
  { id: 'D031', title: 'Desktop AI Copilot Sidebar', subtitle: 'PulseAI • Contextual Lesson Assistant', category: 'AI Tutor', archetype: 'split', navIndex: 7, metric: 'PulseAI', cta: 'Ask Copilot' },
  { id: 'D033', title: 'Desktop AI Mock Interview Suite', subtitle: 'Stripe SF Front-End Loop', category: 'AI Tutor', archetype: 'live', navIndex: 7, metric: 'Q3 / 5', cta: 'Submit Answer' },
  { id: 'D037', title: 'Desktop Career Hiring Portal', subtitle: 'Stripe, Linear & Vercel US Roles', category: 'Careers', archetype: 'table', navIndex: 8, metric: '$195k+', cta: 'Request Referral' },
  { id: 'D043', title: 'Desktop Billing & Invoices Table', subtitle: 'USD Tuition Receipts • Stripe', category: 'Checkout', archetype: 'table', navIndex: 9, metric: '$819.00', cta: 'Download CSV' },
  { id: 'D046', title: 'Desktop Login Split Showcase', subtitle: 'Sign in to EduPulse Cohort Hub', category: 'Auth', archetype: 'split', navIndex: 0, metric: "Winter '26", cta: 'Sign In' },
  { id: 'D051', title: 'Desktop Instructor Command Hub', subtitle: 'Sarah Jenkins • 12 PRs • $4,820 USD', category: 'Instructor', archetype: 'analytics', navIndex: 0, metric: '$4,820', cta: 'Open Studio' },
  { id: 'D063', title: 'Desktop Academy Admin Overview', subtitle: 'NdroidHub Studio • 4 Active US Cohorts', category: 'Admin', archetype: 'analytics', navIndex: 0, metric: '$48,900', cta: 'New Cohort' },
  { id: 'D071', title: 'Desktop Dark Student Bento Dashboard', subtitle: 'Dark Mode • Alex Morgan (PST)', category: 'Dark Showcase', archetype: 'bento', navIndex: 0, metric: '21:30', cta: 'Start chat', isDarkShowcase: true },
  { id: 'D072', title: 'Desktop Dark Weekly Timetable', subtitle: 'Dark Mode • Jan 15 Thursday PST', category: 'Dark Showcase', archetype: 'timetable', navIndex: 1, metric: '4 Live', cta: 'Join Video', isDarkShowcase: true },
];
