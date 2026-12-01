# EduPulse — Cohort & Live Mentorship EdTech LMS UI Kit (Flutter 3.x + React 18 & Tailwind CSS + Figma)

<p align="left">
  <a href="https://ndroidhub.github.io/edupulse-lms-ui-kit/"><img src="https://img.shields.io/badge/Live_Interactive_Preview-Mobile_%2B_Desktop-4ADE80?style=for-the-badge&logo=flutter&logoColor=0F172A" alt="Live Interactive Preview" /></a>
  <a href="https://ndroidhub.gumroad.com/l/edupulse-lms-mobile-desktop-react-tailwind-ui-kit"><img src="https://img.shields.io/badge/Free_Starter_Kit-%240%2B_Download-3B82F6?style=for-the-badge&logo=gumroad&logoColor=FFFFFF" alt="Free Starter Kit" /></a>
  <a href="https://ndroidhub.gumroad.com/l/edupulse-lms-mobile-desktop-react-tailwind-ui-kit"><img src="https://img.shields.io/badge/Full_200--Screen_Pro_Bundle-%2449-EC4899?style=for-the-badge&logo=rocket&logoColor=FFFFFF" alt="Full 200-Screen Pro Bundle" /></a>
  <a href="https://ndroidhub.gumroad.com/affiliates"><img src="https://img.shields.io/badge/Partner_Affiliate_Program-Earn_30%25-0F172A?style=for-the-badge&logo=handshake&logoColor=FFFFFF" alt="Partner Affiliate Program" /></a>
</p>

**EduPulse LMS** is a production-grade, dual-platform EdTech & Cohort-Based Learning Management System (LMS) UI Kit engineered by **NdroidHub Studio**. Built with **1:1 design token parity** across **Flutter 3.x (Mobile + Desktop)**, **React 18 + TypeScript + Tailwind CSS**, and a **7-Page Drag-and-Drop Figma Community Design System**, EduPulse delivers **200 complete screens** (`100 Mobile 390×844` + `100 Widescreen Desktop 1440×900`) in both **Light Mode** and **Dark Mode**.

This public repository gives engineers, product designers, and EdTech founders immediate access to **50 free open-source sample screens** (`25 Mobile Flutter 3.x` + `25 Widescreen Desktop React 18 & Tailwind CSS`), the complete **7-Page Figma Community Design Suite**, and a **live auto-adaptive interactive web preview** hosted on GitHub Pages.

---

## Why EduPulse LMS?

Most EdTech UI kits only cover passive video-on-demand courses and squeeze mobile layouts into desktop viewports. Modern cohort-based academies, coding bootcamps, and live mentorship platforms require **live studio schedules, 1:1 mentor booking, GitHub PR code reviews, peer study pods, AI study copilots, and widescreen instructor/admin operations**.

EduPulse solves this with a signature **Soft Pastel Bento & Segmented Pill-Bar Design System**:
- **Light Mode Aesthetic:** Crisp `#F5F6F8` canvas and `#FFFFFF` Bento cards accented by soft pastel mesh gradients in **Mint Green** (`#D8F8B8` / `#4ADE80`), **Sky Blue** (`#DCEEFF` / `#3B82F6`), and **Lavender Pink** (`#F9E2F4` / `#EC4899`).
- **Dark Mode Aesthetic:** Rich deep slate `#0B1120` canvas and `#131C31` elevated cards with glowing pastel accents and smooth `ThemeExtension.lerp()` transitions.
- **Signature Bento Home Hub:** Top-wide green schedule card (`Jan 15 | Thursday`), 2-column middle row (`"Let's talk right now! / Start chat"` + `"21:30 Hours spent"` custom-painted circular ring gauge), and `"Active lessons"` with overlapping student avatar stacks, 3D pastel icon badges, and segmented vertical pill progress bars.
- **9AM–7PM Weekday Timeline:** Horizontal weekday pill selector (`13 Tue`, `14 Wed`, `15 Thu`, `16 Fri`, `17 Sun`) paired with hourly color-coded live session cards and video action pills.
- **100% US Market Localization:** Clean `$` USD tuition pricing, US cities (`San Francisco`, `New York`, `Austin`, `Seattle`), US timezones (`PST`, `EST`), and realistic US cohort data.
- **Zero RenderFlex Overflow:** Every Mobile screen (`390×844`) and Desktop screen (`1440×900`) is verified via automated Flutter widget tests in both Light and Dark themes.

---

## Repository Structure (Zero-Leak Open-Source Architecture)

```text
edupulse-lms-ui-kit/
├── mobile_flutter_sample/               # 25 Free Mobile Flutter 3.x screens (390×844)
│   ├── screens/                         # 001, 002, 005, 009, 011, 012, ... 092
│   ├── theme/                           # app_theme.dart & app_tokens.dart (Light/Dark)
│   ├── widgets/                         # edupulse_widgets.dart (Bento, Ring Gauge, Pill Bar)
│   └── data/                            # cohort_data.dart (US-localized mock data)
├── desktop_react_tailwind_sample/       # 25 Free Desktop React 18 + Tailwind screens (1440×900)
│   ├── src/components/                  # DesktopShell.tsx (240px sidebar) & ScreenRenderer.tsx
│   ├── src/data/                        # desktopScreens.ts (25 free) & cohortData.ts
│   ├── tailwind.config.js               # 1:1 Tailwind color & Bento radius tokens
│   └── package.json                     # React 18, Vite, TypeScript, Lucide React
├── figma_sample/                        # Complete 7-Page Figma Community Design Suite
│   ├── figma_community_7page_suite/     # 01_Page_Cover_1920x1080.svg .. 07_Page_Changelog.svg
│   ├── design_tokens.json               # Tokens Studio & Figma Variables JSON
│   └── Figma_Import_Guide.md            # Step-by-step Figma import instructions
├── docs/                                # Live GitHub Pages Auto-Adaptive Web Preview
│   ├── index.html                       # Flutter Web Release (--base-href "/edupulse-lms-ui-kit/")
│   └── .nojekyll                        # Clean static asset serving on GitHub Pages
├── LICENSE                              # MIT License for the 50 open-source sample screens
└── README.md                            # Architecture guide & 200-screen catalog
```

---

## Quick-Start Guide

### 1. Preview Live in Your Browser (No Setup Required)
Open the **Auto-Adaptive Single-URL Showcase** at **[https://ndroidhub.github.io/edupulse-lms-ui-kit/](https://ndroidhub.github.io/edupulse-lms-ui-kit/)**.
- Toggle between **`📱 Mobile` (`412×850`)** and **`🖥️ Desktop` (`1440×900`)** without squeezing desktop layouts into a phone frame.
- Switch between **Light Mode** and **Dark Mode**, inspect live **Figma Design Tokens**, and test all **200 interactive screens**.

### 2. Run the React 18 + TypeScript + Tailwind CSS Desktop Sample
```bash
git clone https://github.com/ndroidhub/edupulse-lms-ui-kit.git
cd edupulse-lms-ui-kit/desktop_react_tailwind_sample
npm install
npm run dev
```
Open `http://localhost:5173/preview/D001` (Bento Dashboard), `/preview/D002` (Weekly Timetable), or `/preview/D071` (Dark Mode Bento Dashboard) for native `1440×900px` widescreen rendering.

### 3. Integrate the Flutter 3.x Mobile Sample
Copy `mobile_flutter_sample/theme/`, `mobile_flutter_sample/widgets/`, `mobile_flutter_sample/data/`, and any screen from `mobile_flutter_sample/screens/` into your Flutter 3.x `lib/` directory:
```dart
import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/011_home_student_bento_hub.dart';

void main() => runApp(MaterialApp(
  theme: AppTheme.light(),
  darkTheme: AppTheme.dark(),
  home: const HomeStudentBentoHubScreen(),
));
```

### 4. Import into Figma (Variables + 7-Page Suite)
1. Install the **Tokens Studio for Figma** plugin and load `figma_sample/design_tokens.json` to import Light and Dark color variables, typography, spacing, and shadows.
2. Drag `figma_sample/figma_community_7page_suite/01_Page_Cover_1920x1080.svg` through `07_Page_Changelog_v1.0.0.svg` directly onto your Figma canvas for editable vector frames, isolated components, and all **113 authentic vector icons**.

---

## 1:1 Dual-Platform Design Token Parity

Every visual token is synchronized across Flutter, React/Tailwind, and Figma:

| Token | Light Mode | Dark Mode | Usage |
| :--- | :--- | :--- | :--- |
| `canvas` | `#F5F6F8` | `#0B1120` | App & dashboard background |
| `surface` | `#FFFFFF` | `#131C31` | Bento cards, sidebars, modals |
| `mintSurface` / `mintAccent` | `#D8F8B8` / `#4ADE80` | `#132F25` / `#4ADE80` | Schedule cards, progress bars |
| `skySurface` / `skyAccent` | `#DCEEFF` / `#3B82F6` | `#132542` / `#3B82F6` | Ring gauges, analytics, primary actions |
| `pinkSurface` / `pinkAccent` | `#F9E2F4` / `#EC4899` | `#2E1630` / `#EC4899` | Mentor chat cards, highlights |
| `ink` / `inkMuted` | `#0F172A` / `#475569` | `#F8FAFC` / `#94A3B8` | High-contrast typography |

---

## Complete 200-Screen Catalog (Mobile 001–100 + Desktop D001–D100)

The **50 Free Open-Source Screens** are marked **`[FREE]`** below; all **200 screens** (`100 Mobile + 100 Desktop`) are included in the [Complete Pro Bundle](https://ndroidhub.gumroad.com/l/edupulse-lms-mobile-desktop-react-tailwind-ui-kit).

### Mobile Batch 1 (001–050)
| ID | Screen Name | Tier | ID | Screen Name | Tier |
| :--- | :--- | :---: | :--- | :--- | :---: |
| `001` | Splash Brand Intro | **FREE** | `026` | Cohort Enrollment Checkout | **FREE** |
| `002` | Onboarding Cohort Learning | **FREE** | `027` | Payment Method Cards | Pro |
| `003` | Onboarding Mentor Access | Pro | `028` | Enrollment Confirmed Pass | **FREE** |
| `004` | Onboarding Skill Tracks | Pro | `029` | Mentor Directory List | **FREE** |
| `005` | Login Student Account | **FREE** | `030` | Mentor Profile Bio | Pro |
| `006` | Signup Create Profile | Pro | `031` | Book Mentorship Slot | **FREE** |
| `007` | Forgot Password Reset | Pro | `032` | Mentor Direct Chat | **FREE** |
| `008` | OTP Verification Code | Pro | `033` | Mentor Voice & Video Call | Pro |
| `009` | Skill Goal Wizard | **FREE** | `034` | Project Assignments Hub | Pro |
| `010` | Cohort Interest Picker | Pro | `035` | Assignment Brief Rubric | Pro |
| `011` | Home Student Bento Hub | **FREE** | `036` | Submit Project GitHub | Pro |
| `012` | Daily Schedule Timeline | **FREE** | `037` | Mentor Code Review Feedback | **FREE** |
| `013` | Monthly Cohort Calendar | Pro | `038` | Interactive Coding Quiz | Pro |
| `014` | Live Session Lobby | **FREE** | `039` | Quiz Score Analytics | Pro |
| `015` | Live Classroom HD Stream | **FREE** | `040` | Study Hours Analytics | **FREE** |
| `016` | Live Class Q&A Thread | Pro | `041` | Cohort Peer Community | Pro |
| `017` | Live Poll Quiz Overlay | **FREE** | `042` | Peer Study Pod Room | Pro |
| `018` | Active Lessons Overview | **FREE** | `043` | Student Leaderboard XP | Pro |
| `019` | Course Detail Syllabus | **FREE** | `044` | Verified Certificate Preview | **FREE** |
| `020` | Video Lesson Player | **FREE** | `045` | Notifications Center | Pro |
| `021` | Lesson Code Notes Drawer | Pro | `046` | Student Profile Portfolio | Pro |
| `022` | Offline Downloads Manager | Pro | `047` | Account Settings Preferences | Pro |
| `023` | Explore Cohort Catalog | **FREE** | `048` | Calendar Sync Integrations | Pro |
| `024` | Search Courses & Mentors | Pro | `049` | Billing Tuition Receipts | Pro |
| `025` | Track Roadmap Tree | Pro | `050` | Help Support Concierge | Pro |

### Mobile Batch 2 (051–100)
| ID | Screen Name | Tier | ID | Screen Name | Tier |
| :--- | :--- | :---: | :--- | :--- | :---: |
| `051` | AI Study Tutor Chat | **FREE** | `076` | Instructor Announcement Post | Pro |
| `052` | AI Lecture Summary Cards | Pro | `077` | Instructor Earnings Payout | Pro |
| `053` | AI Flashcard Drill | Pro | `078` | Group Chat Channels | Pro |
| `054` | AI Mock Interview Setup | Pro | `079` | Thread Reply Reactions | Pro |
| `055` | AI Mock Interview Live | Pro | `080` | Shared Whiteboard View | Pro |
| `056` | AI Resume Portfolio Audit | Pro | `081` | Progress Weekly Digest | Pro |
| `057` | Bookmarked Snippets Vault | Pro | `082` | Goal Recalibration Modal | Pro |
| `058` | Pomodoro Focus Timer | **FREE** | `083` | Course Review Rating | Pro |
| `059` | Daily Learning Streak | Pro | `084` | Wishlist Saved Cohorts | Pro |
| `060` | Cohort Resource Library | Pro | `085` | Gift a Cohort Voucher | Pro |
| `061` | Workshop Event Ticket | Pro | `086` | Accessibility Display Tuning | Pro |
| `062` | Hackathon Team Finder | Pro | `087` | Privacy Data Export | Pro |
| `063` | Career Job Board | Pro | `088` | Two Factor Auth Security | Pro |
| `064` | Job Detail Referral | Pro | `089` | Empty State No Classes | Pro |
| `065` | Application Tracker Board | Pro | `090` | Offline Mode Banner State | Pro |
| `066` | Skill Endorsement Badges | Pro | `091` | Dark Home Bento Hub | **FREE** |
| `067` | Referral Rewards Invite | Pro | `092` | Dark Daily Schedule Timeline | **FREE** |
| `068` | Scholarship Aid Application | Pro | `093` | Dark Active Lessons Tracker | Pro |
| `069` | Split Installment Schedule | Pro | `094` | Dark Live Classroom Stream | Pro |
| `070` | Mentor Mode Switcher | Pro | `095` | Dark Video Lesson Player | Pro |
| `071` | Instructor Mobile Dashboard | Pro | `096` | Dark Mentor Direct Chat | Pro |
| `072` | Instructor Attendance Roster | Pro | `097` | Dark Study Hours Analytics | Pro |
| `073` | Instructor Submission Queue | Pro | `098` | Dark Project Code Review | Pro |
| `074` | Instructor Quick Grade | Pro | `099` | Dark Cohort Catalog | Pro |
| `075` | Instructor Office Hours | Pro | `100` | Dark Student Profile | Pro |

### Desktop Batch 1 & 2 (D001–D100 — `1440×900` Flutter Desktop + React 18 & Tailwind)
- **Free Desktop Screens (25):** `D001`, `D002`, `D004`, `D007`, `D008`, `D009`, `D011`, `D012`, `D014`, `D015`, `D017`, `D019`, `D022`, `D025`, `D028`, `D030`, `D031`, `D033`, `D037`, `D043`, `D046`, `D051`, `D063`, `D071`, `D072`.
- **Pro Desktop Screens (75):** Includes `D003`–`D050` (Student & Career Workflows) and `D052`–`D100` (Instructor Studio, Academy Admin Ops, Enterprise B2B Teams, White-Label Branding, Audit Logs, and 30 dedicated Dark Mode `1440×900` screens).

---

## Support & Custom Studio Engagements

- **Brand / Author:** NdroidHub (NdroidHub Studio)
- **Support Email:** `ndroidhub@tuta.io`
- **Live Preview:** [https://ndroidhub.github.io/edupulse-lms-ui-kit/](https://ndroidhub.github.io/edupulse-lms-ui-kit/)
- **Full Bundle:** [https://ndroidhub.gumroad.com/l/edupulse-lms-mobile-desktop-react-tailwind-ui-kit](https://ndroidhub.gumroad.com/l/edupulse-lms-mobile-desktop-react-tailwind-ui-kit)

<p align="left">
  <a href="https://ndroidhub.github.io/edupulse-lms-ui-kit/"><img src="https://img.shields.io/badge/Live_Interactive_Preview-Mobile_%2B_Desktop-4ADE80?style=for-the-badge&logo=flutter&logoColor=0F172A" alt="Live Interactive Preview" /></a>
  <a href="https://ndroidhub.gumroad.com/l/edupulse-lms-mobile-desktop-react-tailwind-ui-kit"><img src="https://img.shields.io/badge/Free_Starter_Kit-%240%2B_Download-3B82F6?style=for-the-badge&logo=gumroad&logoColor=FFFFFF" alt="Free Starter Kit" /></a>
  <a href="https://ndroidhub.gumroad.com/l/edupulse-lms-mobile-desktop-react-tailwind-ui-kit"><img src="https://img.shields.io/badge/Full_200--Screen_Pro_Bundle-%2449-EC4899?style=for-the-badge&logo=rocket&logoColor=FFFFFF" alt="Full 200-Screen Pro Bundle" /></a>
  <a href="https://ndroidhub.gumroad.com/affiliates"><img src="https://img.shields.io/badge/Partner_Affiliate_Program-Earn_30%25-0F172A?style=for-the-badge&logo=handshake&logoColor=FFFFFF" alt="Partner Affiliate Program" /></a>
</p>
