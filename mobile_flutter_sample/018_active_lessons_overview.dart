import 'package:flutter/material.dart';
import '../../data/cohort_data.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/edupulse_widgets.dart';
import '019_course_detail_syllabus.dart';

/// 018 — Active Lessons Overview
class ActiveLessonsOverviewScreen extends StatefulWidget {
  const ActiveLessonsOverviewScreen({super.key});

  @override
  State<ActiveLessonsOverviewScreen> createState() =>
      _ActiveLessonsOverviewScreenState();
}

class _ActiveLessonsOverviewScreenState
    extends State<ActiveLessonsOverviewScreen> {
  int _filter = 0;
  static const _filters = ['All (3)', 'In Progress', 'Completed'];

  @override
  Widget build(BuildContext context) {
    final t = AppTokens.of(context);
    return EduScreenShell(
      title: 'Active Lessons',
      subtitle: 'Winter Cohort \'26 Progress',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 8,
            children: List.generate(_filters.length, (i) {
              return EduPillChip(
                label: _filters[i],
                selected: _filter == i,
                onTap: () => setState(() => _filter = i),
              );
            }),
          ),
          const SizedBox(height: 16),
          ...CohortData.activeLessons.map((lesson) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: EduBentoCard(
                padding: const EdgeInsets.all(16),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const CourseDetailSyllabusScreen(),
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
                              Text(lesson.title,
                                  style:
                                      Theme.of(context).textTheme.titleMedium),
                              Text(lesson.subtitle,
                                  style:
                                      Theme.of(context).textTheme.bodyMedium),
                            ],
                          ),
                        ),
                        Text(
                          '${(lesson.progress * 100).round()}%',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    EduSegmentedPillBar(
                      totalSegments: lesson.totalSegments,
                      filledSegments: lesson.filledSegments,
                      activeColor: lesson.badgeColor,
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        EduAvatarStack(
                          initialsList: lesson.avatars,
                          extraCount: lesson.extraCount,
                        ),
                        Text(lesson.lessonsLeft,
                            style: Theme.of(context).textTheme.labelLarge),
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
