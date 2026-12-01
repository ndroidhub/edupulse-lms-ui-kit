import 'package:flutter/material.dart';
import '../../data/cohort_data.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/edupulse_widgets.dart';
import '011_home_student_bento_hub.dart';

/// 028 — Enrollment Confirmed Pass
class EnrollmentConfirmedPassScreen extends StatelessWidget {
  const EnrollmentConfirmedPassScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppTokens.of(context);
    return EduScreenShell(
      title: 'Cohort Pass',
      subtitle: 'Enrollment Confirmed',
      body: Column(
        children: [
          EduBentoCard(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [t.mintSurface, t.skySurface],
            ),
            padding: const EdgeInsets.all(22),
            child: Column(
              children: [
                Edu3DBadge(
                  icon: Icons.verified_rounded,
                  accent: t.mintAccent,
                  surface: t.surface,
                  size: 60,
                  iconSize: 30,
                ),
                const SizedBox(height: 14),
                Text('You\'re in, ${CohortData.currentUser.name}!',
                    style: Theme.of(context).textTheme.headlineMedium),
                const SizedBox(height: 6),
                Text(
                  'Seat #042 • Winter Cohort \'26\nReceipt #EP-2026-8841 (\$699.00 USD)',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 18),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: t.surface,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('ORIENTATION',
                                style: TextStyle(
                                    fontSize: 10, fontWeight: FontWeight.w700)),
                            Text('Jan 15 • 09:15 AM PST',
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(fontWeight: FontWeight.w700)),
                          ],
                        ),
                      ),
                      Icon(Icons.qr_code_2_rounded, size: 42),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          EduPrimaryButton(
            label: 'Open Home Bento Hub',
            icon: Icons.grid_view_rounded,
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const HomeStudentBentoHubScreen(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
