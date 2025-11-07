import 'dart:math' as math; 
import 'package:flutter/material.dart';
import 'package:hooha/modules/chat/widgets/dot_widget.dart'; 
import 'package:hooha/utils/customTexts/my_sf_text.dart';

class TypingUserAnimation extends StatefulWidget {
  final double width;
  final double height;
  final String imageUrl;
  const TypingUserAnimation({
    super.key,
    required this.width,
    required this.height,
    required this.imageUrl,
  });

  @override
  State<TypingUserAnimation> createState() => TypingUserAnimationState();
}

class TypingUserAnimationState extends State<TypingUserAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            double offsetY = 10 * math.sin(_controller.value * 2 * math.pi);
            return Transform.translate(
              offset: Offset(0, offsetY),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Text(
                    "💬",
                    style: TextStyle(fontSize: widget.width * 0.18),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 9.0, left: 1.0),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        // color: Colors.white.withOpacity(0.85),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          DotWidget(),
                          SizedBox(width: 4),
                          DotWidget(delay: 0.2),
                          SizedBox(width: 4),
                          DotWidget(delay: 0.4),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
        SizedBox(height: widget.height * 0.02),
        TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: 1),
          duration: const Duration(milliseconds: 900),
          curve: Curves.easeInOut,
          builder: (context, value, child) {
            return Opacity(
              opacity: value,
              child: MySFText(
                text: "No messages yet.\nStart the conversation!",
                color: Colors.white,
                fontSize: widget.width * 0.04,
                fontWeight: FontWeight.w400,
                textAlign: TextAlign.center,
              ),
            );
          },
        ),
      ],
    );
  }
}
