import 'package:flutter/material.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/edupulse_widgets.dart';

/// 037 — Mentor Code Review Feedback (Red/Green Diff + Inline Comments)
class MentorCodeReviewFeedbackScreen extends StatefulWidget {
  const MentorCodeReviewFeedbackScreen({super.key});

  @override
  State<MentorCodeReviewFeedbackScreen> createState() =>
      _MentorCodeReviewFeedbackScreenState();
}

class _MentorCodeReviewFeedbackScreenState
    extends State<MentorCodeReviewFeedbackScreen> {
  bool _resolved = false;

  @override
  Widget build(BuildContext context) {
    final t = AppTokens.of(context);
    return EduScreenShell(
      title: 'Code Review Diff',
      subtitle: 'Reviewed by Sarah Jenkins • PR #42',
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
                  size: 78,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Approved with Praise',
                          style: Theme.of(context).textTheme.titleLarge),
                      Text('app_tokens.dart & Bento grid look production-ready.',
                          style: Theme.of(context).textTheme.bodyMedium),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          EduBentoCard(
            color: const Color(0xFF0F172A),
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('lib/main.dart (lines 372–380)',
                    style: TextStyle(
                        color: Colors.white70,
                        fontSize: 11,
                        fontWeight: FontWeight.w700)),
                const SizedBox(height: 8),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(8),
                  color: const Color(0x33EF4444),
                  child: const Text(
                    '- onGenerateRoute: (_) => MaterialPageRoute(...)',
                    style: TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 11,
                        color: Color(0xFFFCA5A5)),
                  ),
                ),
                const SizedBox(height: 4),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(8),
                  color: const Color(0x334ADE80),
                  child: const Text(
                    '+ pages: [MaterialPage(key: ValueKey(id), ...)]',
                    style: TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 11,
                        color: Color(0xFF86EFAC)),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          EduBentoCard(
            color: t.skySurface,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Text('Sarah Jenkins • Inline Note',
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.labelLarge),
                    ),
                    const SizedBox(width: 8),
                    EduPillChip(
                      label: _resolved ? 'Resolved ✓' : 'Resolve',
                      selected: _resolved,
                      onTap: () => setState(() => _resolved = !_resolved),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  'Declarative Navigator.pages fixes route caching cleanly on Web.',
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
