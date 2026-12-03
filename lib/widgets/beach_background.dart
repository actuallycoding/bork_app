import 'package:flutter/material.dart';

import '../theme/color_palette.dart';

class BeachBackground extends StatelessWidget {
  final Widget child;

  const BeachBackground({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: isDark
              ? [
                  ColorPalette.darkBackground,
                  ColorPalette.beachNightBottom,
                ]
              : [
                  ColorPalette.background,
                  ColorPalette.beachDayBottom,
                ],
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Sun or moon
          Positioned(
            top: MediaQuery.paddingOf(context).top + 24,
            right: 24,
            width: 88,
            height: 88,
            child: IgnorePointer(
              child: CustomPaint(
                painter: _CelestialPainter(isDark: isDark),
              ),
            ),
          ),

          // Beach waves
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            height: 150,
            child: IgnorePointer(
              child: CustomPaint(
                painter: _BeachWavePainter(isDark: isDark),
              ),
            ),
          ),

          // Page content
          child,
        ],
      ),
    );
  }
}

class _CelestialPainter extends CustomPainter {
  final bool isDark;

  const _CelestialPainter({
    required this.isDark,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(
      size.width / 2,
      size.height / 2,
    );

    final radius = size.shortestSide * 0.26;

    if (isDark) {
      _drawMoon(canvas, center, radius);
    } else {
      _drawSun(canvas, center, radius);
    }
  }

  void _drawSun(
    Canvas canvas,
    Offset center,
    double radius,
  ) {
    final glow = Paint()
      ..color = ColorPalette.sunlight.withValues(
        alpha: 0.15,
      );

    final sun = Paint()
      ..color = ColorPalette.sunlight.withValues(
        alpha: 0.55,
      );

    canvas.drawCircle(center, radius * 1.25, glow);
    canvas.drawCircle(center, radius, sun);
  }

  void _drawMoon(
    Canvas canvas,
    Offset center,
    double radius,
  ) {
    final moon = Paint()
      ..color = ColorPalette.moonlight.withValues(
        alpha: 0.85,
      );

    final fullMoon = Path()
      ..addOval(
        Rect.fromCircle(
          center: center,
          radius: radius,
        ),
      );

    final cutout = Path()
      ..addOval(
        Rect.fromCircle(
          center: center +
              Offset(
                radius * 0.45,
                -radius * 0.35,
              ),
          radius: radius * 0.95,
        ),
      );

    final crescent = Path.combine(
      PathOperation.difference,
      fullMoon,
      cutout,
    );

    canvas.drawPath(crescent, moon);
  }

  @override
  bool shouldRepaint(_CelestialPainter oldDelegate) {
    return oldDelegate.isDark != isDark;
  }
}

class _BeachWavePainter extends CustomPainter {
  final bool isDark;

  const _BeachWavePainter({
    required this.isDark,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final seafoam = Paint()
      ..color = isDark
          ? ColorPalette.nightWaveBack.withValues(
              alpha: 0.65,
            )
          : ColorPalette.accent.withValues(
              alpha: 0.34,
            );

    final turquoise = Paint()
      ..color = isDark
          ? ColorPalette.nightWaveFront.withValues(
              alpha: 0.30,
            )
          : ColorPalette.secondary.withValues(
              alpha: 0.13,
            );

    final backWave = Path()
      ..moveTo(0, size.height * 0.42)
      ..quadraticBezierTo(
        size.width * 0.28,
        size.height * 0.08,
        size.width * 0.57,
        size.height * 0.45,
      )
      ..quadraticBezierTo(
        size.width * 0.8,
        size.height * 0.72,
        size.width,
        size.height * 0.3,
      )
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(backWave, seafoam);

    final frontWave = Path()
      ..moveTo(0, size.height * 0.68)
      ..quadraticBezierTo(
        size.width * 0.32,
        size.height * 0.36,
        size.width * 0.62,
        size.height * 0.69,
      )
      ..quadraticBezierTo(
        size.width * 0.83,
        size.height * 0.91,
        size.width,
        size.height * 0.58,
      )
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(frontWave, turquoise);
  }

  @override
  bool shouldRepaint(_BeachWavePainter oldDelegate) {
    return oldDelegate.isDark != isDark;
  }
}
