import 'package:flutter/material.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/edupulse_widgets.dart';
import '032_mentor_direct_chat.dart';

/// 031 — Book Mentorship Slot
class BookMentorshipSlotScreen extends StatefulWidget {
  const BookMentorshipSlotScreen({super.key});

  @override
  State<BookMentorshipSlotScreen> createState() =>
      _BookMentorshipSlotScreenState();
}

class _BookMentorshipSlotScreenState extends State<BookMentorshipSlotScreen> {
  int _selectedSlot = 1;
  static const _slots = [
    '02:00 PM PST',
    '03:30 PM PST',
    '05:00 PM PST',
    '06:15 PM PST',
  ];

  @override
  Widget build(BuildContext context) {
    final t = AppTokens.of(context);
    return EduScreenShell(
      title: 'Book 1:1 Slot',
      subtitle: 'Sarah Jenkins • Thu, Jan 15',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          EduBentoCard(
            color: t.skySurface,
            child: Row(
              children: [
                Edu3DBadge(
                  icon: Icons.event_available_rounded,
                  accent: t.skyAccent,
                  surface: t.surface,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('30-Min Portfolio & Code Review',
                          style: Theme.of(context).textTheme.titleMedium),
                      Text('Included in your Winter Cohort \'26 pass',
                          style: Theme.of(context).textTheme.bodyMedium),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Text('Available Times (PST)',
              style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 10),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _slots.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 2.6,
            ),
            itemBuilder: (context, i) {
              final active = _selectedSlot == i;
              return EduBentoCard(
                color: active ? t.pillActiveBg : t.surface,
                padding: EdgeInsets.zero,
                onTap: () => setState(() => _selectedSlot = i),
                child: Center(
                  child: Text(
                    _slots[i],
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: active ? t.pillActiveFg : t.ink,
                    ),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 20),
          EduPrimaryButton(
            label: 'Confirm ${_slots[_selectedSlot]}',
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const MentorDirectChatScreen(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
