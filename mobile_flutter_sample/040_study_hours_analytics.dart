import 'package:flutter/material.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/edupulse_widgets.dart';

/// 040 — Study Hours Analytics (7-Day Bar Chart + 4-Week Streak Heatmap)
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
      ('Mon', 0.50, '2.1h'),
      ('Tue', 0.80, '3.6h'),
      ('Wed', 0.65, '2.8h'),
      ('Thu', 0.95, '4.5h'),
      ('Fri', 0.70, '3.2h'),
      ('Sat', 0.45, '2.8h'),
      ('Sun', 0.35, '2.5h'),
    ];
    const heat = [
      1, 2, 3, 2, 3, 1, 2,
      2, 3, 3, 2, 1, 2, 3,
      3, 2, 3, 3, 2, 3, 1,
    ];

    return EduScreenShell(
      title: 'Study Hours',
      subtitle: '21:30 hrs logged this week',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 8,
            children: ['This Week', '30 Days'].asMap().entries.map((e) {
              return EduPillChip(
                label: e.value,
                selected: _range == e.key,
                onTap: () => setState(() => _range = e.key),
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
                  height: 145,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: bars.map((b) {
                      return Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(b.$3,
                              style: Theme.of(context).textTheme.labelSmall),
                          const SizedBox(height: 4),
                          Container(
                            width: 22,
                            height: 92 * b.$2,
                            decoration: BoxDecoration(
                              color: b.$1 == 'Thu'
                                  ? t.pillActiveBg
                                  : t.skyAccent,
                              borderRadius:
                                  BorderRadius.circular(AppTokens.rPill),
                            ),
                          ),
                          const SizedBox(height: 6),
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
          const SizedBox(height: 14),
          EduBentoCard(
            color: t.mintSurface,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('21-Day Consistency Heatmap',
                    style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 10),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: heat.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 7,
                    mainAxisSpacing: 6,
                    crossAxisSpacing: 6,
                  ),
                  itemBuilder: (_, i) {
                    final lvl = heat[i];
                    return Container(
                      decoration: BoxDecoration(
                        color: lvl == 3
                            ? t.mintAccent
                            : (lvl == 2
                                ? t.mintAccent.withValues(alpha: 0.55)
                                : t.surface),
                        borderRadius: BorderRadius.circular(8),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
