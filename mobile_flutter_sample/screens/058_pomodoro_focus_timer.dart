import 'package:flutter/material.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/edupulse_widgets.dart';

/// 058 — Pomodoro Focus Timer
class PomodoroFocusTimerScreen extends StatefulWidget {
  const PomodoroFocusTimerScreen({super.key});

  @override
  State<PomodoroFocusTimerScreen> createState() =>
      _PomodoroFocusTimerScreenState();
}

class _PomodoroFocusTimerScreenState extends State<PomodoroFocusTimerScreen> {
  bool _running = true;
  int _preset = 25;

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
            padding: const EdgeInsets.all(28),
            child: Column(
              children: [
                EduCircularRingGauge(
                  progress: 0.74,
                  centerTitle: '$_preset:00',
                  centerSubtitle: _running ? 'Focusing' : 'Paused',
                  ringColor: t.skyAccent,
                  size: 140,
                  strokeWidth: 11,
                ),
                const SizedBox(height: 18),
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
          const SizedBox(height: 18),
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
