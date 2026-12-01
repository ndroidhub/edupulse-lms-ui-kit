import 'package:flutter/material.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/edupulse_widgets.dart';

/// 037 — Mentor Code Review Feedback
class MentorCodeReviewFeedbackScreen extends StatelessWidget {
  const MentorCodeReviewFeedbackScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppTokens.of(context);
    return EduScreenShell(
      title: 'Code Review',
      subtitle: 'Reviewed by Sarah Jenkins',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          EduBentoCard(
            color: t.mintSurface,
            child: Row(
              children: [
                const EduCircularRingGauge(
                  progress: 0.96,
                  centerTitle: '96',
                  centerSubtitle: '/ 100',
                  ringColor: Color(0xFF4ADE80),
                  size: 80,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Approved with Praise',
                          style: Theme.of(context).textTheme.titleLarge),
                      Text('Token parity & CustomPainter ring are spot on!',
                          style: Theme.of(context).textTheme.bodyMedium),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          EduBentoCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Inline Comments (2)',
                    style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 10),
                Text(
                  '• lib/theme/app_tokens.dart: Great use of ThemeExtension.lerp.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 6),
                Text(
                  '• lib/widgets/edupulse_widgets.dart: Consider caching the MeshOrb gradient.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
