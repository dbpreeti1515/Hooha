import 'package:flutter/material.dart';
import 'package:hooha/utils/constants/app_images.dart';

class ChatDetailScreen extends StatelessWidget {

  const ChatDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        onTap: () => Navigator.pop(context),
        child: Center(
          child: Image.asset(
            AppImages.dummyUI,
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),
        ),
      ),
    );
  }
}

