import 'package:flutter/material.dart';
import '../../data/cohort_data.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/edupulse_widgets.dart';
import '011_home_student_bento_hub.dart';
import '014_live_session_lobby.dart';
import '023_explore_cohort_catalog.dart';
import '029_mentor_directory_list.dart';
import '046_student_profile_portfolio.dart';

/// 012 — Daily Schedule Timeline (Weekday Pills + Hourly 9AM-7PM Slots)
class DailyScheduleTimelineScreen extends StatefulWidget {
  const DailyScheduleTimelineScreen({super.key});

  @override
  State<DailyScheduleTimelineScreen> createState() =>
      _DailyScheduleTimelineScreenState();
}

class _DailyScheduleTimelineScreenState
    extends State<DailyScheduleTimelineScreen> {
  int _selectedDay = 2; // "15 Thu" active by default
  int _navIndex = 1;

  static const _days = [
    ('13', 'Tue'),
    ('14', 'Wed'),
    ('15', 'Thu'),
    ('16', 'Fri'),
    ('17', 'Sun'),
  ];

  @override
  Widget build(BuildContext context) {
    final t = AppTokens.of(context);
    return EduScreenShell(
      title: 'Daily Schedule',
      subtitle: 'January 2026 • PST',
      bottomNavIndex: _navIndex,
      onNavTap: (i) {
        setState(() => _navIndex = i);
        final Widget? dest = switch (i) {
          0 => const HomeStudentBentoHubScreen(),
          2 => const ExploreCohortCatalogScreen(),
          3 => const MentorDirectoryListScreen(),
          4 => const StudentProfilePortfolioScreen(),
          _ => null,
        };
        if (dest != null) {
          Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => dest));
        }
      },
      trailing: EduBentoCard(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        borderRadius: AppTokens.rPill,
        child: Text('4 Live',
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: t.ink,
                  fontWeight: FontWeight.w700,
                )),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Horizontal Weekday Pill Selector
          Row(
            children: List.generate(_days.length, (i) {
              final active = _selectedDay == i;
              return Expanded(
                child: Padding(
                  padding: EdgeInsets.only(right: i == _days.length - 1 ? 0 : 6),
                  child: GestureDetector(
                    onTap: () => setState(() => _selectedDay = i),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        color: active ? t.pillActiveBg : t.surface,
                        borderRadius: BorderRadius.circular(AppTokens.rPill),
                        border: Border.all(
                          color: active ? t.pillActiveBg : t.border,
                        ),
                      ),
                      child: Column(
                        children: [
                          Text(
                            _days[i].$1,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                              color: active ? t.pillActiveFg : t.ink,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            _days[i].$2,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: active
                                  ? t.pillActiveFg.withValues(alpha: 0.8)
                                  : t.inkMuted,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 18),

          // Hourly Time Slots (9AM - 7PM)
          ...CohortData.thursdaySchedule.map((slot) {
            final bg = switch (slot.colorType) {
              SlotColorType.mint => t.mintSurface,
              SlotColorType.sky => t.skySurface,
              SlotColorType.pink => t.pinkSurface,
              SlotColorType.amber => t.amberSurface,
            };
            final accent = switch (slot.colorType) {
              SlotColorType.mint => t.mintAccent,
              SlotColorType.sky => t.skyAccent,
              SlotColorType.pink => t.pinkAccent,
              SlotColorType.amber => t.amberAccent,
            };

            return Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 48,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 14),
                      child: Text(
                        slot.hour,
                        style: Theme.of(context).textTheme.labelSmall,
                      ),
                    ),
                  ),
                  Expanded(
                    child: EduBentoCard(
                      color: bg,
                      borderColor: accent.withValues(alpha: 0.4),
                      padding: const EdgeInsets.all(14),
                      onTap: slot.hasVideoCall
                          ? () => Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                  builder: (_) => const LiveSessionLobbyScreen(),
                                ),
                              )
                          : null,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  slot.timeRange,
                                  overflow: TextOverflow.ellipsis,
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelSmall
                                      ?.copyWith(color: t.ink),
                                ),
                              ),
                              if (slot.hasVideoCall) ...[
                                const SizedBox(width: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 5),
                                  decoration: BoxDecoration(
                                    color: t.pillActiveBg,
                                    borderRadius:
                                        BorderRadius.circular(AppTokens.rPill),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(Icons.videocam_rounded,
                                          size: 14, color: t.pillActiveFg),
                                      const SizedBox(width: 4),
                                      Text(
                                        slot.isLiveNow ? 'Join' : 'Video',
                                        style: TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w700,
                                          color: t.pillActiveFg,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            slot.title,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${slot.mentor} • ${slot.room}',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}
