import 'package:flutter/material.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/edupulse_widgets.dart';
import '028_enrollment_confirmed_pass.dart';

/// 026 — Cohort Enrollment Checkout
class CohortEnrollmentCheckoutScreen extends StatefulWidget {
  const CohortEnrollmentCheckoutScreen({super.key});

  @override
  State<CohortEnrollmentCheckoutScreen> createState() =>
      _CohortEnrollmentCheckoutScreenState();
}

class _CohortEnrollmentCheckoutScreenState
    extends State<CohortEnrollmentCheckoutScreen> {
  bool _useInstallments = false;

  @override
  Widget build(BuildContext context) {
    final t = AppTokens.of(context);
    final total = _useInstallments ? '\$233/mo × 3' : '\$699 USD';
    return EduScreenShell(
      title: 'Enrollment Checkout',
      subtitle: 'Full-Stack React & TypeScript Cohort',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          EduBentoCard(
            color: t.mintSurface,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Winter Cohort \'26 Seat',
                    style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 4),
                Text('Starts Jan 15 • Live PST/EST Studios • 8 Weeks',
                    style: Theme.of(context).textTheme.bodyMedium),
              ],
            ),
          ),
          const SizedBox(height: 14),
          EduBentoCard(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Split into 3 monthly payments',
                          style: Theme.of(context).textTheme.titleMedium),
                      Text('0% APR • \$233/mo USD',
                          style: Theme.of(context).textTheme.bodyMedium),
                    ],
                  ),
                ),
                Switch(
                  value: _useInstallments,
                  activeThumbColor: t.mintAccent,
                  onChanged: (v) => setState(() => _useInstallments = v),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          EduBentoCard(
            child: Column(
              children: [
                _RowItem('Cohort Tuition', '\$849.00'),
                const SizedBox(height: 8),
                _RowItem('Early-Bird Credit', '-\$150.00'),
                const Divider(height: 20),
                _RowItem('Total Due Today', total, bold: true),
              ],
            ),
          ),
          const SizedBox(height: 20),
          EduPrimaryButton(
            label: 'Confirm & Pay $total',
            icon: Icons.lock_rounded,
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const EnrollmentConfirmedPassScreen(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _RowItem extends StatelessWidget {
  const _RowItem(this.label, this.value, {this.bold = false});
  final String label;
  final String value;
  final bool bold;

  @override
  Widget build(BuildContext context) {
    final style = bold
        ? Theme.of(context).textTheme.titleMedium
        : Theme.of(context).textTheme.bodyMedium;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(child: Text(label, overflow: TextOverflow.ellipsis, style: style)),
        const SizedBox(width: 8),
        Text(value, style: style),
      ],
    );
  }
}
