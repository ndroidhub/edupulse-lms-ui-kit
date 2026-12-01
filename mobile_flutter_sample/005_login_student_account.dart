import 'package:flutter/material.dart';
import '../../data/cohort_data.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/edupulse_widgets.dart';
import '007_forgot_password_reset.dart';
import '011_home_student_bento_hub.dart';

/// 005 — Login Student Account
class LoginStudentAccountScreen extends StatefulWidget {
  const LoginStudentAccountScreen({super.key});

  @override
  State<LoginStudentAccountScreen> createState() =>
      _LoginStudentAccountScreenState();
}

class _LoginStudentAccountScreenState extends State<LoginStudentAccountScreen> {
  bool _obscure = true;
  bool _rememberMe = true;
  final _emailCtrl = TextEditingController(text: 'alex.morgan@edupulse.io');
  final _passCtrl = TextEditingController(text: '••••••••••••');

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = AppTokens.of(context);
    return EduScreenShell(
      title: 'Welcome Back',
      subtitle: 'Sign in to ${CohortData.brandName}',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          EduBentoCard(
            gradient: LinearGradient(
              colors: [t.skySurface, t.pinkSurface],
            ),
            padding: const EdgeInsets.all(18),
            child: Row(
              children: [
                Edu3DBadge(
                  icon: Icons.verified_user_rounded,
                  accent: t.skyAccent,
                  surface: t.surface,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Winter Cohort \'26 Active',
                          style: Theme.of(context).textTheme.titleMedium),
                      Text('Thursday live studio starts at 09:15 AM PST',
                          style: Theme.of(context).textTheme.bodyMedium),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Text('Student Email', style: Theme.of(context).textTheme.labelLarge),
          const SizedBox(height: 6),
          TextField(
            controller: _emailCtrl,
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.mail_outline_rounded),
              hintText: 'you@domain.com',
            ),
          ),
          const SizedBox(height: 14),
          Text('Password', style: Theme.of(context).textTheme.labelLarge),
          const SizedBox(height: 6),
          TextField(
            controller: _passCtrl,
            obscureText: _obscure,
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.lock_outline_rounded),
              suffixIcon: IconButton(
                icon: Icon(
                  _obscure
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                ),
                onPressed: () => setState(() => _obscure = !_obscure),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Checkbox(
                      value: _rememberMe,
                      onChanged: (v) =>
                          setState(() => _rememberMe = v ?? true),
                    ),
                    Flexible(
                      child: Text(
                        'Keep me signed in',
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                  ],
                ),
              ),
              TextButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const ForgotPasswordResetScreen(),
                    ),
                  );
                },
                child: const Text('Forgot?'),
              ),
            ],
          ),
          const SizedBox(height: 14),
          EduPrimaryButton(
            label: 'Sign In to Cohort Hub',
            icon: Icons.login_rounded,
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const HomeStudentBentoHubScreen(),
                ),
              );
            },
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(child: Divider(color: t.border)),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Text('OR', style: Theme.of(context).textTheme.labelSmall),
              ),
              Expanded(child: Divider(color: t.border)),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: EduBentoCard(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  onTap: () {},
                  child: const Center(
                    child: Text(
                      'Google',
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: EduBentoCard(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  onTap: () {},
                  child: const Center(
                    child: Text('GitHub SSO',
                        style: TextStyle(fontWeight: FontWeight.w600)),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
