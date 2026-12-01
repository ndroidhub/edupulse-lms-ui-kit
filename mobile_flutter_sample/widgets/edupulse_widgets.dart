import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/app_tokens.dart';

/// Soft pastel mesh gradient backdrop supporting Light & Dark modes.
class EduMeshBackground extends StatelessWidget {
  const EduMeshBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final t = AppTokens.of(context);
    return Container(
      color: t.canvas,
      child: Stack(
        children: [
          Positioned(
            top: -80,
            left: -60,
            child: _MeshOrb(
              size: 240,
              color: t.mintAccent.withValues(alpha: t.isDark ? 0.14 : 0.20),
            ),
          ),
          Positioned(
            top: 90,
            right: -70,
            child: _MeshOrb(
              size: 220,
              color: t.skyAccent.withValues(alpha: t.isDark ? 0.16 : 0.18),
            ),
          ),
          Positioned(
            bottom: -60,
            left: 40,
            child: _MeshOrb(
              size: 230,
              color: t.pinkAccent.withValues(alpha: t.isDark ? 0.12 : 0.16),
            ),
          ),
          child,
        ],
      ),
    );
  }
}

class _MeshOrb extends StatelessWidget {
  const _MeshOrb({required this.size, required this.color});
  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [color, color.withValues(alpha: 0)],
          ),
        ),
      ),
    );
  }
}

/// Signature Bento Card with crisp border, rounded corners, and optional pastel fill.
class EduBentoCard extends StatelessWidget {
  const EduBentoCard({
    super.key,
    required this.child,
    this.color,
    this.gradient,
    this.padding = const EdgeInsets.all(16),
    this.borderRadius = AppTokens.r24,
    this.onTap,
    this.borderColor,
  });

  final Widget child;
  final Color? color;
  final Gradient? gradient;
  final EdgeInsetsGeometry padding;
  final double borderRadius;
  final VoidCallback? onTap;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    final t = AppTokens.of(context);
    final box = Container(
      padding: padding,
      decoration: BoxDecoration(
        color: gradient == null ? (color ?? t.surface) : null,
        gradient: gradient,
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(
          color: borderColor ?? t.border.withValues(alpha: t.isDark ? 0.7 : 0.9),
          width: 1,
        ),
        boxShadow: t.cardShadow,
      ),
      child: child,
    );

    if (onTap == null) return box;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(borderRadius),
        onTap: onTap,
        child: box,
      ),
    );
  }
}

/// 3D-styled pastel icon badge with subtle inner highlight and depth shadow.
class Edu3DBadge extends StatelessWidget {
  const Edu3DBadge({
    super.key,
    required this.icon,
    required this.accent,
    required this.surface,
    this.size = 44,
    this.iconSize = 22,
  });

  final IconData icon;
  final Color accent;
  final Color surface;
  final double size;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(size * 0.34),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            surface,
            accent.withValues(alpha: 0.28),
          ],
        ),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.55),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: accent.withValues(alpha: 0.25),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Icon(icon, color: accent, size: iconSize),
    );
  }
}

/// Overlapping student avatar stack with optional "+N" overflow pill.
class EduAvatarStack extends StatelessWidget {
  const EduAvatarStack({
    super.key,
    required this.initialsList,
    this.extraCount = 0,
    this.avatarSize = 26,
  });

  final List<String> initialsList;
  final int extraCount;
  final double avatarSize;

  static const List<Color> _palette = [
    Color(0xFF4ADE80),
    Color(0xFF3B82F6),
    Color(0xFFEC4899),
    Color(0xFFF59E0B),
  ];

  @override
  Widget build(BuildContext context) {
    final t = AppTokens.of(context);
    final visible = initialsList.take(4).toList();
    final totalItems = visible.length + (extraCount > 0 ? 1 : 0);
    final overlap = avatarSize * 0.68;
    final totalWidth = avatarSize + (math.max(0, totalItems - 1) * overlap);

    return SizedBox(
      width: totalWidth,
      height: avatarSize,
      child: Stack(
        children: [
          for (int i = 0; i < visible.length; i++)
            Positioned(
              left: i * overlap,
              child: Container(
                width: avatarSize,
                height: avatarSize,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _palette[i % _palette.length],
                  border: Border.all(color: t.surface, width: 2),
                ),
                child: Text(
                  visible[i],
                  style: TextStyle(
                    fontSize: avatarSize * 0.36,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          if (extraCount > 0)
            Positioned(
              left: visible.length * overlap,
              child: Container(
                width: avatarSize,
                height: avatarSize,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: t.pillActiveBg,
                  border: Border.all(color: t.surface, width: 2),
                ),
                child: Text(
                  '+$extraCount',
                  style: TextStyle(
                    fontSize: avatarSize * 0.34,
                    fontWeight: FontWeight.w700,
                    color: t.pillActiveFg,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Segmented vertical pill progress bar (signature EduPulse lesson indicator).
class EduSegmentedPillBar extends StatelessWidget {
  const EduSegmentedPillBar({
    super.key,
    required this.totalSegments,
    required this.filledSegments,
    required this.activeColor,
    this.height = 18,
  });

  final int totalSegments;
  final int filledSegments;
  final Color activeColor;
  final double height;

  @override
  Widget build(BuildContext context) {
    final t = AppTokens.of(context);
    return Row(
      children: List.generate(totalSegments, (index) {
        final filled = index < filledSegments;
        return Expanded(
          child: Container(
            height: height,
            margin: EdgeInsets.only(right: index == totalSegments - 1 ? 0 : 4),
            decoration: BoxDecoration(
              color: filled
                  ? activeColor
                  : (t.isDark
                      ? t.surfaceElevated
                      : t.border.withValues(alpha: 0.7)),
              borderRadius: BorderRadius.circular(AppTokens.rPill),
            ),
          ),
        );
      }),
    );
  }
}

/// Custom-painted circular ring gauge (e.g. "21:30 Hours spent").
class EduCircularRingGauge extends StatelessWidget {
  const EduCircularRingGauge({
    super.key,
    required this.progress,
    required this.centerTitle,
    required this.centerSubtitle,
    required this.ringColor,
    this.size = 92,
    this.strokeWidth = 9,
  });

  final double progress;
  final String centerTitle;
  final String centerSubtitle;
  final Color ringColor;
  final double size;
  final double strokeWidth;

  @override
  Widget build(BuildContext context) {
    final t = AppTokens.of(context);
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _RingGaugePainter(
          progress: progress.clamp(0.0, 1.0),
          ringColor: ringColor,
          trackColor: t.isDark
              ? Colors.white.withValues(alpha: 0.12)
              : ringColor.withValues(alpha: 0.20),
          strokeWidth: strokeWidth,
        ),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                centerTitle,
                style: TextStyle(
                  fontSize: size * 0.20,
                  fontWeight: FontWeight.w800,
                  color: t.ink,
                ),
              ),
              Text(
                centerSubtitle,
                style: TextStyle(
                  fontSize: size * 0.11,
                  fontWeight: FontWeight.w600,
                  color: t.inkMuted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RingGaugePainter extends CustomPainter {
  _RingGaugePainter({
    required this.progress,
    required this.ringColor,
    required this.trackColor,
    required this.strokeWidth,
  });

  final double progress;
  final Color ringColor;
  final Color trackColor;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (math.min(size.width, size.height) - strokeWidth) / 2;
    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final activePaint = Paint()
      ..color = ringColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, trackPaint);
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      2 * math.pi * progress,
      false,
      activePaint,
    );
  }

  @override
  bool shouldRepaint(covariant _RingGaugePainter oldDelegate) =>
      oldDelegate.progress != progress || oldDelegate.ringColor != ringColor;
}

/// Primary pill CTA button.
class EduPrimaryButton extends StatelessWidget {
  const EduPrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.backgroundColor,
    this.foregroundColor,
    this.height = 50,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final double height;

  @override
  Widget build(BuildContext context) {
    final t = AppTokens.of(context);
    final bg = backgroundColor ?? t.pillActiveBg;
    final fg = foregroundColor ?? t.pillActiveFg;

    return SizedBox(
      width: double.infinity,
      height: height,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: bg,
          foregroundColor: fg,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppTokens.rPill),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 18),
              const SizedBox(width: 8),
            ],
            Flexible(
              child: Text(
                label,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Interactive pill chip used in filters, tabs, and weekday selectors.
class EduPillChip extends StatelessWidget {
  const EduPillChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
    this.icon,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final t = AppTokens.of(context);
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? t.pillActiveBg : t.surface,
          borderRadius: BorderRadius.circular(AppTokens.rPill),
          border: Border.all(
            color: selected ? t.pillActiveBg : t.border,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(
                icon,
                size: 14,
                color: selected ? t.pillActiveFg : t.inkMuted,
              ),
              const SizedBox(width: 6),
            ],
            Flexible(
              child: Text(
                label,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: selected ? t.pillActiveFg : t.ink,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Standard 390x844-safe screen wrapper with optional header and bottom navigation.
class EduScreenShell extends StatelessWidget {
  const EduScreenShell({
    super.key,
    required this.body,
    this.title,
    this.subtitle,
    this.showBack = true,
    this.trailing,
    this.bottomNavIndex,
    this.onNavTap,
    this.padding = const EdgeInsets.fromLTRB(16, 8, 16, 20),
    this.scrollable = true,
  });

  final Widget body;
  final String? title;
  final String? subtitle;
  final bool showBack;
  final Widget? trailing;
  final int? bottomNavIndex;
  final ValueChanged<int>? onNavTap;
  final EdgeInsetsGeometry padding;
  final bool scrollable;

  @override
  Widget build(BuildContext context) {
    final t = AppTokens.of(context);
    return Scaffold(
      backgroundColor: t.canvas,
      body: EduMeshBackground(
        child: SafeArea(
          child: Column(
            children: [
              if (title != null || showBack || trailing != null)
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
                  child: Row(
                    children: [
                      if (showBack)
                        _CircleIconBtn(
                          icon: Icons.arrow_back_ios_new_rounded,
                          onTap: () => Navigator.of(context).maybePop(),
                        ),
                      if (showBack) const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (title != null)
                              Text(
                                title!,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(context).textTheme.titleLarge,
                              ),
                            if (subtitle != null)
                              Text(
                                subtitle!,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                          ],
                        ),
                      ),
                      ?trailing,
                    ],
                  ),
                ),
              Expanded(
                child: scrollable
                    ? SingleChildScrollView(
                        padding: padding,
                        child: body,
                      )
                    : Padding(
                        padding: padding,
                        child: body,
                      ),
              ),
              if (bottomNavIndex != null)
                EduBottomNav(
                  currentIndex: bottomNavIndex!,
                  onTap: onNavTap ?? (_) {},
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CircleIconBtn extends StatelessWidget {
  const _CircleIconBtn({required this.icon, required this.onTap});
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = AppTokens.of(context);
    return Material(
      color: t.surface,
      shape: CircleBorder(side: BorderSide(color: t.border)),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: 40,
          height: 40,
          child: Icon(icon, size: 17, color: t.ink),
        ),
      ),
    );
  }
}

/// Floating pill bottom navigation bar.
class EduBottomNav extends StatelessWidget {
  const EduBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  static const List<({IconData icon, String label})> _items = [
    (icon: Icons.grid_view_rounded, label: 'Home'),
    (icon: Icons.calendar_today_rounded, label: 'Schedule'),
    (icon: Icons.explore_rounded, label: 'Explore'),
    (icon: Icons.chat_bubble_rounded, label: 'Mentors'),
    (icon: Icons.person_rounded, label: 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    final t = AppTokens.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        decoration: BoxDecoration(
          color: t.surface,
          borderRadius: BorderRadius.circular(AppTokens.rPill),
          border: Border.all(color: t.border),
          boxShadow: t.cardShadow,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(_items.length, (i) {
            final active = i == currentIndex;
            final item = _items[i];
            return GestureDetector(
              onTap: () => onTap(i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                padding: EdgeInsets.symmetric(
                  horizontal: active ? 14 : 10,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: active ? t.pillActiveBg : Colors.transparent,
                  borderRadius: BorderRadius.circular(AppTokens.rPill),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      item.icon,
                      size: 19,
                      color: active ? t.pillActiveFg : t.inkMuted,
                    ),
                    if (active) ...[
                      const SizedBox(width: 6),
                      Text(
                        item.label,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: t.pillActiveFg,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
