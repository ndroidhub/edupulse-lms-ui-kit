import 'package:flutter/material.dart';
import '../../data/cohort_data.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/edupulse_widgets.dart';
import '012_daily_schedule_timeline.dart';
import '018_active_lessons_overview.dart';
import '023_explore_cohort_catalog.dart';
import '029_mentor_directory_list.dart';
import '032_mentor_direct_chat.dart';
import '040_study_hours_analytics.dart';
import '046_student_profile_portfolio.dart';

/// 011 — Home Student Bento Hub (Signature EduPulse Screen)
class HomeStudentBentoHubScreen extends StatefulWidget {
  const HomeStudentBentoHubScreen({super.key});

  @override
  State<HomeStudentBentoHubScreen> createState() =>
      _HomeStudentBentoHubScreenState();
}

class _HomeStudentBentoHubScreenState extends State<HomeStudentBentoHubScreen> {
  int _navIndex = 0;

  @override
  Widget build(BuildContext context) {
    final t = AppTokens.of(context);
    final user = CohortData.currentUser;
    return EduScreenShell(
      showBack: false,
      bottomNavIndex: _navIndex,
      onNavTap: (i) {
        setState(() => _navIndex = i);
        final Widget? dest = switch (i) {
          1 => const DailyScheduleTimelineScreen(),
          2 => const ExploreCohortCatalogScreen(),
          3 => const MentorDirectoryListScreen(),
          4 => const StudentProfilePortfolioScreen(),
          _ => null,
        };
        if (dest != null) {
          Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => dest));
        }
      },
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top greeting row
          Row(
            children: [
              CircleAvatar(
                radius: 21,
                backgroundColor: t.pillActiveBg,
                child: Text(
                  user.initials,
                  style: TextStyle(
                    color: t.pillActiveFg,
                    fontWeight: FontWeight.w800,
                    fontSize: 13,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Hi, ${user.name}',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    Text(
                      '${user.cohort} • ${user.city}',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
              EduBentoCard(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                borderRadius: AppTokens.rPill,
                onTap: () {},
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.local_fire_department_rounded,
                        size: 16, color: t.amberAccent),
                    const SizedBox(width: 4),
                    Text('${user.streakDays}d',
                        style: Theme.of(context).textTheme.labelLarge),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Signature Top-Wide Green Schedule Card
          EduBentoCard(
            color: t.mintSurface,
            borderColor: t.mintAccent.withValues(alpha: 0.45),
            padding: const EdgeInsets.all(18),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const DailyScheduleTimelineScreen(),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: t.pillActiveBg,
                            borderRadius: BorderRadius.circular(AppTokens.rPill),
                          ),
                          child: Text(
                            'Jan 15 • Thursday',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: t.pillActiveFg,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Icon(Icons.calendar_month_rounded,
                        size: 20, color: t.mintInk),
                  ],
                ),
                const SizedBox(height: 14),
                _ScheduleLine(
                  title: 'Intro to Front-End Development',
                  time: '09:15–11:45 AM',
                  isLive: true,
                  inkColor: t.mintInk,
                  accent: t.mintAccent,
                ),
                const SizedBox(height: 10),
                _ScheduleLine(
                  title: 'Digital Product Creation',
                  time: '12:45–03:00 PM',
                  isLive: false,
                  inkColor: t.mintInk,
                  accent: t.skyAccent,
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // 2-Column Middle Bento Row
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
              // Pink-lavender Mentor Chat Card
              Expanded(
                child: EduBentoCard(
                  color: t.pinkSurface,
                  borderColor: t.pinkAccent.withValues(alpha: 0.35),
                  padding: const EdgeInsets.all(15),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const MentorDirectChatScreen(),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Edu3DBadge(
                        icon: Icons.chat_bubble_rounded,
                        accent: t.pinkAccent,
                        surface: t.surface,
                        size: 38,
                        iconSize: 18,
                      ),
                      const SizedBox(height: 14),
                      Text(
                        "Let's talk\nright now!",
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              color: t.pinkInk,
                              height: 1.2,
                            ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: t.pillActiveBg,
                          borderRadius: BorderRadius.circular(AppTokens.rPill),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Flexible(
                              child: Text(
                                'Start chat',
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color: t.pillActiveFg,
                                ),
                              ),
                            ),
                            const SizedBox(width: 4),
                            Icon(Icons.arrow_forward_rounded,
                                size: 12, color: t.pillActiveFg),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 12),
              // Sky-blue Circular Ring Gauge Card
              Expanded(
                child: EduBentoCard(
                  color: t.skySurface,
                  borderColor: t.skyAccent.withValues(alpha: 0.35),
                  padding: const EdgeInsets.all(15),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const StudyHoursAnalyticsScreen(),
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      EduCircularRingGauge(
                        progress: user.completionRate,
                        centerTitle: user.hoursSpent,
                        centerSubtitle: 'Hours spent',
                        ringColor: t.skyAccent,
                        size: 94,
                        strokeWidth: 9,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Weekly Goal: 24h',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: t.skyInk,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          ),
          const SizedBox(height: 18),

          // Active Lessons Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Active lessons',
                  style: Theme.of(context).textTheme.titleLarge),
              GestureDetector(
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const ActiveLessonsOverviewScreen(),
                  ),
                ),
                child: Text('See all',
                    style: Theme.of(context)
                        .textTheme
                        .labelLarge
                        ?.copyWith(color: t.skyAccent)),
              ),
            ],
          ),
          const SizedBox(height: 10),

          ...CohortData.activeLessons.map((lesson) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: EduBentoCard(
                padding: const EdgeInsets.all(14),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const ActiveLessonsOverviewScreen(),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Edu3DBadge(
                          icon: lesson.icon,
                          accent: lesson.badgeColor,
                          surface: t.isDark ? t.surfaceElevated : lesson.badgeBg,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                lesson.title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                              const SizedBox(height: 2),
                              Text(
                                lesson.subtitle,
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 9, vertical: 4),
                          decoration: BoxDecoration(
                            color: t.isDark ? t.surfaceElevated : lesson.badgeBg,
                            borderRadius: BorderRadius.circular(AppTokens.rPill),
                          ),
                          child: Text(
                            lesson.lessonsLeft,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: t.isDark ? t.ink : lesson.badgeColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    EduSegmentedPillBar(
                      totalSegments: lesson.totalSegments,
                      filledSegments: lesson.filledSegments,
                      activeColor: lesson.badgeColor,
                      height: 14,
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        EduAvatarStack(
                          initialsList: lesson.avatars,
                          extraCount: lesson.extraCount,
                          avatarSize: 24,
                        ),
                        Flexible(
                          child: Text(
                            'Mentor: ${lesson.mentor}',
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.labelSmall,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _ScheduleLine extends StatelessWidget {
  const _ScheduleLine({
    required this.title,
    required this.time,
    required this.isLive,
    required this.inkColor,
    required this.accent,
  });

  final String title;
  final String time;
  final bool isLive;
  final Color inkColor;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isLive ? accent : inkColor.withValues(alpha: 0.4),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: inkColor,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          time,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: inkColor.withValues(alpha: 0.8),
          ),
        ),
      ],
    );
  }
}
