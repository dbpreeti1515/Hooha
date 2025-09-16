import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:hooha/routes/app_pages.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_sizer.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';
import 'package:zego_uikit_signaling_plugin/zego_uikit_signaling_plugin.dart';
import 'data/datasources/local/storage_utility.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:flutter/services.dart';
import 'firebase_options.dart';
import 'package:cloudinary_url_gen/cloudinary.dart';
import 'package:cloudinary_flutter/image/cld_image.dart';
import 'package:cloudinary_flutter/cloudinary_context.dart';

Future<void> main() async {
  await AppLocalStorage.init("user_pref");
  Cloudinary.fromCloudName(
      cloudName: 'dizy0rjub', apiKey: 'xr7o5eC-sD_fsx5iHH0sKpess6E');
  WidgetsFlutterBinding.ensureInitialized();

  // print('~~~~~~~~~~~~~~~~ navigatorKey: $navigatorKey');

  ZegoUIKitPrebuiltCallInvitationService()
      .setNavigatorKey(AppGoRouter.navigatorKey);

  // Initialize Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  print("Loading .env file...");
  // await dotenv.load();
  // Stripe.publishableKey = dotenv.env['STRIPE_PUBLISHABLE_KEY']!;

  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // ZegoUIKitPrebuiltCallInvitationService().setNavigatorKey(navigatorKey);
  await ZegoUIKitPrebuiltCallInvitationService().useSystemCallingUI(
    [ZegoUIKitSignalingPlugin()],
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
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
        child: MaterialApp.router(
          debugShowCheckedModeBanner: false,
          routeInformationParser: AppGoRouter.router.routeInformationParser,
          routerDelegate: AppGoRouter.router.routerDelegate,
          routeInformationProvider: AppGoRouter.router.routeInformationProvider,
          title: 'Hooha',
          theme: ThemeData(
              scaffoldBackgroundColor: Color(0xFF0B022C),
              colorScheme: const ColorScheme.light(
                primary: AppColors.primary,
                onPrimary: Colors.white,
              )), // Apply the app theme
        ));
  }
}
