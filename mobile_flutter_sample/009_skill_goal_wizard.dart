import 'package:flutter/material.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/edupulse_widgets.dart';
import '010_cohort_interest_picker.dart';

/// 009 — Skill Goal Wizard
class SkillGoalWizardScreen extends StatefulWidget {
  const SkillGoalWizardScreen({super.key});

  @override
  State<SkillGoalWizardScreen> createState() => _SkillGoalWizardScreenState();
}

class _SkillGoalWizardScreenState extends State<SkillGoalWizardScreen> {
  double _weeklyHours = 12;
  int _goalIndex = 0;

  static const _goals = [
    ('Land a Senior Role', 'Portfolio + mock interviews with US leads'),
    ('Ship a SaaS Product', '0-to-1 design, front-end & AI integration'),
    ('Master Design Systems', 'Figma tokens, Flutter & React parity'),
  ];

  @override
  Widget build(BuildContext context) {
    final t = AppTokens.of(context);
    return EduScreenShell(
      title: 'Weekly Study Goal',
      subtitle: 'Customize Your Ring Gauge',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          EduBentoCard(
            color: t.skySurface,
            child: Row(
              children: [
                EduCircularRingGauge(
                  progress: (_weeklyHours / 25).clamp(0.1, 1.0),
                  centerTitle: '${_weeklyHours.round()}h',
                  centerSubtitle: 'per week',
                  ringColor: t.skyAccent,
                  size: 88,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Target Commitment',
                          style: Theme.of(context).textTheme.titleLarge),
                      const SizedBox(height: 4),
                      Text(
                        'Includes live studio sessions + async project sprints.',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          EduBentoCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Text('Hours per week',
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.titleMedium),
                    ),
                    const SizedBox(width: 8),
                    Text('${_weeklyHours.round()} hrs / wk',
                        style: Theme.of(context).textTheme.labelLarge),
                  ],
                ),
                Slider(
                  value: _weeklyHours,
                  min: 4,
                  max: 25,
                  divisions: 21,
                  activeColor: t.skyAccent,
                  onChanged: (v) => setState(() => _weeklyHours = v),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Text('Primary Outcome',
              style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 10),
          ...List.generate(_goals.length, (i) {
            final selected = _goalIndex == i;
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: EduBentoCard(
                color: selected ? t.mintSurface : t.surface,
                borderColor: selected ? t.mintAccent : t.border,
                onTap: () => setState(() => _goalIndex = i),
                padding: const EdgeInsets.all(14),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(_goals[i].$1,
                              style: Theme.of(context).textTheme.titleMedium),
                          Text(_goals[i].$2,
                              style: Theme.of(context).textTheme.bodyMedium),
                        ],
                      ),
                    ),
                    Icon(
                      selected
                          ? Icons.check_circle_rounded
                          : Icons.circle_outlined,
                      color: selected ? t.mintAccent : t.inkSubtle,
                    ),
                  ],
                ),
              ),
            );
          }),
          const SizedBox(height: 10),
          EduPrimaryButton(
            label: 'Save Goal & Pick Interests',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const CohortInterestPickerScreen(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
