import 'package:flutter/material.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/edupulse_widgets.dart';

/// 051 — AI Study Tutor Chat
class AiStudyTutorChatScreen extends StatefulWidget {
  const AiStudyTutorChatScreen({super.key});

  @override
  State<AiStudyTutorChatScreen> createState() => _AiStudyTutorChatScreenState();
}

class _AiStudyTutorChatScreenState extends State<AiStudyTutorChatScreen> {
  final _ctrl = TextEditingController();
  final List<({bool isAi, String text})> _msgs = [
    (
      isAi: true,
      text:
          'Hi Alex! I\'m PulseAI. Ask me anything about Sarah\'s Front-End session or your Bento layout lab.'
    ),
    (
      isAi: false,
      text: 'How do I keep 2 Bento cards equal height inside a SingleChildScrollView?'
    ),
    (
      isAi: true,
      text:
          'Wrap your Row(crossAxisAlignment: CrossAxisAlignment.stretch) in IntrinsicHeight so both cards match without unbounded height.'
    ),
  ];

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _send() {
    final txt = _ctrl.text.trim();
    if (txt.isEmpty) return;
    setState(() {
      _msgs.add((isAi: false, text: txt));
      _msgs.add((
        isAi: true,
        text: 'Great question! Check Module 2.4 notes on ThemeExtension & LayoutBuilder.'
      ));
      _ctrl.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = AppTokens.of(context);
    return EduScreenShell(
      title: 'PulseAI Tutor',
      subtitle: 'Trained on Winter Cohort \'26',
      scrollable: false,
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: _msgs.length,
              itemBuilder: (context, i) {
                final m = _msgs[i];
                return Align(
                  alignment:
                      m.isAi ? Alignment.centerLeft : Alignment.centerRight,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.all(14),
                    constraints: const BoxConstraints(maxWidth: 280),
                    decoration: BoxDecoration(
                      color: m.isAi ? t.skySurface : t.pillActiveBg,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Text(
                      m.text,
                      style: TextStyle(
                        color: m.isAi ? t.ink : t.pillActiveFg,
                        fontSize: 13,
                      ),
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
                    hintText: 'Ask PulseAI about your lesson...',
                  ),
                ),
              ),
              const SizedBox(width: 8),
              CircleAvatar(
                radius: 24,
                backgroundColor: t.pillActiveBg,
                child: IconButton(
                  icon: Icon(Icons.auto_awesome_rounded, color: t.mintAccent),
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
