import 'package:flutter/material.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/edupulse_widgets.dart';

/// 040 — Study Hours Analytics
class StudyHoursAnalyticsScreen extends StatefulWidget {
  const StudyHoursAnalyticsScreen({super.key});

  @override
  State<StudyHoursAnalyticsScreen> createState() =>
      _StudyHoursAnalyticsScreenState();
}

class _StudyHoursAnalyticsScreenState extends State<StudyHoursAnalyticsScreen> {
  int _range = 0;

  @override
  Widget build(BuildContext context) {
    final t = AppTokens.of(context);
    const bars = [
      ('Mon', 0.5),
      ('Tue', 0.8),
      ('Wed', 0.65),
      ('Thu', 0.95),
      ('Fri', 0.7),
      ('Sat', 0.4),
      ('Sun', 0.3),
    ];

    return EduScreenShell(
      title: 'Study Hours',
      subtitle: '21:30 hrs logged this week',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: ['This Week', '30 Days'].asMap().entries.map((e) {
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: EduPillChip(
                  label: e.value,
                  selected: _range == e.key,
                  onTap: () => setState(() => _range = e.key),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 16),
          EduBentoCard(
            color: t.skySurface,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Daily Focus Distribution',
                    style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 16),
                SizedBox(
                  height: 140,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: bars.map((b) {
                      return Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            width: 24,
                            height: 100 * b.$2,
                            decoration: BoxDecoration(
                              color: b.$1 == 'Thu'
                                  ? t.pillActiveBg
                                  : t.skyAccent,
                              borderRadius:
                                  BorderRadius.circular(AppTokens.rPill),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(b.$1,
                              style: Theme.of(context).textTheme.labelSmall),
                        ],
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
