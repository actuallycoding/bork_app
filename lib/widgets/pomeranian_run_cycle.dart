import 'dart:async';

import 'package:flutter/material.dart';

class PomeranianRunCycle extends StatefulWidget {
  const PomeranianRunCycle({
    required this.size,
    super.key,
  });

  static double sizeForScreenWidth(double width) =>
      (width * 0.4).clamp(128.0, 180.0).toDouble();

  final double size;

  @override
  State<PomeranianRunCycle> createState() => _PomeranianRunCycleState();
}

class _PomeranianRunCycleState extends State<PomeranianRunCycle>
    with SingleTickerProviderStateMixin {
  static const _frameCount = 8;
  static const _frameDuration = Duration(milliseconds: 110);

  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: _frameDuration * _frameCount,
  );

  bool _preloading = false;
  bool _framesReady = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_preloading) return;

    _preloading = true;
    unawaited(_preloadFrames());
  }

  Future<void> _preloadFrames() async {
    await Future.wait(
      List.generate(
        _frameCount,
        (index) => precacheImage(
          AssetImage(_framePath(index)),
          context,
        ),
      ),
    );

    if (!mounted) return;
    setState(() => _framesReady = true);
    _controller.repeat();
  }

  String _framePath(int index) =>
      'assets/images/pup_run_frames/frame_${(index + 1).toString().padLeft(2, '0')}.png';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'A Pomeranian running',
      child: ExcludeSemantics(
        child: SizedBox.square(
          dimension: widget.size,
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              final frameIndex = _framesReady
                  ? (_controller.value * _frameCount)
                      .floor()
                      .clamp(0, _frameCount - 1)
                  : 0;

              return Image.asset(
                _framePath(frameIndex),
                width: widget.size,
                height: widget.size,
                fit: BoxFit.contain,
                filterQuality: FilterQuality.none,
                gaplessPlayback: true,
              );
            },
          ),
        ),
      ),
    );
  }
}
