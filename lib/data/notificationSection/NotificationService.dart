// import 'dart:developer';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:hooha/main.dart';

// class NotificationService {
//   final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
//   final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
//       FlutterLocalNotificationsPlugin();

//   // Flag to prevent duplicate notifications
//   bool isNotificationAlreadyShown = false;
//   Future<void> initialize() async {
//     print("[DEBUG] Initializing Firebase...");
//     await Firebase.initializeApp();
//     print("[DEBUG] Firebase initialized.");
//     print("[DEBUG] Initializing local notifications...");
//     await _initializeLocalNotifications();
//     print("[DEBUG] Setting up foreground notification handler...");
//     setupForegroundNotificationHandler();
//     print("[DEBUG] Setting up background notification handler...");
//     _setupBackgroundNotificationHandler();
//     print("[DEBUG] Setting up token refresh handler...");
//     _setupTokenRefreshHandler();
//     print("[DEBUG] Handling notifications in terminated state...");
//     _handleTerminatedNotification();
//     print("[DEBUG] Notification service initialization complete.");
//   }

//   Future<void> requestPermission() async {
//     NotificationSettings settings = await _firebaseMessaging.requestPermission(
//       alert: true,
//       badge: true,
//       sound: true,
//     );
//     log("[DEBUG] Notification permission status: ${settings.authorizationStatus}");
//     if (settings.authorizationStatus != AuthorizationStatus.authorized) {
//       log("[DEBUG] User declined or has not accepted permissions.");
//     }
//   }

//   Future<void> _initializeLocalNotifications() async {
//     const AndroidInitializationSettings androidInitializationSettings =
//         AndroidInitializationSettings('@mipmap/ic_launcher');
//     const DarwinInitializationSettings iosInitializationSettings =
//         DarwinInitializationSettings(
//       requestAlertPermission: true,
//       requestBadgePermission: true,
//       requestSoundPermission: true,
//       defaultPresentAlert: true,
//       defaultPresentBadge: true,
//       defaultPresentSound: true,
//     );
//     const InitializationSettings initializationSettings =
//         InitializationSettings(
//       android: androidInitializationSettings,
//       iOS: iosInitializationSettings,
//     );
//     print("[DEBUG] Initializing FlutterLocalNotificationsPlugin...");
//     await _flutterLocalNotificationsPlugin.initialize(
//       initializationSettings,
//       onDidReceiveNotificationResponse: (NotificationResponse response) async {
//         print("[DEBUG] Notification tapped: ${response.payload}");
//         _handleNotificationTap(response);
//       },
//     );
//   }

//   void setupForegroundNotificationHandler() {
//     FirebaseMessaging.onMessage.listen((RemoteMessage message) {
//       print("[DEBUG] Foreground notification received: ${message.data}");
//       // Only show manual notification if the message does NOT already have a "notification" payload

//       RemoteNotification? notification = message.notification;
//       AndroidNotification? android = message.notification?.android;

//       if (notification != null &&
//           android != null &&
//           (notification.title?.isNotEmpty ?? false) &&
//           (notification.body?.isNotEmpty ?? false)) {
//         showNotification({
//           "title": notification.title!,
//           "body": notification.body!,
//         });
//       } else {
//         print("[DEBUG] Notification missing title or body, skipping display.");
//       }
//     });
//   }

//   void _setupBackgroundNotificationHandler() {
//     FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
//   }

//   Future<void> _firebaseMessagingBackgroundHandler(
//       RemoteMessage message) async {
//     await Firebase.initializeApp();
//     print("[DEBUG] Background notification received: ${message.messageId}");
//   }

//   Future<void> showNotification(Map<String, dynamic> message) async {
//     print("[DEBUG] New Notification Received: $message");
//     // Retrieve user session from local storage

//     // Skip notification if title or body is missing or empty
//     final String? messageTitle = message['title'];
//     final String? messageContent = message['body'];

//     if (messageTitle == null ||
//         messageTitle.isEmpty ||
//         messageContent == null ||
//         messageContent.isEmpty) {
//       print(
//           "[DEBUG] Notification title or body empty, not showing notification.");
//       return;
//     }

//     const AndroidNotificationDetails androidDetails =
//         AndroidNotificationDetails(
//       'default_channel',
//       'Default',
//       channelDescription: 'Default notification channel',
//       importance: Importance.max,
//       priority: Priority.high,
//       playSound: true,
//     );
//     const DarwinNotificationDetails iosDetails = DarwinNotificationDetails(
//       sound: "default",
//     );
//     const NotificationDetails notificationDetails = NotificationDetails(
//       android: androidDetails,
//       iOS: iosDetails,
//     );
//     await _flutterLocalNotificationsPlugin.show(
//       DateTime.now().millisecondsSinceEpoch ~/ 1000,
//       messageTitle,
//       messageContent,
//       notificationDetails,
//     );
//   }

//   void _handleNotificationTap(NotificationResponse response) {
//     print("[DEBUG] Handling notification tap...");
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       _navigateToNotificationScreen();
//     });
//   }

//   void _navigateToNotificationScreen() {
//     final context = navigatorKey.currentContext;
//     if (context != null) {
//       print("[DEBUG] Navigating to the notification screen.");
//       // Get.to(NotificationDetails());
//     } else {
//       print("[DEBUG] Navigator context is null, cannot navigate.");
//     }
//   }

//   Future<String> getToken() async {
//     String token = await _firebaseMessaging.getToken() ?? '';
//     print("[DEBUG] FCM Token retrieved: $token");
//     return token;
//   }

//   void _setupTokenRefreshHandler() {
//     _firebaseMessaging.onTokenRefresh.listen((newToken) {
//       print("[DEBUG] Token refreshed: $newToken");
//     });
//   }

//   void _handleTerminatedNotification() {
//     FirebaseMessaging.instance
//         .getInitialMessage()
//         .then((RemoteMessage? message) {
//       if (message != null) {
//         print(
//             "[DEBUG] Notification opened from terminated state: ${message.data}");
//         _navigateToNotificationScreen();
//       }
//     });
//   }
// }

// // For Background Notification
// // import 'package:firebase_core/firebase_core.dart';
// // import 'package:firebase_messaging/firebase_messaging.dart';
// // import 'package:flutter/material.dart';
// // import 'package:flutter_callkit_incoming/entities/android_params.dart';
// // import 'package:flutter_callkit_incoming/entities/call_kit_params.dart';
// // import 'package:flutter_callkit_incoming/entities/ios_params.dart';
// // import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// // import 'package:flutter_callkit_incoming/flutter_callkit_incoming.dart';
// // import '../../../main.dart';

// // class NotificationService {
// //   final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
// //   final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
// //       FlutterLocalNotificationsPlugin();

// //   bool isNotificationAlreadyShown = false;

// //   Future<void> initialize() async {
// //     await Firebase.initializeApp();
// //     await _initializeLocalNotifications();
// //     _setupForegroundHandler();
// //     _setupTokenRefreshHandler();
// //     _handleTerminatedNotification();
// //   }

// //   Future<void> _initializeLocalNotifications() async {
// //     const AndroidInitializationSettings androidSettings =
// //         AndroidInitializationSettings('@mipmap/ic_launcher');
// //     const DarwinInitializationSettings iosSettings =
// //         DarwinInitializationSettings(
// //       requestAlertPermission: true,
// //       requestBadgePermission: true,
// //       requestSoundPermission: true,
// //     );
// //     const InitializationSettings initSettings =
// //         InitializationSettings(android: androidSettings, iOS: iosSettings);

// //     await _flutterLocalNotificationsPlugin.initialize(
// //       initSettings,
// //       onDidReceiveNotificationResponse: _handleNotificationTap,
// //     );

// //     const AndroidNotificationChannel callChannel = AndroidNotificationChannel(
// //       'zego_call_channel',
// //       'Call Notifications',
// //       description: 'Channel for incoming calls',
// //       importance: Importance.max,
// //       playSound: true,
// //       enableVibration: true,
// //     );

// //     await _flutterLocalNotificationsPlugin
// //         .resolvePlatformSpecificImplementation<
// //             AndroidFlutterLocalNotificationsPlugin>()
// //         ?.createNotificationChannel(callChannel);
// //   }

// //   void _setupForegroundHandler() {
// //     FirebaseMessaging.onMessage.listen((RemoteMessage message) {
// //       print("[DEBUG] Foreground message: ${message.data}");
// //       showNotification(message.data);
// //     });

// //     FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
// //       print("[DEBUG] Notification tapped: ${message.data}");
// //       showNotification(message.data);
// //     });
// //   }

// //   Future<String> getToken() async {
// //     String token = await _firebaseMessaging.getToken() ?? '';
// //     print("[DEBUG] FCM token: $token");
// //     return token;
// //   }

// //   void _setupTokenRefreshHandler() {
// //     _firebaseMessaging.onTokenRefresh.listen((newToken) {
// //       print("[DEBUG] Token refreshed: $newToken");
// //     });
// //   }

// //   void _handleTerminatedNotification() {
// //     FirebaseMessaging.instance
// //         .getInitialMessage()
// //         .then((RemoteMessage? message) {
// //       if (message != null) {
// //         print("[DEBUG] Opened from terminated state: ${message.data}");
// //         _navigateToNotificationScreen();
// //       }
// //     });
// //   }

// //   Future<void> showNotification(Map<String, dynamic> data) async {
// //     if (data['zego_call'] == 'true' || data.containsKey('call_id')) {
// //       await _showIncomingCall(data);
// //       return;
// //     }

// //     final title = data['title'];
// //     final body = data['body'];
// //     if (title == null || body == null) return;

// //     const AndroidNotificationDetails androidDetails =
// //         AndroidNotificationDetails(
// //       'default_channel',
// //       'Default',
// //       importance: Importance.max,
// //       priority: Priority.high,
// //       playSound: true,
// //     );
// //     const DarwinNotificationDetails iosDetails =
// //         DarwinNotificationDetails(sound: "default");
// //     const NotificationDetails notificationDetails =
// //         NotificationDetails(android: androidDetails, iOS: iosDetails);

// //     await _flutterLocalNotificationsPlugin.show(
// //       DateTime.now().millisecondsSinceEpoch ~/ 1000,
// //       title,
// //       body,
// //       notificationDetails,
// //     );
// //   }

// //   void _handleNotificationTap(NotificationResponse response) {
// //     WidgetsBinding.instance.addPostFrameCallback((_) {
// //       _navigateToNotificationScreen();
// //     });
// //   }

// //   void _navigateToNotificationScreen() {
// //     final context = navigatorKey.currentContext;
// //     if (context != null) {
// //       print("[DEBUG] Navigating to notification screen");
// //       // Navigator.push(context, MaterialPageRoute(builder: (_) => NotificationDetails()));
// //     }
// //   }

// //   Future<void> _showIncomingCall(Map<String, dynamic> data) async {
// //     final params = CallKitParams(
// //       id: data['call_id'] ?? DateTime.now().millisecondsSinceEpoch.toString(),
// //       nameCaller: data['caller_name'] ?? "Unknown",
// //       appName: 'Hooha',
// //       avatar: data['caller_avatar'] ?? "",
// //       type: data['call_type'] == 'video' ? 1 : 0,
// //       duration: 30000,
// //       textAccept: 'Accept',
// //       textDecline: 'Decline',
// //       extra: data,
// //       android: const AndroidParams(
// //           isCustomNotification: true,
// //           isShowLogo: false,
// //           ringtonePath: 'system_ringtone_default'),
// //       ios: const IOSParams(
// //           iconName: 'AppIcon', handleType: 'generic', supportsVideo: true),
// //     );
// //     await FlutterCallkitIncoming.showCallkitIncoming(params);
// //   }
// // }
