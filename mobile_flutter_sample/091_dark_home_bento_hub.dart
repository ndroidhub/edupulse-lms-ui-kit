import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../batch1/011_home_student_bento_hub.dart';

/// 091 — Dark Home Bento Hub
class DarkHomeBentoHubScreen extends StatelessWidget {
  const DarkHomeBentoHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: AppTheme.dark(),
      child: const HomeStudentBentoHubScreen(),
    );
  }
}
