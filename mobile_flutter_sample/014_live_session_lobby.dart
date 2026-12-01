import 'package:flutter/material.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/edupulse_widgets.dart';
import '015_live_classroom_hd_stream.dart';

/// 014 — Live Session Lobby
class LiveSessionLobbyScreen extends StatefulWidget {
  const LiveSessionLobbyScreen({super.key});

  @override
  State<LiveSessionLobbyScreen> createState() => _LiveSessionLobbyScreenState();
}

class _LiveSessionLobbyScreenState extends State<LiveSessionLobbyScreen> {
  bool _micOn = false;
  bool _camOn = true;

  @override
  Widget build(BuildContext context) {
    final t = AppTokens.of(context);
    return EduScreenShell(
      title: 'Live Studio Lobby',
      subtitle: 'Intro to Front-End Development',
      body: Column(
        children: [
          EduBentoCard(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [t.skySurface, t.mintSurface],
            ),
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Container(
                  height: 180,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: t.pillActiveBg,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        radius: 34,
                        backgroundColor: t.mintAccent,
                        child: const Text(
                          'AM',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        _camOn ? 'Camera Preview Active' : 'Camera Muted',
                        style: TextStyle(
                          color: t.pillActiveFg,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    EduPillChip(
                      label: _micOn ? 'Mic On' : 'Mic Off',
                      selected: _micOn,
                      icon: _micOn ? Icons.mic_rounded : Icons.mic_off_rounded,
                      onTap: () => setState(() => _micOn = !_micOn),
                    ),
                    const SizedBox(width: 10),
                    EduPillChip(
                      label: _camOn ? 'Cam On' : 'Cam Off',
                      selected: _camOn,
                      icon: _camOn
                          ? Icons.videocam_rounded
                          : Icons.videocam_off_rounded,
                      onTap: () => setState(() => _camOn = !_camOn),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          EduBentoCard(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const EduAvatarStack(
                  initialsList: ['SJ', 'MV', 'ER', 'DM'],
                  extraCount: 24,
                ),
                Flexible(
                  child: Text('28 fellows in room',
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.labelLarge),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          EduPrimaryButton(
            label: 'Join Live Classroom Now',
            icon: Icons.videocam_rounded,
            backgroundColor: t.mintAccent,
            foregroundColor: const Color(0xFF0F172A),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const LiveClassroomHdStreamScreen(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
