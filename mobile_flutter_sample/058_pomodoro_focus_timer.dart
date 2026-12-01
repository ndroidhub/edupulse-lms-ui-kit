import 'package:flutter/material.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/edupulse_widgets.dart';

/// 058 — Pomodoro Focus Timer (25:00 Ring + Ambient Sound Toggles)
class PomodoroFocusTimerScreen extends StatefulWidget {
  const PomodoroFocusTimerScreen({super.key});

  @override
  State<PomodoroFocusTimerScreen> createState() =>
      _PomodoroFocusTimerScreenState();
}

class _PomodoroFocusTimerScreenState extends State<PomodoroFocusTimerScreen> {
  bool _running = true;
  int _preset = 25;
  String _ambient = 'Lo-Fi Beats';

  @override
  Widget build(BuildContext context) {
    final t = AppTokens.of(context);
    return EduScreenShell(
      title: 'Focus Timer',
      subtitle: 'Deep Work Sprint',
      body: Column(
        children: [
          EduBentoCard(
            color: t.skySurface,
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                EduCircularRingGauge(
                  progress: 0.74,
                  centerTitle: '$_preset:00',
                  centerSubtitle: _running ? 'Focusing' : 'Paused',
                  ringColor: t.skyAccent,
                  size: 132,
                  strokeWidth: 11,
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 8,
                  children: [15, 25, 45].map((m) {
                    return EduPillChip(
                      label: '${m}m',
                      selected: _preset == m,
                      onTap: () => setState(() => _preset = m),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          EduBentoCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Ambient Soundscape',
                    style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: ['Lo-Fi Beats', 'Rain', 'SF Cafe', 'Silent']
                      .map((s) => EduPillChip(
                            label: s,
                            selected: _ambient == s,
                            icon: Icons.headphones_rounded,
                            onTap: () => setState(() => _ambient = s),
                          ))
                      .toList(),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          EduPrimaryButton(
            label: _running ? 'Pause Focus Session' : 'Start Focus Session',
            icon: _running ? Icons.pause_rounded : Icons.play_arrow_rounded,
            onPressed: () => setState(() => _running = !_running),
          ),
        ],
      ),
    );
  }
}
