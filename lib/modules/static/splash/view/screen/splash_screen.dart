import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/forDeployment/app_controller/app_status_controller.dart';
import 'package:hooha/routes/app_pages.dart';
import 'package:lottie/lottie.dart';
import 'package:video_player/video_player.dart';
import '../../../../../data/datasources/local/user_prefrence.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late VideoPlayerController _controller;

  final AppStatusController appStatusController =
      Get.put(AppStatusController(), permanent: true);

  // Animation Controllers for rotation and opacity
  late AnimationController _logoController;
  late AnimationController _largeTextController;
  late AnimationController _smallTextController;
  late bool _showSecondImage;
  late Animation<double> _logoRotation;
  late Animation<double> _logoOpacity;
  late Animation<double> _smallTextOpacity;

  @override
  void initState() {
    super.initState();
    _showSecondImage = false;
    _controller = VideoPlayerController.asset('assets/video/cosmos.mp4')
      ..initialize().then((_) {
        setState(() {});
        _controller.play();
        _controller.setLooping(true);
      });

    // Animation Controllers
    _logoController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 3),
    );

    _largeTextController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 1),
    );

    _smallTextController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 1),
    );

    Future.delayed(Duration(seconds: 2), () {
      setState(() {
        _showSecondImage = true; // After 2 seconds, show the second image
      });
    });

    // Animations
    _logoRotation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _logoController, curve: Curves.easeInOut),
    );
    _logoOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _logoController, curve: Curves.easeInOut),
    );

    _smallTextOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _smallTextController, curve: Curves.easeInOut),
    );

    // Start animation for the logo
    _logoController.forward().then((_) {
      // Start the animation for large text after the logo animation finishes
      _largeTextController
          .forward(); // Large text appears immediately after logo
      _smallTextController
          .forward(); // Small text and logo appear at the same time

      // After the logo animation completes, start the delay before changing large text
      Future.delayed(Duration(seconds: 2), () {
        if (mounted) {
          setState(() {
            // safe to update UI here
          });
        }
      });
    });

    Future.delayed(const Duration(milliseconds: 2000), () async {
      if (context.mounted) {
        final prefs = UserPreferences();
        bool isFirstTime = await prefs.getIsFirstTime();
        bool isWelcomeFirstTime = await prefs.getWelcomeIsFirstTime();

        print('---------------isFirstTime---$isFirstTime');
        print('---------------isWelcomeFirstTime---$isWelcomeFirstTime');

        if (appStatusController.appStatus.value?.data?.appStatus == true) {
          if (isWelcomeFirstTime) {
            context.go(AppRoutes.WELCOME_SCREEN);
          } else {
            bool isLoggedIn = await prefs.getIsLoggedIn();
            if (isLoggedIn) {
              context.go(AppRoutes.DASHBOARD_VIEW);
            } else {
              context.go(AppRoutes.SIGNIN_SCREEN);
            }
          }
        } else {
          if (isFirstTime) {
            context.go(AppRoutes.ONBOARDING_SCREEN);
          } else if (isWelcomeFirstTime) {
            context.go(AppRoutes.WELCOME_SCREEN);
          } else {
            bool isLoggedIn = await prefs.getIsLoggedIn();
            if (isLoggedIn) {
              context.go(AppRoutes.DASHBOARD_VIEW);
            } else {
              context.go(AppRoutes.SIGNIN_SCREEN);
            }
          }
        }
      }
    });
  }

  @override
  void dispose() {
    super.dispose();
    _controller.dispose();
    _logoController.dispose();
    _largeTextController.dispose();
    _smallTextController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Stack(
        children: [
          // Video background
          SizedBox(
            height: h,
            width: w,
            child: _controller.value.isInitialized
                ? FittedBox(
                    fit: BoxFit.cover,
                    child: SizedBox(
                      height: _controller.value.size.height,
                      width: _controller.value.size.width,
                      child: VideoPlayer(_controller),
                    ),
                  )
                : Container(),
          ),
          // Logo animation on top of the video
          Center(
            child: Lottie.asset(
              "assets/lottie/splash_animation.json",
              width: 170,
              height: 170,
            ),
          ),


          // Positioned(
          //   top: h * 0.3, // Adjust the top position as needed
          //   left: w * 0.33, // Adjust the left position as needed
          //   child: Lottie.asset("assets/lottie/splash_animation.json"),

          // AnimatedBuilder(
          //   animation: _logoController,
          //   builder: (context, child) {
          //     return Transform.translate(
          //       offset: Offset(0, 0), // Rotate the logo
          //       child: Opacity(
          //         opacity: _logoOpacity.value, // Fade in the logo
          //         child: child,
          //       ),
          //     );
          //   },
          //   child: Image.asset(
          //     'assets/images/logo.png', // Your logo path
          //     width: 150, // Adjust the size
          //     height: 150, // Adjust the size
          //   ),
          // ),
          // ),

          // --------

          // Second large text image (replaces the first one after 2 seconds)
          // Positioned(
          //   top: h * 0.5, // Adjust the top position as needed
          //   left: w * 0.2, // Adjust the left position as needed
          //   child: AnimatedBuilder(
          //     animation:
          //         _logoController, // This will animate when logo finishes
          //     builder: (context, child) {
          //       return Image.asset(
          //         _showSecondImage
          //             ? 'assets/images/hoohatext.png' // Second image after 2 seconds
          //             : 'assets/images/hoohatextnormal.png', // First image
          //         width: 250, // Adjust size
          //         height: 50, // Adjust size
          //       );
          //     },
          //   ),
          // ),

// --------

          // Small text animation (appears at the same time as the logo)
          // Positioned(
          //   top: h * 0.57, // Adjust the top position as needed
          //   left: w * 0.26, // Adjust the left position as needed
          //   child: AnimatedBuilder(
          //     animation: _smallTextController,
          //     builder: (context, child) {
          //       return Opacity(
          //         opacity: _smallTextOpacity.value, // Fade in the small text
          //         child: child,
          //       );
          //     },
          //     child: Image.asset(
          //       'assets/images/text.png', // Your small text image path
          //       width: 200, // Adjust size
          //       height: 30, // Adjust size
          //     ),
          //   ),
          // ),
        ],
      ),
      // },
    );
  }
}
