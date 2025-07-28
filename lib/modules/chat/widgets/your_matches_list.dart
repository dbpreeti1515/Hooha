import 'package:flutter/material.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';

import '../../home/controller/home_controller.dart';

class YourMatchesList extends StatelessWidget {
  final HomeController controller;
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
        itemCount: controller.users.length,
        separatorBuilder: (_, __) => SizedBox(width: width * 0.04),
        itemBuilder: (context, index) {
          final user = controller.users[index];
          return Column(
            children: [
              CircleAvatar(
                radius: width * 0.08,
                backgroundImage: AssetImage(user.image),
              ),
               SizedBox(height: height * 0.006),
              MySFText(
                text: user.name,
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
