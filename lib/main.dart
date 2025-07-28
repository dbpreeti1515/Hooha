import 'package:flutter/material.dart';
import 'package:hooha/routes/app_pages.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_sizer.dart';
import 'data/datasources/local/storage_utility.dart';
import 'modules/auth/view/screen/signin_screen.dart';
import 'package:loader_overlay/loader_overlay.dart';

// void main() {
//   runApp(const MyApp());
// }
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//   @override
//   Widget build(BuildContext context) {
//
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//       ),
//       home: SignInScreen(),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';


Future<void> main() async {
  await AppLocalStorage.init("user_pref");

  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    AppRes.init(context);

    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);

    return GlobalLoaderOverlay(
        duration: Durations.medium4,
        reverseDuration: Durations.medium4,
        overlayColor: Colors.grey.withOpacity(0.6),
        overlayWidgetBuilder: (_) {
          //ignored progress for the moment
          return Center(
            child: CircularProgressIndicator(color: AppColors.primary),
          );
        },
        child: MaterialApp.router(
          debugShowCheckedModeBanner: false, // Disable the debug banner
          routeInformationParser: AppGoRouter.router.routeInformationParser,
          routerDelegate: AppGoRouter.router.routerDelegate,
          routeInformationProvider: AppGoRouter.router.routeInformationProvider,
          title: 'Hooha', // Set the app title
          theme: ThemeData(
              scaffoldBackgroundColor: Color(0xFF0B022C),
              colorScheme: const ColorScheme.light(
                primary: AppColors.primary,
                onPrimary: Colors.white,
              )
          ), // Apply the app theme
          // key: navigatorKey,
        ));
  }
}

