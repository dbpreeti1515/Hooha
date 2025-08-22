import 'package:flutter/material.dart';

import 'package:go_router/go_router.dart';
import 'package:hooha/modules/auth/view/screen/confirm_email_screen.dart';
import 'package:hooha/modules/auth/view/screen/create_password_screen.dart';
import 'package:hooha/modules/auth/view/screen/password_changed_screen.dart';
import 'package:hooha/modules/auth/view/screen/reset_password_screen.dart';
import 'package:hooha/modules/auth/view/screen/signin_screen.dart';
import 'package:hooha/modules/auth/view/screen/signup_screen.dart';
import 'package:hooha/modules/chat/view/chat_detail_screen.dart';
import 'package:hooha/modules/dashboard/views/dashboard_view.dart';
import 'package:hooha/modules/home/view/user_detail_screen.dart';
import 'package:hooha/modules/profile/view/screens/privacy_policy_screen.dart';
import 'package:hooha/modules/profile/view/screens/setting_screen.dart';
import 'package:hooha/modules/profile/view/screens/update_dob_screen.dart';
import 'package:hooha/modules/profile/view/screens/update_images_screen.dart';
import 'package:hooha/modules/profile/view/screens/update_job_screen.dart';
import 'package:hooha/modules/profile/view/screens/update_personal_details_screen.dart';
import 'package:hooha/modules/registrations/view/screen/bio_ed_job_screen.dart';
import 'package:hooha/modules/registrations/view/screen/hobbies_screen.dart';
import 'package:hooha/modules/registrations/view/screen/profile_details_screen.dart';
import 'package:hooha/modules/registrations/view/screen/subscription_screen.dart';
import 'package:hooha/modules/profile/view/screens/update_gender_screen.dart';
import 'package:hooha/modules/registrations/view/screen/upload_photos_screen.dart';
import 'package:hooha/modules/testing_screen.dart';

import '../modules/auth/view/screen/forget_password_screen.dart';
import '../modules/home/model/dummy_user.dart';
import '../modules/notification/view/notification_screen.dart';
import '../modules/profile/view/screens/notification_setting_screen.dart';
import '../modules/profile/view/screens/profile_settings_screen.dart';
import '../modules/profile/view/screens/update_bio_screen.dart';
import '../modules/profile/view/screens/update_education_screen.dart';
import '../modules/profile/view/screens/update_hobbies_screen.dart';
import '../modules/registrations/view/screen/dob_screen.dart';
import '../modules/registrations/view/screen/looking_for_partner.dart';
import '../modules/static/onboarding/view/screen/onboarding.dart';
import '../modules/static/onboarding/view/screen/splash_screen.dart';
part 'app_routes.dart';

class AppGoRouter {
  static GoRouter router = GoRouter(
    // navigatorKey: navigatorKey,
    routes: [
      // _createRoute('/', SplashScreen()),
      // _createRoute('/', TestingScreen()),
      _createRoute('/', DashboardView()),
      // _createRoute('/', DateOfBirthScreen()),
      // _createRoute('/', UploadPhotosScreen()),

      // _createRoute('/', SubscriptionScreen()),

      _createRoute(AppRoutes.ONBOARDING_SCREEN, OnboardingScreen()),
      _createRoute(AppRoutes.SIGNIN_SCREEN, SignInScreen()),
      _createRoute(AppRoutes.SIGNUP_SCREEN, SignUpScreen()),

      _createRoute(AppRoutes.CREATE_PASSWORD_SCREEN, CreatePasswordScreen()),
      _createRoute(AppRoutes.FORGET_PASSWORD_SCREEN, ForgetPasswordScreen()),
      _createRoute(AppRoutes.RESET_PASSWORD_SCREEN, ResetPasswordScreen()),
      _createRoute(AppRoutes.CONFIRM_EMAIL_SCREEN, ConfirmEmailScreen()),
      _createRoute(AppRoutes.PASSWORD_CHANGED_SCREEN, PasswordChangedScreen()),
      _createRoute(AppRoutes.DOB_SCREEN, DateOfBirthScreen()),
      // _createRoute(AppRoutes.PERSONAL_DETAIL_SCREEN, PersonalDetailsScreen()),
      _createRoute(AppRoutes.BIO_ED_JOB_SCREEN, BioEdJobScreen()),

      _createRoute(AppRoutes.CREATE_PASSWORD_SCREEN, CreatePasswordScreen()),
      _createRoute(AppRoutes.FORGET_PASSWORD_SCREEN, ForgetPasswordScreen()),
      _createRoute(AppRoutes.RESET_PASSWORD_SCREEN, ResetPasswordScreen()),
      _createRoute(AppRoutes.CONFIRM_EMAIL_SCREEN, ConfirmEmailScreen()),
      _createRoute(AppRoutes.PASSWORD_CHANGED_SCREEN, PasswordChangedScreen()),
      _createRoute(AppRoutes.DOB_SCREEN, DateOfBirthScreen()),
      _createRoute(AppRoutes.PERSONAL_DETAIL_SCREEN, PersonalDetailsScreen()),
      // _createRoute(AppRoutes.BIO_ED_JOB_SCREEN, BioEdJobScreen()),
      _createRoute(AppRoutes.LOOKING_FOR_PARTNER, LookingForPartner()),
      _createRoute(AppRoutes.UPLOAD_PHOTOS_SCREEN, UploadPhotosScreen()),
      _createRoute(AppRoutes.HOBBIES_SCREEN, HobbiesScreen()),
      _createRoute(AppRoutes.SUBSCRIPTION_SCREEN, SubscriptionScreen()),
      _createRoute(AppRoutes.PROFILE_DETAILS_SCREEN, ProfileSettingScreen()),
      _createRoute(AppRoutes.UPDATE_HOBBIES_SCREEN, HobbiesUpdateScreen()),
      _createRoute(AppRoutes.UPDATE_BIO_SCREEN, UpdateBioScreen()),
      _createRoute(AppRoutes.UPDATE__GENDER_SCREEN, UpdateGenderScreen()),
      _createRoute(AppRoutes.UPDATE_EDUCATION_SCREEN, UpdateEducationScreen()),
      _createRoute(AppRoutes.UPDATE_PROFILE_DETAILS_SCREEN,
          UpdatePersonalDetailScreen()),

      // _createRoute(AppRoutes.PROFILE_DETAILS_SCREEN, ProfileSettingScreen()),
      // GoRoute(
      //   path: AppRoutes.PROFILE_DETAILS_SCREEN,
      //   builder: (context, state) {
      //     return ProfileSettingScreen();
      //   },
      // ),
      _createRoute(AppRoutes.UPDATE_JOB_SCREEN, UpdateJobScreen()),
      _createRoute(AppRoutes.UPDATE_DOB_SCREEN, UpdateDobScreen()),
      _createRoute(
          AppRoutes.NOTIFICATION_SETTTING_SCREEN, NotificationSettingScreen()),
      _createRoute(AppRoutes.SETTING_SCREEN, SettingsScreen()),
      _createRoute(AppRoutes.TESTING_SCREEN, TestingScreen()),
      _createRoute(AppRoutes.PRIVACY_POLICY_SCREEN, PrivacyPolicyScreen()),
      _createRoute(AppRoutes.updateImagesScreen, UpdateImagesScreen()),
      _createRoute(
          AppRoutes.updatePersonalDetail, UpdatePersonalDetailScreen()),

      // _createRoute(AppRoutes., SignInScreen()),

      //  GoRoute(
      //   path: AppRoutes.MAINTENANCE_DETAIL_SCREEN,
      //   builder: (context, state) {
      //     final extra =
      //         state.extra as Map<String, dynamic>?; // Cast and check for null
      //
      //     final maintenanceId = extra?['isApproved'] as String? ?? 'Unknown Maintenance';
      //     final notes = extra?['notes'] as String? ?? 'Unknown Notes';
      //     final date = extra?['date'] as String? ?? 'Unknown Date';
      //     final location = extra?['location'] as String? ?? 'Unknown Location';
      //     final technician = extra?['technician'] as String? ?? 'Unknown Technician';
      //     final status = extra?['status'] as String? ?? 'Pending Request';
      //
      //     return MaintenanceDetailScreen(maintenanceId: maintenanceId, notes: notes, date: date, location: location, technician: technician, status : status);
      //   },
      // ),

      /// # Tushar
      // _createRoute(AppRoutes.DASHBOARD_VIEW, DashboardView()),
      GoRoute(
        path: AppRoutes.DASHBOARD_VIEW,
        builder: (context, state) {
          return DashboardView();
        },
      ),
      // ShellRoute(
      //   builder: (context, state, child) {
      //     return DashboardView(child: child); // includes AppBar, BottomNav
      //   },
      //   routes: [
      //     _createRoute(AppRoutes.HOME_SCREEN, HomeScreen()),
      //     _createRoute(AppRoutes.LIKED_BY_SCREEN, LikedByScreen()),
      //     _createRoute(AppRoutes.HOROSCOPE_SCREEN, HoroscopeScreen()),
      //     _createRoute(AppRoutes.CHAT_SCREEN, ChatScreen()),
      //     _createRoute(AppRoutes.PROFILE_SCREEN, ProfileScreen()),
      //   ],
      // ),
      _createRoute(AppRoutes.CHAT_DETAIL_SCREEN, ChatDetailScreen()),
      GoRoute(
        path: AppRoutes.USER_DETAIL_SCREEN,
        builder: (context, state) {
          // Retrieve the user data from the `extra` parameter
          final user = state.extra as Map<String, dynamic>;

          // Convert the Map to MatchedUser
          final matchedUser = MatchedUser.fromJson(user);

          return UserDetailScreen(user: matchedUser); // Pass the user data
        },
      ),
      _createRoute(AppRoutes.NOTIFICATION_SCREEN, NotificationScreen()),
    ],
  );
  static GoRoute _createRoute(String path, Widget child) {
    return GoRoute(
      path: path,
      pageBuilder: (context, state) =>
          _buildTransitionPage(context, state, child),
    );
  }

  static Page _buildTransitionPage(
      BuildContext context, GoRouterState state, Widget child) {
    return CustomTransitionPage(
      key: state.pageKey,
      child: child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(
          opacity: animation,
          child: child,
        );
      },
    );
  }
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

// class AppGoRouter {
//   static GoRouter router = GoRouter(
//     routes: [
//       GoRoute(
//         // name: "splash",
//         path: '/',
//         builder: (context, state) => SplashScreenView(),
//       ),
//       GoRoute(
//         path: AppRoutes.ONBORDING_SCREEN,
//         builder: (context, state) => OnboardingScreenView(),
//       ),
//       GoRoute(
//         path: AppRoutes.LOGIN_SCREEN,
//         builder: (context, state) => LoginScreenView(),
//       ),
//       GoRoute(
//         path: AppRoutes.BOTTOM_NAVIGATION_BAR,
//         builder: (context, state) => BottomNavigationBarView(),
//       ),
//       GoRoute(
//         path: AppRoutes.FORGOT_PASSWORD_SCREEN,
//         builder: (context, state) => ForgotPasswordScreenView(),
//       ),
//
//       // -- Fitness
//
//       GoRoute(
//         // name: "splash",
//         path: AppRoutes.NUTRITION_PROGRAM_SCREEN,
//         builder: (context, state) => NutritionProgramScreen(),
//       ),
//
//       GoRoute(
//         // name: "splash",
//         path: AppRoutes.APPROVE_FOOD_SCREEN,
//         builder: (context, state) => ApproveFoodScreen(),
//       ),
//       GoRoute(
//         // name: "splash",
//         path: AppRoutes.NON_APPROVE_FOOD_SCREEN,
//         builder: (context, state) => NonApproveFoodScreen(),
//       ),
//       GoRoute(
//         path: AppRoutes.FOOD_DETAIL_SCREEN,
//         builder: (context, state) {
//           final extra =
//               state.extra as Map<String, dynamic>?; // Cast and check for null
//
//           final isApproved = extra?['isApproved'] as bool? ?? true;
//           final id = extra?['id'] as String? ?? 'Unknown ID';
//
//           return FoodDetailScreen(
//             isApproved: isApproved,
//             id: id,
//           );
//         },
//       ),
//       GoRoute(
//         path: AppRoutes.DIET_MEAL_PLAN_RECIPES_SCREEN,
//         builder: (context, state) => DietMealPlanAndRecipesScreen(),
//
//       ),
//       GoRoute(
//         path: AppRoutes.WEAK_DIET_MEAL_PLAN_SCREEN,
//         builder: (context, state) => WeakDietMealPlanScreen(),
//       ),
//       GoRoute(
//         path: AppRoutes.DAY_DIET_MEAL_PLAN_SCREEN,
//         builder: (context, state) => DayDietMealPlanScreen(),
//       ),
//       GoRoute(
//         path: AppRoutes.FOOD_LIST_PLAN_SCREEN,
//         builder: (context, state) => FoodListPlanScreen(),
//       ),
//       GoRoute(
//         path: AppRoutes.FOOD_RECIPES_DETAIL_SCREEN,
//         builder: (context, state) => FoodRecipesDetailScreen(),
//       ),
//
//       GoRoute(
//         path: AppRoutes.CHANGE_PASSWORD_SCREEN,
//         builder: (context, state) => ChangePasswordScreen(),
//       ),
//       GoRoute(
//         path: AppRoutes.NOTIFICATION_SETTING_SCREEN,
//         builder: (context, state) => NotificationSettingScreen(),
//       ),
//       GoRoute(
//         path: AppRoutes.HELP_AND_SUPPORT_SCREEN,
//         builder: (context, state) => HelpAndSupportScreen(),
//       ),
//       GoRoute(
//         path: AppRoutes.FAQ_SCREEN,
//         builder: (context, state) => FaqScreen(),
//       ),
//       GoRoute(
//         path: AppRoutes.PRIVACY_POLICY_SCREEN,
//         builder: (context, state) => PrivacyPolicyScreen(),
//       ),
//       GoRoute(
//         path: AppRoutes.TERMS_AND_CONDITION_SCREEN,
//         builder: (context, state) => TermsAndConditionScreen(),
//       ),
//       GoRoute(
//         path: AppRoutes.DISCOVER_MORE_SCREEN,
//         builder: (context, state) => DiscoverMoreScreen(),
//       ),
//       // -- FITNESS Screens
//
//       GoRoute(
//         path: AppRoutes.fitnessCategoriesScreen,
//         builder: (context, state) => const FitnessCategoriesScreen(),
//       ),
//       GoRoute(
//         path: AppRoutes.fitnessCategoryScreen,
//         builder: (context, state) => const FitnessCategoryScreen(),
//       ),
//       GoRoute(
//         path: AppRoutes.introductionScreen,
//         builder: (context, state) => const IntroductionScreen(),
//       ),
//       GoRoute(
//         path: AppRoutes.fitnessSessionsScreen,
//         builder: (context, state) => const FitnessSessionsScreen(),
//       ),
//       GoRoute(
//         path: AppRoutes.fitnessSessionScreen,
//         builder: (context, state) => const FitnessSessionScreen(),
//       ),
//       // -- Progress
//       GoRoute(
//         path: AppRoutes.progressCategoriesScreen,
//         builder: (context, state) => const ProgressCategoriesScreen(),
//       ),
//       GoRoute(
//         path: AppRoutes.myNutritionDiaryScreen,
//         builder: (context, state) => const MyNutritionDiaryScreen(),
//       ),
//       GoRoute(
//         path: AppRoutes.waterMonitorScreen,
//         builder: (context, state) => const WaterMonitorScreen(),
//       ),
//     ],
//   );
// }
