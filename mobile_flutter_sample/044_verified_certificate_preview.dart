import 'package:flutter/material.dart';
import '../../data/cohort_data.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/edupulse_widgets.dart';

/// 044 — Verified Certificate Preview
class VerifiedCertificatePreviewScreen extends StatelessWidget {
  const VerifiedCertificatePreviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppTokens.of(context);
    return EduScreenShell(
      title: 'Verified Certificate',
      subtitle: 'Credential ID: EP-US-2026-042',
      body: Column(
        children: [
          EduBentoCard(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [t.mintSurface, t.skySurface, t.pinkSurface],
            ),
            padding: const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(CohortData.studioName.toUpperCase(),
                        style: Theme.of(context).textTheme.labelSmall),
                    Icon(Icons.verified_rounded, color: t.skyAccent),
                  ],
                ),
                const SizedBox(height: 18),
                Text('CERTIFICATE OF COMPLETION',
                    style: Theme.of(context).textTheme.labelSmall),
                const SizedBox(height: 6),
                Text(CohortData.currentUser.name,
                    style: Theme.of(context).textTheme.headlineMedium),
                const SizedBox(height: 8),
                Text(
                  'Successfully completed Intro to Front-End Development & Digital Product Creation (120 cohort hours).',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 18),
                const Divider(),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Text('Signed: Sarah Jenkins',
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.labelSmall),
                    ),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text('Jan 2026 • San Francisco',
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.labelSmall),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          EduPrimaryButton(
            label: 'Share to LinkedIn / Download PDF',
            icon: Icons.share_rounded,
            onPressed: () {
              showModalBottomSheet<void>(
                context: context,
                builder: (ctx) => Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('Credential Ready to Share',
                          style: Theme.of(ctx).textTheme.titleLarge),
                      const SizedBox(height: 8),
                      const Text(
                          'ID: EP-US-2026-042 • Verified by NdroidHub Studio'),
                      const SizedBox(height: 16),
                      EduPrimaryButton(
                        label: 'Done',
                        onPressed: () => Navigator.of(ctx).pop(),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
