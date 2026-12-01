import 'package:flutter/material.dart';
import '../../data/cohort_data.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/edupulse_widgets.dart';
import '011_home_student_bento_hub.dart';
import '012_daily_schedule_timeline.dart';
import '026_cohort_enrollment_checkout.dart';
import '029_mentor_directory_list.dart';
import '046_student_profile_portfolio.dart';

/// 023 — Explore Cohort Catalog
class ExploreCohortCatalogScreen extends StatefulWidget {
  const ExploreCohortCatalogScreen({super.key});

  @override
  State<ExploreCohortCatalogScreen> createState() =>
      _ExploreCohortCatalogScreenState();
}

class _ExploreCohortCatalogScreenState
    extends State<ExploreCohortCatalogScreen> {
  String _category = 'All';
  int _navIndex = 2;
  static const _cats = ['All', 'Engineering', 'Design', 'AI & Data'];

  @override
  Widget build(BuildContext context) {
    final t = AppTokens.of(context);
    final courses = CohortData.catalogCourses
        .where((c) => _category == 'All' || c.category == _category)
        .toList();

    return EduScreenShell(
      title: 'Explore Cohorts',
      subtitle: 'Spring & Winter 2026 Enrollment',
      bottomNavIndex: _navIndex,
      onNavTap: (i) {
        setState(() => _navIndex = i);
        final Widget? dest = switch (i) {
          0 => const HomeStudentBentoHubScreen(),
          1 => const DailyScheduleTimelineScreen(),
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
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: _cats.map((c) {
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: EduPillChip(
                    label: c,
                    selected: _category == c,
                    onTap: () => setState(() => _category = c),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 16),
          ...courses.map((course) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: EduBentoCard(
                color: t.isDark ? t.surface : course.pastel.withValues(alpha: 0.55),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const CohortEnrollmentCheckoutScreen(),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: t.surface,
                              borderRadius:
                                  BorderRadius.circular(AppTokens.rPill),
                            ),
                            child: Text(
                              '${course.category} • ${course.duration}',
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context).textTheme.labelSmall,
                            ),
                          ),
                        ),
                        Text(
                          '\$${course.priceUsd}',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(course.title,
                        style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 4),
                    Text(
                      '${course.mentor} • ${course.city} • ★ ${course.rating}',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('${course.seatsLeft} seats left',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: course.accent,
                            )),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: t.pillActiveBg,
                            borderRadius: BorderRadius.circular(AppTokens.rPill),
                          ),
                          child: Text(
                            'View Cohort',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: t.pillActiveFg,
                            ),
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
