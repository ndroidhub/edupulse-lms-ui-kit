import 'package:flutter/material.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/edupulse_widgets.dart';

/// 020 — Video Lesson Player
class VideoLessonPlayerScreen extends StatefulWidget {
  const VideoLessonPlayerScreen({super.key});

  @override
  State<VideoLessonPlayerScreen> createState() =>
      _VideoLessonPlayerScreenState();
}

class _VideoLessonPlayerScreenState extends State<VideoLessonPlayerScreen> {
  bool _playing = true;
  double _speed = 1.25;
  double _progress = 0.42;

  @override
  Widget build(BuildContext context) {
    final t = AppTokens.of(context);
    return EduScreenShell(
      title: 'Lesson Player',
      subtitle: 'Module 2.4 • Bento Layout Systems',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 200,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF0F172A),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(AppTokens.rPill),
                      ),
                      child: Text(
                        '${_speed}x HD',
                        style:
                            const TextStyle(color: Colors.white, fontSize: 11),
                      ),
                    ),
                    const Icon(Icons.closed_caption_rounded,
                        color: Colors.white70),
                  ],
                ),
                IconButton(
                  iconSize: 54,
                  color: t.mintAccent,
                  icon: Icon(_playing
                      ? Icons.pause_circle_filled_rounded
                      : Icons.play_circle_filled_rounded),
                  onPressed: () => setState(() => _playing = !_playing),
                ),
                Column(
                  children: [
                    Slider(
                      value: _progress,
                      activeColor: t.mintAccent,
                      inactiveColor: Colors.white24,
                      onChanged: (v) => setState(() => _progress = v),
                    ),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('16:20',
                            style:
                                TextStyle(color: Colors.white70, fontSize: 11)),
                        Text('38:45',
                            style:
                                TextStyle(color: Colors.white70, fontSize: 11)),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [1.0, 1.25, 1.5, 2.0].map((s) {
              return EduPillChip(
                label: '${s}x',
                selected: _speed == s,
                onTap: () => setState(() => _speed = s),
              );
            }).toList(),
          ),
          const SizedBox(height: 16),
          EduBentoCard(
            color: t.skySurface,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Key Takeaways',
                    style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 6),
                Text(
                  'Always constrain Flex children inside scrollable Bento cards to prevent RenderFlex overflow on 390px viewports.',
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
