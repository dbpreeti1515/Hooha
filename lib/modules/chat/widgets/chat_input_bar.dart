import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../utils/constants/app_images.dart';

class ChatInputBar extends StatelessWidget {
  final double height;
  final double width;

  const ChatInputBar({super.key, required this.height, required this.width});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: width * 0.04, vertical: 12),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.06),
          ),
          child: Row(
            children: [
              SvgPicture.asset(AppImages.emojiIcon, height: 22),
              const SizedBox(width: 12),
              Expanded(
                child: TextField(
                  style:
                      TextStyle(color: Colors.white, fontSize: width * 0.035),
                  decoration: InputDecoration(
                    hintText: 'Start typing...',
                    hintStyle: TextStyle(color: Colors.white60),
                    border: InputBorder.none,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              SvgPicture.asset(AppImages.giftChat, height: 22),
              const SizedBox(width: 12),
              SvgPicture.asset(AppImages.sendMessageIcon, height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
