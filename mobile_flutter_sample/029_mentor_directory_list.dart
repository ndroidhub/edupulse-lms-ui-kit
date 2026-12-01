import 'package:flutter/material.dart';
import '../../data/cohort_data.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/edupulse_widgets.dart';
import '011_home_student_bento_hub.dart';
import '012_daily_schedule_timeline.dart';
import '023_explore_cohort_catalog.dart';
import '030_mentor_profile_bio.dart';
import '046_student_profile_portfolio.dart';

/// 029 — Mentor Directory List
class MentorDirectoryListScreen extends StatefulWidget {
  const MentorDirectoryListScreen({super.key});

  @override
  State<MentorDirectoryListScreen> createState() =>
      _MentorDirectoryListScreenState();
}

class _MentorDirectoryListScreenState extends State<MentorDirectoryListScreen> {
  String _tz = 'All';
  int _navIndex = 3;

  @override
  Widget build(BuildContext context) {
    final t = AppTokens.of(context);
    final mentors = CohortData.mentors
        .where((m) => _tz == 'All' || m.timezone == _tz)
        .toList();

    return EduScreenShell(
      title: 'Cohort Mentors',
      subtitle: 'Book 1:1 Office Hours',
      bottomNavIndex: _navIndex,
      onNavTap: (i) {
        setState(() => _navIndex = i);
        final Widget? dest = switch (i) {
          0 => const HomeStudentBentoHubScreen(),
          1 => const DailyScheduleTimelineScreen(),
          2 => const ExploreCohortCatalogScreen(),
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
          Row(
            children: ['All', 'PST', 'EST'].map((z) {
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: EduPillChip(
                  label: z,
                  selected: _tz == z,
                  onTap: () => setState(() => _tz = z),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 14),
          ...mentors.map((m) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: EduBentoCard(
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const MentorProfileBioScreen(),
                  ),
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 24,
                      backgroundColor: m.accentColor,
                      child: Text(m.initials,
                          style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w800)),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(m.name,
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium),
                              ),
                              if (m.isOnline)
                                Container(
                                  width: 8,
                                  height: 8,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: t.mintAccent,
                                  ),
                                ),
                            ],
                          ),
                          Text('${m.role} • ${m.company}',
                              style: Theme.of(context).textTheme.bodyMedium),
                          const SizedBox(height: 4),
                          Text(
                              '★ ${m.rating} • ${m.sessionsCount} sessions • \$${m.hourlyRate}/hr',
                              style: Theme.of(context).textTheme.labelSmall),
                        ],
                      ),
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
