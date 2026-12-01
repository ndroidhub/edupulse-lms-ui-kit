import 'package:flutter/material.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/edupulse_widgets.dart';

/// 051 — AI Study Tutor Chat (Code Block + Lecture Citation Chips)
class AiStudyTutorChatScreen extends StatefulWidget {
  const AiStudyTutorChatScreen({super.key});

  @override
  State<AiStudyTutorChatScreen> createState() => _AiStudyTutorChatScreenState();
}

class _AiStudyTutorChatScreenState extends State<AiStudyTutorChatScreen> {
  final _ctrl = TextEditingController();
  final List<({bool isAi, String text, String? code, String? cite})> _msgs = [
    (
      isAi: true,
      text: 'Hi Alex! Ask me anything about Sarah\'s Front-End Studio.',
      code: null,
      cite: 'Lecture 2.4 • 14:22',
    ),
    (
      isAi: false,
      text: 'How do I keep 2 Bento cards equal height inside a ScrollView?',
      code: null,
      cite: null,
    ),
    (
      isAi: true,
      text: 'Wrap your Row(crossAxisAlignment: CrossAxisAlignment.stretch) in IntrinsicHeight:',
      code: 'IntrinsicHeight(\n  child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, ...),\n)',
      cite: 'app_tokens.dart • L42',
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
      _msgs.add((isAi: false, text: txt, code: null, cite: null));
      _msgs.add((
        isAi: true,
        text: 'Great question! Check Module 2.4 on ThemeExtension & LayoutBuilder.',
        code: null,
        cite: 'Module 2.4 Notes',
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
                    constraints: const BoxConstraints(maxWidth: 295),
                    decoration: BoxDecoration(
                      color: m.isAi ? t.skySurface : t.pillActiveBg,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          m.text,
                          style: TextStyle(
                            color: m.isAi ? t.ink : t.pillActiveFg,
                            fontSize: 13,
                          ),
                        ),
                        if (m.code != null) ...[
                          const SizedBox(height: 8),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: const Color(0xFF0F172A),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              m.code!,
                              style: const TextStyle(
                                fontFamily: 'monospace',
                                fontSize: 10,
                                color: Color(0xFF4ADE80),
                              ),
                            ),
                          ),
                        ],
                        if (m.cite != null) ...[
                          const SizedBox(height: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: t.surface,
                              borderRadius:
                                  BorderRadius.circular(AppTokens.rPill),
                            ),
                            child: Text(
                              '📎 ${m.cite}',
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                color: t.skyAccent,
                              ),
                            ),
                          ),
                        ],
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
