import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hooha/utils/constants/app_images.dart';
import '../../../utils/customTexts/my_sf_text.dart';

class HoroscopeScreen extends StatelessWidget {
  const HoroscopeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.sizeOf(context).height;
    var width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      body: Center(
        child: SizedBox(
          // color: Colors.amber,
          width: width * 0.9,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MySFText(
                text: 'Horoscope',
                fontWeight: FontWeight.bold,
                fontSize: height * 0.04,
                color: Colors.white,
              ),
              Center(
                child: SvgPicture.asset('assets/svgs/ic_logo_gemini.svg'),
              )
            ],
          ),
        ),
      ),
    );
  }
}
