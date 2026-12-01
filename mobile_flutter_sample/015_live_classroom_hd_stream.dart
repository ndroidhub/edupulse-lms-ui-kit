import 'package:flutter/material.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/edupulse_widgets.dart';
import '016_live_class_qa_thread.dart';
import '017_live_poll_quiz_overlay.dart';

/// 015 — Live Classroom HD Stream
class LiveClassroomHdStreamScreen extends StatefulWidget {
  const LiveClassroomHdStreamScreen({super.key});

  @override
  State<LiveClassroomHdStreamScreen> createState() =>
      _LiveClassroomHdStreamScreenState();
}

class _LiveClassroomHdStreamScreenState
    extends State<LiveClassroomHdStreamScreen> {
  bool _handRaised = false;

  @override
  Widget build(BuildContext context) {
    final t = AppTokens.of(context);
    return EduScreenShell(
      title: 'Live Classroom',
      subtitle: 'Sarah Jenkins • 1080p60 HD',
      trailing: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: const Color(0xFFEF4444),
          borderRadius: BorderRadius.circular(AppTokens.rPill),
        ),
        child: const Text(
          'LIVE',
          style: TextStyle(
            color: Colors.white,
            fontSize: 11,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 210,
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: LinearGradient(
                colors: [const Color(0xFF0F172A), const Color(0xFF1E293B)],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(AppTokens.rPill),
                        ),
                        child: const Text(
                          'Screen Share: Component Tokens',
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(color: Colors.white, fontSize: 11),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Text('01:14:22',
                        style: TextStyle(color: Colors.white70, fontSize: 12)),
                  ],
                ),
                Row(
                  children: [
                    CircleAvatar(
                      radius: 20,
                      backgroundColor: t.mintAccent,
                      child: const Text('SJ',
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700)),
                    ),
                    const SizedBox(width: 10),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Sarah Jenkins (Host)',
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700)),
                          Text('San Francisco • Studio A',
                              overflow: TextOverflow.ellipsis,
                              style:
                                  TextStyle(color: Colors.white70, fontSize: 12)),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: EduPillChip(
                  label: _handRaised ? 'Hand Raised' : 'Raise Hand',
                  selected: _handRaised,
                  icon: Icons.back_hand_rounded,
                  onTap: () => setState(() => _handRaised = !_handRaised),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: EduPillChip(
                  label: 'Open Q&A (6)',
                  selected: false,
                  icon: Icons.forum_rounded,
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const LiveClassQaThreadScreen(),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: EduPillChip(
                  label: 'Live Poll',
                  selected: false,
                  icon: Icons.poll_rounded,
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const LivePollQuizOverlayScreen(),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          EduBentoCard(
            color: t.mintSurface,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Live Chapter Breakdown',
                    style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                Text('• 09:15 AM — Semantic Tokens & Light/Dark Parity',
                    style: Theme.of(context).textTheme.bodyMedium),
                Text('• 10:00 AM — Responsive Bento Grid Architecture',
                    style: Theme.of(context).textTheme.bodyMedium),
                Text('• 10:45 AM — Live Student Code Critique',
                    style: Theme.of(context).textTheme.bodyMedium),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
