import 'package:flutter/material.dart';
import '../../data/cohort_data.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/edupulse_widgets.dart';
import '011_home_student_bento_hub.dart';

/// 001 — Splash Brand Intro
class SplashBrandIntroScreen extends StatefulWidget {
  const SplashBrandIntroScreen({super.key});

  @override
  State<SplashBrandIntroScreen> createState() => _SplashBrandIntroScreenState();
}

class _SplashBrandIntroScreenState extends State<SplashBrandIntroScreen> {
  int _selectedTrack = 0;
  static const _tracks = ['Front-End', 'Product Design', 'AI Engineering'];

  @override
  Widget build(BuildContext context) {
    final t = AppTokens.of(context);
    return EduScreenShell(
      showBack: false,
      scrollable: true,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: t.mintSurface,
                  borderRadius: BorderRadius.circular(AppTokens.rPill),
                ),
                child: Text(
                  'WINTER COHORT \'26',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    color: t.mintInk,
                    letterSpacing: 0.6,
                  ),
                ),
              ),
              Flexible(
                child: Text(
                  CohortData.studioName,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.labelSmall,
                ),
              ),
            ],
          ),
          const SizedBox(height: 36),
          EduBentoCard(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [t.mintSurface, t.skySurface, t.pinkSurface],
            ),
            padding: const EdgeInsets.all(28),
            child: Column(
              children: [
                Container(
                  width: 76,
                  height: 76,
                  decoration: BoxDecoration(
                    color: t.pillActiveBg,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: t.cardShadow,
                  ),
                  child: Icon(
                    Icons.bolt_rounded,
                    size: 40,
                    color: t.mintAccent,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'EduPulse',
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        fontSize: 34,
                        letterSpacing: -1.0,
                      ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Cohort & Live Mentorship LMS',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: t.inkMuted,
                      ),
                ),
                const SizedBox(height: 20),
                const EduAvatarStack(
                  initialsList: ['SJ', 'MV', 'ER', 'DM'],
                  extraCount: 240,
                  avatarSize: 32,
                ),
                const SizedBox(height: 8),
                Text(
                  'Live US cohorts • San Francisco, NYC & Austin',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.labelSmall,
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            alignment: WrapAlignment.center,
            children: List.generate(_tracks.length, (i) {
              return EduPillChip(
                label: _tracks[i],
                selected: _selectedTrack == i,
                onTap: () => setState(() => _selectedTrack = i),
              );
            }),
          ),
          const SizedBox(height: 28),
          EduPrimaryButton(
            label: 'Enter ${_tracks[_selectedTrack]} Hub',
            icon: Icons.arrow_forward_rounded,
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const HomeStudentBentoHubScreen(),
                ),
              );
            },
          ),
          const SizedBox(height: 12),
          Text(
            'Support: ${CohortData.supportEmail}',
            style: Theme.of(context).textTheme.labelSmall,
          ),
        ],
      ),
    );
  }
}
