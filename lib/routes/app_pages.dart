import 'dart:io';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/modules/auth/view/screen/verify_forgot_otp.dart';
import 'package:hooha/modules/auth/view/screen/create_password_screen.dart';
import 'package:hooha/modules/auth/view/screen/email_verification.dart';
import 'package:hooha/modules/auth/view/screen/password_changed_screen.dart';
import 'package:hooha/modules/auth/view/screen/reset_password_screen.dart';
import 'package:hooha/modules/auth/view/screen/signin_screen.dart';
import 'package:hooha/modules/auth/view/screen/signup_screen.dart';
import 'package:hooha/modules/chat/view/chat_detail_screen.dart';
import 'package:hooha/modules/dashboard/views/dashboard_view.dart';
import 'package:hooha/modules/home/view/user_detail_screen.dart';
// import 'package:hooha/modules/home/view/testing.dart'; 
import 'package:hooha/modules/horoscope/view/chat_bot_screen.dart';
import 'package:hooha/modules/profile/view/screens/privacy_policy_screen.dart';
import 'package:hooha/modules/profile/view/screens/setting_screen.dart';
import 'package:hooha/modules/profile/view/screens/update_images_screen.dart';
import 'package:hooha/modules/profile/view/screens/update_job_screen.dart';
import 'package:hooha/modules/profile/view/screens/update_personal_details_screen.dart';
import 'package:hooha/modules/registrations/view/screen/bio_ed_job_screen.dart';
import 'package:hooha/modules/registrations/view/screen/hobbies_screen.dart';
import 'package:hooha/modules/registrations/view/screen/image_enhance_screen.dart';
import 'package:hooha/modules/registrations/view/screen/profile_details_screen.dart';
import 'package:hooha/modules/registrations/view/screen/subscription_screen.dart';
import 'package:hooha/modules/profile/view/screens/update_gender_screen.dart';
import 'package:hooha/modules/registrations/view/screen/upload_photos_screen.dart';
import 'package:hooha/modules/static/splash/view/screen/splash_screen.dart';
import 'package:hooha/modules/registrations/view/screen/verrif_web_view.dart';
import 'package:hooha/modules/static/welcome_screen/view/welcome_screen.dart';
import 'package:hooha/modules/inapp_purchase/widgets/payment_success_screen.dart';
import '../modules/auth/view/screen/forget_password_screen.dart';
import '../modules/chat/models/matched_user_model.dart';
import '../modules/notification/view/notification_screen.dart';
import '../modules/profile/view/screens/notification_setting_screen.dart';
import '../modules/profile/view/screens/profile_settings_screen.dart';
import '../modules/profile/view/screens/update_bio_screen.dart';
import '../modules/profile/view/screens/update_education_screen.dart';
import '../modules/profile/view/screens/update_hobbies_screen.dart';
import '../modules/registrations/view/screen/dob_screen.dart';
import '../modules/registrations/view/screen/looking_for_partner.dart';
import '../modules/static/onboarding/view/screen/onboarding.dart';
part 'app_routes.dart';

final GlobalKey<NavigatorState> goRouterNavigatorKey =
    GlobalKey<NavigatorState>();

class AppGoRouter {
  static final GlobalKey<NavigatorState> navigatorKey = goRouterNavigatorKey;
  static GoRouter router = GoRouter(
    navigatorKey: goRouterNavigatorKey,
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.ONBOARDING_SCREEN,
        builder: (context, state) => OnboardingScreen(),
      ),
      GoRoute(
        path: AppRoutes.WELCOME_SCREEN,
        builder: (context, state) => WelcomeScreenView(),
      ),
      GoRoute(
        path: AppRoutes.SIGNIN_SCREEN,
        builder: (context, state) => SignInScreen(),
      ),
      GoRoute(
        path: AppRoutes.SIGNUP_SCREEN,
        // builder: (context, state) => SignUpScreen(),
        builder: (context, state) {
          final data = state.extra as Map<String, dynamic>?;
          final email = data?["email"] ?? "";
          return SignUpScreen(email: email);
        },
      ),
      GoRoute(
        path: AppRoutes.CREATE_PASSWORD_SCREEN,
        builder: (context, state) => CreatePasswordScreen(),
      ),
      GoRoute(
        path: AppRoutes.FORGET_PASSWORD_SCREEN,
        builder: (context, state) {
          final data = state.extra as Map<String, dynamic>?;
          final email = data?["email"] ?? "";
          return ForgetPasswordScreen(email: email);
        },
      ),

      GoRoute(
        path: AppRoutes.veriffWebViewScreen,
        builder: (context, state) {
          final data = state.extra as Map<String, dynamic>?;
          final sessionUrl = data?["sessionUrl"] ?? "";
          return VeriffWebViewScreen(sessionUrl: sessionUrl);
        },
      ),
      GoRoute(
        path: AppRoutes.RESET_PASSWORD_SCREEN,
        builder: (context, state) => ResetPasswordScreen(),
      ),
      GoRoute(
        path: AppRoutes.PASSWORD_CHANGED_SCREEN,
        builder: (context, state) => PasswordChangedScreen(),
      ),
      GoRoute(
        path: AppRoutes.DOB_SCREEN,
        builder: (context, state) => DateOfBirthScreen(),
      ),
      GoRoute(
        path: AppRoutes.PERSONAL_DETAIL_SCREEN,
        builder: (context, state) => PersonalDetailsScreen(),
      ),
      GoRoute(
        path: AppRoutes.BIO_ED_JOB_SCREEN,
        builder: (context, state) => BioEdJobScreen(),
      ),
      GoRoute(
        path: AppRoutes.verifyForgetOtp,
        builder: (context, state) {
          final email = state.extra as String;
          return VerifyForgotOtp(email: email);
        },
      ),
      GoRoute(
        path: AppRoutes.emailVerificationScreen,
        builder: (context, state) {
          final email = state.extra as String;
          return EmailVerificationScreen(email: email);
        },
      ),
      GoRoute(
        path: AppRoutes.LOOKING_FOR_PARTNER,
        builder: (context, state) => LookingForPartner(),
      ),
      GoRoute(
        path: AppRoutes.UPLOAD_PHOTOS_SCREEN,
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>;
          final originBack = extra['originBack'] as String;
          return UploadPhotosScreen(originBack: originBack);
        },
      ),
      GoRoute(
        path: AppRoutes.IMAGE_ENHANCE_SCREEN,
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>;
          final initialImage = extra['initialImage'] as File;
          final imageIndex = extra['imageIndex'] as int;
          return ImageEnhanceScreen(
            initialImage: initialImage,
            imageIndex: imageIndex,
          );
        },
      ),
      GoRoute(
        path: AppRoutes.HOBBIES_SCREEN,
        builder: (context, state) => HobbiesScreen(),
      ),
      GoRoute(
        path: AppRoutes.SUBSCRIPTION_SCREEN,
        builder: (context, state) { 
          final extra = state.extra as Map<String, dynamic>;
          final origin = extra['origin'] as String;
          return SubscriptionScreen(origin: origin);
        },
      ),
      // GoRoute(
      //     path: AppRoutes.CHECKOUT_SCREEN,
      //     builder: (context, state) {
      //       final extra = state.extra as Map<String, dynamic>;
      //       final planName = extra['planName'] as String;
      //       final price = extra['price'] as double;
      //       final duration = extra['duration'] as int;
      //       final planId = extra['planId'] as String;
      //       final origin = extra['origin'] as String;
      //       return CheckoutScreen(
      //         planName: planName,
      //         price: price,
      //         duration: duration,
      //         planId: planId,
      //         origin: origin,
      //       );
      //     }),
      GoRoute(
          path: AppRoutes.PAYMENT_SUCCESS_SCREEN,
          builder: (context, state) {
            final extra = state.extra as Map<String, dynamic>;
            final payment = extra['payment'] as double;
            final plan = extra['plan'] as String;
            final origin = extra['origin'] as String;
            return PaymentSuccessScreen(
              payment: payment,
              plan: plan,
              origin: origin,
            );
          }),
      GoRoute(
        path: AppRoutes.DASHBOARD_VIEW,
        builder: (context, state) {
          // Extract preferredIndex from query parameters if available
          final preferredIndex = state.uri.queryParameters['preferredIndex'];
          return DashboardView(
            preferredIndex:
                preferredIndex != null ? int.tryParse(preferredIndex) : 0,
          );
        },
      ),
      GoRoute(
        path: AppRoutes.PROFILE_DETAILS_SCREEN,
        builder: (context, state) => ProfileSettingScreen(),
      ),
      GoRoute(
        path: AppRoutes.UPDATE_HOBBIES_SCREEN,
        builder: (context, state) => HobbiesUpdateScreen(),
      ),
      GoRoute(
        path: AppRoutes.UPDATE_BIO_SCREEN,
        builder: (context, state) => UpdateBioScreen(),
      ),
      GoRoute(
        path: AppRoutes.UPDATE__GENDER_SCREEN,
        builder: (context, state) => UpdateGenderScreen(),
      ),
      GoRoute(
        path: AppRoutes.UPDATE_EDUCATION_SCREEN,
        builder: (context, state) => UpdateEducationScreen(),
      ),
      GoRoute(
        path: AppRoutes.UPDATE_PROFILE_DETAILS_SCREEN,
        builder: (context, state) => UpdatePersonalDetailScreen(),
      ),
      GoRoute(
        path: AppRoutes.UPDATE_JOB_SCREEN,
        builder: (context, state) => UpdateJobScreen(),
      ),
      // GoRoute(
      //   path: AppRoutes.UPDATE_DOB_SCREEN,
      //   builder: (context, state) => UpdateDobScreen(),
      // ),
      GoRoute(
        path: AppRoutes.NOTIFICATION_SETTTING_SCREEN,
        builder: (context, state) => NotificationSettingScreen(),
      ),
      GoRoute(
        path: AppRoutes.SETTING_SCREEN,
        builder: (context, state) => SettingsScreen(),
      ),
      GoRoute(
        path: AppRoutes.PRIVACY_POLICY_SCREEN,
        builder: (context, state) {
          final pageType = state.extra as String? ?? "Privacy Policy";
          return PrivacyPolicyScreen(pageType: pageType);
        },
      ),
      GoRoute(
        path: AppRoutes.updateImagesScreen,
        builder: (context, state) => UpdateImagesScreen(),
      ),
      GoRoute(
        path: AppRoutes.updatePersonalDetail,
        builder: (context, state) => UpdatePersonalDetailScreen(),
      ),
      GoRoute(
        path: AppRoutes.CHAT_DETAIL_SCREEN,
        builder: (context, state) {
          final userInfo = state.extra as UserInfoModel;
          return ChatDetailScreen(userInfo: userInfo);
        },
      ),
      GoRoute(
        path: AppRoutes.USER_DETAIL_SCREEN,
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>;
          final userId = extra['userId'] as String;
          final origin = extra['origin'] as String;
          return UserDetailScreen(
            userId: userId,
            origin: origin,
          );
        },
      ),
      GoRoute(
        path: AppRoutes.NOTIFICATION_SCREEN,
        builder: (context, state) => NotificationScreen(),
      ),
      GoRoute(
        path: AppRoutes.chatBotScreen,
        builder: (context, state) => ChatBotScreen(),
      ),
    ],
  );

// class AppGoRouter {
//   static GoRouter router = GoRouter(
//     // navigatorKey: navigatorKey,
//     routes: [
//       _createRoute('/', SplashScreen()),

//       _createRoute(AppRoutes.ONBOARDING_SCREEN, OnboardingScreen()),
//       _createRoute(AppRoutes.SIGNIN_SCREEN, SignInScreen()),
//       _createRoute(AppRoutes.SIGNUP_SCREEN, SignUpScreen()),
//       _createRoute(AppRoutes.CREATE_PASSWORD_SCREEN, CreatePasswordScreen()),
//       _createRoute(AppRoutes.FORGET_PASSWORD_SCREEN, ForgetPasswordScreen()),
//       _createRoute(AppRoutes.RESET_PASSWORD_SCREEN, ResetPasswordScreen()),
//       _createRoute(AppRoutes.PASSWORD_CHANGED_SCREEN, PasswordChangedScreen()),
//       _createRoute(AppRoutes.DOB_SCREEN, DateOfBirthScreen()),
//       _createRoute(AppRoutes.PERSONAL_DETAIL_SCREEN, PersonalDetailsScreen()),
//       GoRoute(
//         path: AppRoutes.CONFIRM_EMAIL_SCREEN,
//         builder: (context, state) {
//           // Retrieve the user data from the `extra` parameter
//           final email = state.extra as String;
//           return ConfirmEmailScreen(email: email);
//         },
//       ),
//       _createRoute(AppRoutes.PERSONAL_DETAIL_SCREEN, PersonalDetailsScreen()),
//       _createRoute(AppRoutes.LOOKING_FOR_PARTNER, LookingForPartner()),
//       _createRoute(AppRoutes.UPLOAD_PHOTOS_SCREEN, UploadPhotosScreen()),
//       _createRoute(AppRoutes.HOBBIES_SCREEN, HobbiesScreen()),
//       _createRoute(AppRoutes.SUBSCRIPTION_SCREEN, SubscriptionScreen()),

//       GoRoute(
//         path: AppRoutes.DASHBOARD_VIEW,
//         builder: (context, state) {
//           return DashboardView();
//         },
//       ),

//       _createRoute(AppRoutes.PROFILE_DETAILS_SCREEN, ProfileSettingScreen()),
//       _createRoute(AppRoutes.UPDATE_HOBBIES_SCREEN, HobbiesUpdateScreen()),
//       _createRoute(AppRoutes.UPDATE_BIO_SCREEN, UpdateBioScreen()),
//       _createRoute(AppRoutes.UPDATE__GENDER_SCREEN, UpdateGenderScreen()),
//       _createRoute(AppRoutes.UPDATE_EDUCATION_SCREEN, UpdateEducationScreen()),
//       _createRoute(AppRoutes.UPDATE_PROFILE_DETAILS_SCREEN,
//           UpdatePersonalDetailScreen()),
//       _createRoute(AppRoutes.UPDATE_JOB_SCREEN, UpdateJobScreen()),
//       _createRoute(AppRoutes.UPDATE_DOB_SCREEN, UpdateDobScreen()),
//       _createRoute(
//           AppRoutes.NOTIFICATION_SETTTING_SCREEN, NotificationSettingScreen()),
//       _createRoute(AppRoutes.SETTING_SCREEN, SettingsScreen()),
//       _createRoute(AppRoutes.TESTING_SCREEN, TestingScreen()),
//       _createRoute(AppRoutes.PRIVACY_POLICY_SCREEN, PrivacyPolicyScreen()),
//       _createRoute(AppRoutes.updateImagesScreen, UpdateImagesScreen()),
//       _createRoute(
//           AppRoutes.updatePersonalDetail, UpdatePersonalDetailScreen()),

//       //_createRoute(AppRoutes.CHAT_DETAIL_SCREEN, ChatDetailScreen()),
//       GoRoute(
//         name: AppRoutes.CHAT_DETAIL_SCREEN, // 👈 add this
//         path: '/chat_detail_screen', // 👈 keep path with slash
//         builder: (context, state) {
//           final userInfo = state.extra as UserInfoModel;
//           return ChatDetailScreen(userInfo: userInfo);
//         },
//       ),

//       GoRoute(
//         path: AppRoutes.USER_DETAIL_SCREEN,
//         builder: (context, state) {
//           final extra = state.extra as Map<String, dynamic>;
//           final userId = extra['userId'] as String;
//           final origin = extra['origin'] as String;
//           return UserDetailScreen(
//             userId: userId,
//             origin: origin,
//           );
//         },
//       ),

//       _createRoute(AppRoutes.NOTIFICATION_SCREEN, NotificationScreen()),
//     ],
//   );
}

// GoRoute(
//   path: AppRoutes.introductionScreen,
//   pageBuilder: (context, state) {
//     final id = state.extra as String;
//     return _buildTransitionPage(
//       context,
//       state,
//       IntroductionScreen(id: id),
//     );
//   },
// ),

// GoRoute(
//   path: AppRoutes.NON_APPROVE_FOOD_SCREEN,
//   pageBuilder: (context, state) {
//     final extra = state.extra as Map<String, dynamic>? ?? {};
//     final id = extra['id'] as String? ?? 'Unknown ID'; // Retrieve the id
//     return _buildTransitionPage(
//       context,
//       state,
//       NonApproveFoodScreen(id: id), // Pass the id to DiscoverMoreScreen
//     );
//   },
// ),
// _createRoute(AppRoutes.NON_APPROVE_FOOD_SCREEN, const NonApproveFoodScreen()),
