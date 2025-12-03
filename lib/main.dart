import 'dart:developer'; 
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hooha/data/notificationSection/NotificationService.dart';
import 'package:hooha/meta_sdk/meta_sdk_service.dart';
import 'package:hooha/routes/app_pages.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_sizer.dart';
import 'package:zego_uikit/zego_uikit.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';
import 'package:zego_uikit_signaling_plugin/zego_uikit_signaling_plugin.dart';
import 'data/datasources/local/storage_utility.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:flutter/services.dart';
import 'firebase_options.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  final notificationService = NotificationService();
  notificationService.showNotification(message.data);
  print("Background Message: ${message.data}");
  final context = AppGoRouter.navigatorKey.currentContext;
  if (context != null) {
    // context.push(AppRoutes.NOTIFICATION_SCREEN);
  }
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

// Local Storage
  await AppLocalStorage.init("user_pref");

// Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

// Notification
  final notificationService = NotificationService();
  notificationService.initialize();
  notificationService.getToken();

// Meta SDK
  // await MetaSdkService.initialize();
  // MetaSdkService.logAppLaunch();
  // await MetaSdkService().initMetaSdkWithATT();

// Zego
  final GlobalKey<NavigatorState> rootNavigatorKey =
      AppGoRouter.router.routerDelegate.navigatorKey;
  ZegoUIKitPrebuiltCallInvitationService().setNavigatorKey(rootNavigatorKey);
  WidgetsBinding.instance.addPostFrameCallback((_) {
    final navigatorState = rootNavigatorKey.currentState;
    if (navigatorState == null) {
      log('⚠️ [main] Zego navigator key state still null after first frame');
      return;
    }
    ZegoUIKitPrebuiltCallInvitationService().setNavigatorKey(rootNavigatorKey);
  });

  ZegoUIKit().initLog().then((value) {
      ZegoUIKitPrebuiltCallInvitationService().useSystemCallingUI(
        [ZegoUIKitSignalingPlugin()],
      );
    });

  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
    statusBarBrightness: Brightness.dark,
  ));

  runApp(const MyApp());
}

// -----------------

// NECTDUGYqS6xaqUoc4n7wT

// figd_WNSHlg-rybEWMO4j9KtA0OYdzhA1ljliOZWrvg4L 

// -----------------

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    AppRes.init(context);

    return GlobalLoaderOverlay(
      duration: Durations.medium4,
      reverseDuration: Durations.medium4,
      overlayColor: Colors.grey.withOpacity(0.6),
      overlayWidgetBuilder: (_) {
        return Center(
          child: CircularProgressIndicator(color: AppColors.primary),
        );
      },
      child: GetMaterialApp.router(
        debugShowCheckedModeBanner: false,
        routeInformationParser: AppGoRouter.router.routeInformationParser,
        routerDelegate: AppGoRouter.router.routerDelegate,
        routeInformationProvider: AppGoRouter.router.routeInformationProvider,
        // builder: (context, child) {
        //   return AnnotatedRegion<SystemUiOverlayStyle>(
        //     value: const SystemUiOverlayStyle(
        //       statusBarColor: Colors.transparent,
        //       statusBarIconBrightness: Brightness.light, // Android → white
        //       statusBarBrightness: Brightness.dark, // iOS → white
        //     ),
        //     child: child ?? const SizedBox(),
        //   );
        // },
        title: 'Hooha',
        theme: ThemeData(
          scaffoldBackgroundColor: AppColors.background,
          appBarTheme: const AppBarTheme(
            backgroundColor: AppColors.background,
            elevation: 0,
            systemOverlayStyle: SystemUiOverlayStyle(
              statusBarColor: Colors.transparent,
              statusBarIconBrightness: Brightness.light,
              statusBarBrightness: Brightness.dark,
            ),
          ),
          colorScheme: const ColorScheme.light(
            primary: AppColors.primary,
            onPrimary: Colors.white,
          ),
        ),
      ),
    );
  }
}




