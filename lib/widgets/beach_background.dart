import 'package:flutter/material.dart';
import '../theme/color_palette.dart';

class BeachBackground extends StatelessWidget {
  final Widget child;

  const BeachBackground({required this.child});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: isDark
              ? [ColorPalette.darkBackground, Color(0xFF173B46)]
              : [ColorPalette.background, Color(0xFFF0F7ED)],
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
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
          child,
        ],
      ),
    );
  }
}

class _BeachWavePainter extends CustomPainter {
  final bool isDark;

  const _BeachWavePainter({required this.isDark});

  @override
  void paint(Canvas canvas, Size size) {
    final seafoam = Paint()
      ..color = (isDark ? ColorPalette.secondary : ColorPalette.accent)
          .withValues(alpha: isDark ? 0.12 : 0.34);
    final turquoise = Paint()
      ..color = ColorPalette.secondary.withValues(
        alpha: isDark ? 0.08 : 0.13,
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
  bool shouldRepaint(_BeachWavePainter oldDelegate) =>
      oldDelegate.isDark != isDark;
}
