import 'package:flutter/material.dart';

class TypingIndicator extends StatefulWidget {
  final Color dotColor;
  final double dotSize;
  final int dotCount;
  final Duration duration;

  const TypingIndicator({
    super.key,
    this.dotColor = Colors.blueGrey,
    this.dotSize = 8.0,
    this.dotCount = 3,
    this.duration = const Duration(milliseconds: 300),
  });

  @override
  State<TypingIndicator> createState() => _TypingIndicatorState();
}

class _TypingIndicatorState extends State<TypingIndicator>
    with TickerProviderStateMixin {
  late List<AnimationController> _controllers;
  late List<Animation<double>> _animations;

  @override
  void initState() {
    super.initState();

    _controllers = List.generate(widget.dotCount, (index) {
      return AnimationController(
        vsync: this,
        duration: widget.duration,
      )..repeat(reverse: true, period: widget.duration * 2);
    });

    _animations = _controllers
        .map((controller) =>
            Tween<double>(begin: 0.3, end: 1.0).animate(CurvedAnimation(
              parent: controller,
              curve: Curves.easeInOut,
            )))
        .toList();

    // Add delay between dots
    for (int i = 0; i < _controllers.length; i++) {
      Future.delayed(Duration(milliseconds: i * 200), () {
        if (mounted) _controllers[i].forward();
      });
    }
  }

  @override
  void dispose() {
    for (var c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(widget.dotCount, (index) {
        return ScaleTransition(
          scale: _animations[index],
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 3),
            width: widget.dotSize,
            height: widget.dotSize,
            decoration: BoxDecoration(
              color: widget.dotColor,
              shape: BoxShape.circle,
            ),
          ),
        );
      }),
    );
  }
}
