import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../batch1/012_daily_schedule_timeline.dart';

/// 092 — Dark Daily Schedule Timeline
class DarkDailyScheduleTimelineScreen extends StatelessWidget {
  const DarkDailyScheduleTimelineScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: AppTheme.dark(),
      child: const DailyScheduleTimelineScreen(),
    );
  }
}
