import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/routes/app_pages.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';

import '../../../utils/constants/app_images.dart';

class MysteryCard extends StatelessWidget {
  final double height;
  final double width;

  const MysteryCard({
    super.key,
    required this.height,
    required this.width,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        context.push(AppRoutes.SUBSCRIPTION_SCREEN, extra: {
          "origin": "profile",
        });
      },
      child: Container(
        height: height * 0.15,
        width: width * 0.4,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white70),
        ),
        child: Column(
          children: [
            SizedBox(height: height * 0.02),
            SvgPicture.asset(
              AppImages.mysteryStar,
              height: height * 0.04,
            ),
            SizedBox(height: height * 0.03),
            MySFText(
              text: "Unlock the Mystery",
              textAlign: TextAlign.center,
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: width * 0.035,
            ),
            SizedBox(height: height * 0.001),
            MySFText(
              text: "Curious who's been checking you out?",
              textAlign: TextAlign.center,
              color: Colors.white60,
              fontSize: width * 0.028,
            ),
            SizedBox(height: height * 0.03),
            Container(
              padding: const EdgeInsets.symmetric(vertical: 6),
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(6),
                image: DecorationImage(
                  image: AssetImage("assets/images/ic_mystery_button_bg.png"),
                  fit: BoxFit.cover,
                ),
              ),
              child: Center(
                child: MySFText(
                  text: "See now",
                  color: Colors.white,
                  fontSize: width * 0.032,
                  fontWeight: FontWeight.w500,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
