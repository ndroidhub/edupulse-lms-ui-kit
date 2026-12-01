import 'package:flutter/material.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/edupulse_widgets.dart';
import '003_onboarding_mentor_access.dart';

/// 002 — Onboarding Cohort Learning
class OnboardingCohortLearningScreen extends StatefulWidget {
  const OnboardingCohortLearningScreen({super.key});

  @override
  State<OnboardingCohortLearningScreen> createState() =>
      _OnboardingCohortLearningScreenState();
}

class _OnboardingCohortLearningScreenState
    extends State<OnboardingCohortLearningScreen> {
  int _selectedPace = 1;
  static const _paces = ['Part-Time (8 hrs/wk)', 'Full-Time (20 hrs/wk)'];

  @override
  Widget build(BuildContext context) {
    final t = AppTokens.of(context);
    return EduScreenShell(
      title: 'Cohort Learning',
      subtitle: 'Step 1 of 3 • Live Peer Accountability',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          EduBentoCard(
            color: t.mintSurface,
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Edu3DBadge(
                      icon: Icons.groups_rounded,
                      accent: t.mintAccent,
                      surface: t.surface,
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: t.surface,
                        borderRadius: BorderRadius.circular(AppTokens.rPill),
                      ),
                      child: Text(
                        '94% Completion Rate',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: t.ink,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Text(
                  'Learn together in small, high-output US cohorts.',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 8),
                Text(
                  'Join live studio critiques every Tuesday & Thursday (PST/EST) with peers from San Francisco, New York, and Seattle.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 16),
                const EduAvatarStack(
                  initialsList: ['AM', 'SJ', 'MV', 'ER'],
                  extraCount: 28,
                  avatarSize: 30,
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Text('Choose your weekly pace',
              style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 10),
          Row(
            children: List.generate(_paces.length, (i) {
              return Expanded(
                child: Padding(
                  padding: EdgeInsets.only(right: i == 0 ? 8 : 0),
                  child: EduBentoCard(
                    color: _selectedPace == i ? t.skySurface : t.surface,
                    borderColor: _selectedPace == i ? t.skyAccent : t.border,
                    onTap: () => setState(() => _selectedPace = i),
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          i == 0
                              ? Icons.schedule_rounded
                              : Icons.rocket_launch_rounded,
                          color: _selectedPace == i ? t.skyAccent : t.inkMuted,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _paces[i],
                          style: Theme.of(context).textTheme.labelLarge,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: EduSegmentedPillBar(
                  totalSegments: 3,
                  filledSegments: 1,
                  activeColor: t.pillActiveBg,
                  height: 6,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: EduPrimaryButton(
                  label: 'Continue',
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const OnboardingMentorAccessScreen(),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
