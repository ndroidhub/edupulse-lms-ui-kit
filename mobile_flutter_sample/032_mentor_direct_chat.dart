import 'package:flutter/material.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/edupulse_widgets.dart';

/// 032 — Mentor Direct Chat
class MentorDirectChatScreen extends StatefulWidget {
  const MentorDirectChatScreen({super.key});

  @override
  State<MentorDirectChatScreen> createState() => _MentorDirectChatScreenState();
}

class _MentorDirectChatScreenState extends State<MentorDirectChatScreen> {
  final _ctrl = TextEditingController();
  final List<({bool me, String text, String time})> _messages = [
    (
      me: false,
      text: 'Hey Alex! Loved your Bento grid PR — clean token separation.',
      time: '09:40 AM'
    ),
    (
      me: true,
      text: 'Thanks Sarah! Should I extract the ring gauge into its own painter?',
      time: '09:42 AM'
    ),
    (
      me: false,
      text: 'Yes! Keep CustomPainter stateless and pass progress as a double.',
      time: '09:43 AM'
    ),
  ];

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _send() {
    final text = _ctrl.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _messages.add((me: true, text: text, time: 'Now'));
      _ctrl.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = AppTokens.of(context);
    return EduScreenShell(
      title: 'Sarah Jenkins',
      subtitle: 'Online • San Francisco (PST)',
      scrollable: false,
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: _messages.length,
              itemBuilder: (context, i) {
                final m = _messages[i];
                return Align(
                  alignment:
                      m.me ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.all(13),
                    constraints: const BoxConstraints(maxWidth: 270),
                    decoration: BoxDecoration(
                      color: m.me ? t.pillActiveBg : t.pinkSurface,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          m.text,
                          style: TextStyle(
                            color: m.me ? t.pillActiveFg : t.ink,
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          m.time,
                          style: TextStyle(
                            color: m.me
                                ? t.pillActiveFg.withValues(alpha: 0.7)
                                : t.inkMuted,
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _ctrl,
                  onSubmitted: (_) => _send(),
                  decoration: const InputDecoration(
                    hintText: 'Message Sarah...',
                  ),
                ),
              ),
              const SizedBox(width: 8),
              CircleAvatar(
                radius: 24,
                backgroundColor: t.pillActiveBg,
                child: IconButton(
                  icon: Icon(Icons.send_rounded, color: t.pillActiveFg),
                  onPressed: _send,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
