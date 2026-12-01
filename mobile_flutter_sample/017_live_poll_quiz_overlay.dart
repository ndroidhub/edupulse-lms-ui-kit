import 'package:flutter/material.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/edupulse_widgets.dart';

/// 017 — Live Poll Quiz Overlay
class LivePollQuizOverlayScreen extends StatefulWidget {
  const LivePollQuizOverlayScreen({super.key});

  @override
  State<LivePollQuizOverlayScreen> createState() =>
      _LivePollQuizOverlayScreenState();
}

class _LivePollQuizOverlayScreenState extends State<LivePollQuizOverlayScreen> {
  int _selected = 1;
  bool _locked = false;
  static const _options = [
    ('MediaQuery.of(context).size', 0.14),
    ('ThemeExtension<AppTokens>', 0.68),
    ('Global static color constants', 0.18),
  ];

  @override
  Widget build(BuildContext context) {
    final t = AppTokens.of(context);
    return EduScreenShell(
      title: 'Live Studio Poll',
      subtitle: '28 of 32 fellows voted',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          EduBentoCard(
            color: t.pinkSurface,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('LIVE CHECKPOINT',
                    style: Theme.of(context).textTheme.labelSmall),
                const SizedBox(height: 6),
                Text(
                  'Which Flutter API cleanly supports animated Light & Dark custom token sets?',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          ...List.generate(_options.length, (i) {
            final opt = _options[i];
            final active = _selected == i;
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: EduBentoCard(
                color: active ? t.mintSurface : t.surface,
                borderColor: active ? t.mintAccent : t.border,
                onTap: () => setState(() => _selected = i),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(opt.$1,
                              style: Theme.of(context).textTheme.titleMedium),
                        ),
                        Text('${(opt.$2 * 100).round()}%',
                            style: Theme.of(context).textTheme.labelLarge),
                      ],
                    ),
                    const SizedBox(height: 8),
                    EduSegmentedPillBar(
                      totalSegments: 10,
                      filledSegments: (opt.$2 * 10).round(),
                      activeColor: active ? t.mintAccent : t.skyAccent,
                      height: 8,
                    ),
                  ],
                ),
              ),
            );
          }),
          const SizedBox(height: 12),
          EduPrimaryButton(
            label: _locked ? 'Vote Recorded ✓' : 'Lock In Vote',
            backgroundColor: _locked ? t.mintAccent : t.pillActiveBg,
            foregroundColor: _locked ? const Color(0xFF0F172A) : t.pillActiveFg,
            onPressed: () => setState(() => _locked = true),
          ),
        ],
      ),
    );
  }
}
