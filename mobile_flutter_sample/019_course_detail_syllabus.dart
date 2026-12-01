import 'package:flutter/material.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/edupulse_widgets.dart';

/// 019 — Course Detail Syllabus
class CourseDetailSyllabusScreen extends StatefulWidget {
  const CourseDetailSyllabusScreen({super.key});

  @override
  State<CourseDetailSyllabusScreen> createState() =>
      _CourseDetailSyllabusScreenState();
}

class _CourseDetailSyllabusScreenState
    extends State<CourseDetailSyllabusScreen> {
  int _expanded = 0;
  static const _modules = [
    ('Week 1: Semantic Design Tokens', '5 lessons • 3h 10m', true),
    ('Week 2: Responsive Bento Grids', '6 lessons • 4h 20m', true),
    ('Week 3: State & Real-Time Streams', '7 lessons • 5h 00m', false),
    ('Week 4: Capstone Ship & Review', '5 lessons • 4h 30m', false),
  ];

  @override
  Widget build(BuildContext context) {
    final t = AppTokens.of(context);
    return EduScreenShell(
      title: 'Course Syllabus',
      subtitle: 'Intro to Front-End Development',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          EduBentoCard(
            color: t.mintSurface,
            child: Row(
              children: [
                Edu3DBadge(
                  icon: Icons.code_rounded,
                  accent: t.mintAccent,
                  surface: t.surface,
                  size: 50,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('28 Lessons • 17 Hours',
                          style: Theme.of(context).textTheme.titleMedium),
                      Text('Mentor: Sarah Jenkins (PST)',
                          style: Theme.of(context).textTheme.bodyMedium),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          ...List.generate(_modules.length, (i) {
            final mod = _modules[i];
            final open = _expanded == i;
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: EduBentoCard(
                onTap: () => setState(() => _expanded = i),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          mod.$3
                              ? Icons.check_circle_rounded
                              : Icons.play_circle_outline_rounded,
                          color: mod.$3 ? t.mintAccent : t.skyAccent,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(mod.$1,
                                  style:
                                      Theme.of(context).textTheme.titleMedium),
                              Text(mod.$2,
                                  style:
                                      Theme.of(context).textTheme.bodyMedium),
                            ],
                          ),
                        ),
                        Icon(open
                            ? Icons.keyboard_arrow_up_rounded
                            : Icons.keyboard_arrow_down_rounded),
                      ],
                    ),
                    if (open) ...[
                      const SizedBox(height: 10),
                      const Divider(height: 1),
                      const SizedBox(height: 10),
                      Text('1. Architecture & Token Mapping (38m)',
                          style: Theme.of(context).textTheme.bodyMedium),
                      const SizedBox(height: 4),
                      Text('2. Live Lab: Light/Dark Parity (52m)',
                          style: Theme.of(context).textTheme.bodyMedium),
                    ],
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
