import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_sizer.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';
import 'package:hooha/utils/customTexts/my_text.dart';

import '../../../../../data/datasources/local/user_prefrence.dart';
import '../../../../../routes/app_pages.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, String>> onboardingData = [
    {
      'image': 'assets/images/ob2.png',
      'title': 'Discover Your Cosmic Match',
      'description':
          'Dive into a universe of astrology and connection. Your perfect match is written in the stars.'
    },
    {
      'image': 'assets/images/ob.png',
      'title': 'Connect Over Shared Passion & Hobbies',
      'description':
          'Find matches who love what you love.'
    },
    {
      'image': 'assets/images/ob3.png',
      'title': 'Unlock Premium Benefits',
      'description':
          'Go Gold or Platinum - unlock more vibes, deeper connections & Surprise Boxes for your faves!.'
    },
  ];

  void _nextPage() {
    if (_currentPage < onboardingData.length - 1) {
      _pageController.nextPage(
          duration: Duration(milliseconds: 300), curve: Curves.easeInOut);
    } else {
      _goToHome();
    }
  }

  void _goToHome() async {
    final prefs = UserPreferences();
    // Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => HomeScreen()));
    await prefs.setIsFirstTimeFalse();
    context.push(AppRoutes.WELCOME_SCREEN);
  }

  @override
  Widget build(BuildContext context) {
    var mq = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            itemCount: onboardingData.length,
            onPageChanged: (index) {
              setState(() {
                _currentPage = index;
              });
            },
            itemBuilder: (context, index) {
              return Column(
                children: [
                  // Background Image Container with restricted height and Skip button
                  Stack(
                    children: [
                      // Image container with height restriction
                      Container(
                        height: MediaQuery.of(context).size.height *
                            0.7, // Set the height of the image to 70% of screen height
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(onboardingData[index]['image']!),
                            fit: BoxFit
                                .cover, // Use cover to make sure the image fills the container
                          ),
                        ),
                      ),
                      // Skip Button Positioned on top of the image

                      Positioned(
                        top: 40, // Adjust the top position for the button
                        right: 16, // Adjust the right position for the button
                        child: 
                        _currentPage == onboardingData.length - 1 ?
                         SizedBox.shrink() :  TextButton(
                          onPressed: _goToHome,
                          child: Text(
                            'Skip',
                            style: TextStyle(color: Colors.white, fontSize: 16),
                          ),
                        )
                      ),
                    ],
                  ),

                  // Content area for text and button below the image
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.black.withOpacity(0.2),
                            Colors.black.withOpacity(0.9)
                          ],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                      ),
                      padding:
                          EdgeInsets.symmetric(horizontal: 24, vertical: 40),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          MyMarkoOneText(
                            text: onboardingData[index]['title']!,
                            color: Colors.white,
                            fontSize: AppSizer.fontSize20,
                            fontWeight: FontWeight.w500,
                              textAlign: TextAlign.center
                          ),
                          SizedBox(height: 12),
                          MySFText(
                              text: onboardingData[index]['description']!,
                              color: Colors.white,
                              fontSize: AppSizer.fontSize14,
                              textAlign: TextAlign.center,),
                          SizedBox(height: 24),
                          Align(
                            alignment: Alignment.bottomRight,
                            child: InkWell(
                             onTap: _nextPage,
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  MySFText(
                                  text: _currentPage == onboardingData.length - 1
                                        ? "Get Started"
                                        : "Next",
                                        fontSize: AppSizer.fontSize20,
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.white,
                                  ),
                                  SizedBox(width: mq.width * .01,),
                                  Icon(Icons.arrow_forward_ios,color: AppColors.white,)
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
