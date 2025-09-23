import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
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


Future<void> main() async {
  await AppLocalStorage.init("user_pref");
  Cloudinary.fromCloudName(
      cloudName: 'dizy0rjub', apiKey: 'xr7o5eC-sD_fsx5iHH0sKpess6E');
  WidgetsFlutterBinding.ensureInitialized();

  ZegoUIKitPrebuiltCallInvitationService()
      .setNavigatorKey(AppGoRouter.navigatorKey);

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await dotenv.load();
  Stripe.publishableKey = dotenv.env['STRIPE_PUBLISHABLE_KEY']!;

  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  await ZegoUIKitPrebuiltCallInvitationService().useSystemCallingUI(
    [ZegoUIKitSignalingPlugin()],
  );

  runApp(const MyApp());
}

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
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        routeInformationParser: AppGoRouter.router.routeInformationParser,
        routerDelegate: AppGoRouter.router.routerDelegate,
        routeInformationProvider: AppGoRouter.router.routeInformationProvider,
        builder: (context, child) {
          return AnnotatedRegion<SystemUiOverlayStyle>(
            value: const SystemUiOverlayStyle(
              statusBarColor: Colors.transparent,
              statusBarIconBrightness: Brightness.light, // Android → white
              statusBarBrightness: Brightness.dark,      // iOS → white
            ),
            child: child ?? const SizedBox(),
          );
        },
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
