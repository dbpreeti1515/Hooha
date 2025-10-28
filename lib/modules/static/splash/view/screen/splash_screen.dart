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

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.asset('assets/video/cosmos.mp4')
      ..initialize().then((_) {
        if (mounted) {
          setState(() {});
        }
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

    // Start animations
    _logoController.forward();
    _largeTextController.forward();
    _smallTextController.forward();

    // New code

    Future.delayed(const Duration(milliseconds: 2000), () async {
      if (!context.mounted) return;

      final prefs = UserPreferences();

      final bool isFirstTime = await prefs.getIsFirstTime();
      final bool isWelcomeFirstTime = await prefs.getWelcomeIsFirstTime();
      final bool isLoggedIn = await prefs.getIsLoggedIn();

      final bool appStatus =
          appStatusController.appStatus.value?.data?.appStatus ?? false;

      print('isFirstTime: $isFirstTime');
      print('isWelcomeFirstTime: $isWelcomeFirstTime');
      print('isLoggedIn: $isLoggedIn');
      print('appStatus: $appStatus');
  
      // ✅ iOS flow
      if (appStatus) {
        if (isWelcomeFirstTime) {
          context.go(AppRoutes.WELCOME_SCREEN);
        } else if (isLoggedIn) {
          context.go(AppRoutes.DASHBOARD_VIEW);
        } else {
          context.go(AppRoutes.SIGNIN_SCREEN);
        }
      }
      // ✅ Android flow
      else {
        if (isFirstTime) {
          context.go(AppRoutes.ONBOARDING_SCREEN);
        } else if (isWelcomeFirstTime) {
          context.go(AppRoutes.WELCOME_SCREEN);
        } else if (isLoggedIn) {
          context.go(AppRoutes.DASHBOARD_VIEW);
        } else {
          context.go(AppRoutes.SIGNIN_SCREEN);
        }
      }
    });

// old code
    // Future.delayed(const Duration(milliseconds: 2000), () async {
    //   if (context.mounted) {
    //     final prefs = UserPreferences();
    //     bool isFirstTime = await prefs.getIsFirstTime();
    //     bool isWelcomeFirstTime = await prefs.getWelcomeIsFirstTime();

    //     print('---------------isFirstTime---$isFirstTime');
    //     print('---------------isWelcomeFirstTime---$isWelcomeFirstTime');

    //     if (appStatusController.appStatus.value?.data?.appStatus == true) {
    //       if (isWelcomeFirstTime) {
    //         context.go(AppRoutes.WELCOME_SCREEN);
    //       } else {
    //         bool isLoggedIn = await prefs.getIsLoggedIn();
    //         if (isLoggedIn) {
    //           context.go(AppRoutes.DASHBOARD_VIEW);
    //         } else {
    //           context.go(AppRoutes.SIGNIN_SCREEN);
    //         }
    //       }
    //     } else {
    //       if (isFirstTime) {
    //         context.go(AppRoutes.ONBOARDING_SCREEN);
    //       } else if (isWelcomeFirstTime) {
    //         context.go(AppRoutes.WELCOME_SCREEN);
    //       } else {
    //         bool isLoggedIn = await prefs.getIsLoggedIn();
    //         if (isLoggedIn) {
    //           context.go(AppRoutes.DASHBOARD_VIEW);
    //         } else {
    //           context.go(AppRoutes.SIGNIN_SCREEN);
    //         }
    //       }
    //     }
    //   }
    // });
  }

  @override
  void dispose() {
    // Stop and dispose video controller
    _controller.pause();
    _controller.dispose();

    // Stop and dispose animation controllers
    _logoController.stop();
    _logoController.dispose();
    _largeTextController.stop();
    _largeTextController.dispose();
    _smallTextController.stop();
    _smallTextController.dispose();

    // Call super.dispose() at the end
    super.dispose();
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


