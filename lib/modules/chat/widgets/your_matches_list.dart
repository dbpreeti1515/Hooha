import 'package:flutter/material.dart';
import 'package:hooha/modules/chat/controller/chat_controller.dart';
import 'package:hooha/utils/constants/app_images.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';

import '../../home/controller/home_controller.dart';

class YourMatchesList extends StatelessWidget {
  final ChatController controller;
  final double height;
  final double width;

  const YourMatchesList({
    super.key,
    required this.controller,
    required this.height,
    required this.width,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height * 0.12,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: controller.matchedProfiles.value!.matches!.length,
        separatorBuilder: (_, __) => SizedBox(width: width * 0.04),
        itemBuilder: (context, index) {
          final user = controller.matchedProfiles.value!.matches![index];
          return Column(
            children: [
              CircleAvatar(
                radius: width * 0.08,
                backgroundImage: NetworkImage(user.image ?? 'https://images.unsplash.com/photo-1754811344841-cc66b5a26eb1?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxmZWF0dXJlZC1waG90b3MtZmVlZHwyfHx8ZW58MHx8fHx8'),
              ),
               SizedBox(height: height * 0.006),
              MySFText(
                text: user.name ?? '',
                color: Colors.white,
                fontSize: width * 0.03,
                fontWeight: FontWeight.w500,
              ),
            ],
          );
        },
      ),
    );
  }
}
