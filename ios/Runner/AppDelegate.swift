import Flutter
import UIKit
import FirebaseCore
import FirebaseMessaging
import UserNotifications

@main
@objc class AppDelegate: FlutterAppDelegate, MessagingDelegate {
    
    override func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        GeneratedPluginRegistrant.register(with: self)
 
        if FirebaseApp.app() == nil {
            FirebaseApp.configure()
        }

        
        UNUserNotificationCenter.current().delegate = self
        Messaging.messaging().delegate = self

             
        UNUserNotificationCenter.current().requestAuthorization(
            options: [.alert, .badge, .sound]
        ) { granted, error in
            if let error = error {
                print("❌ Notification permission error: \(error)")
            } else {
                print("✅ Notification permission granted: \(granted)")
                DispatchQueue.main.async {
                    application.registerForRemoteNotifications()
                }
            }
        }

        return super.application(application, didFinishLaunchingWithOptions: launchOptions)
    }
 
    override func application(
        _ application: UIApplication,
        didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data
    ) {
        Messaging.messaging().apnsToken = deviceToken
        print("📱 APNs Device Token set to Firebase.")
    }

    override func application(
        _ application: UIApplication,
        didFailToRegisterForRemoteNotificationsWithError error: Error
    ) {
        print("❌ Failed to register for remote notifications: \(error.localizedDescription)")
    }
 
    func messaging(_ messaging: Messaging, didReceiveRegistrationToken fcmToken: String?) {
        print("🔥 FCM registration token: \(String(describing: fcmToken))")
    }
 
    override func userNotificationCenter(
        _ center: UNUserNotificationCenter,
        willPresent notification: UNNotification,
        withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void
    ) {
        completionHandler([.banner, .sound, .badge])
    }
}



// import Flutter
// import UIKit
// import FirebaseCore
// import UserNotifications
// import FirebaseMessaging

// @main
// @objc class AppDelegate: FlutterAppDelegate {
//     override func application(
//         _ application: UIApplication,
//         didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
//     ) -> Bool {
//         GeneratedPluginRegistrant.register(with: self)
//         //com.hooha.hooha
//      //   FirebaseApp.configure()
// //        // Request permission for push notifications MessagingDelegate
// //        // Setup notifications
// //        UNUserNotificationCenter.current().delegate = self
// //        let authOptions: UNAuthorizationOptions = [.alert, .badge, .sound]
// //        UNUserNotificationCenter.current().requestAuthorization(options: authOptions) { _, _ in }
// //        application.registerForRemoteNotifications()
// //        
// //        // Set Firebase Messaging delegate
// //        Messaging.messaging().delegate = self
//         return super.application(application, didFinishLaunchingWithOptions: launchOptions)
//     }
    
// //    override func userNotificationCenter(_ center: UNUserNotificationCenter, willPresent notification: UNNotification, withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void) {
// //        completionHandler([.banner, .sound, .badge])
// //    }
// //    
// //    // Called when APNs has assigned the device a unique token
// //    override func application(_ application: UIApplication,
// //                     didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data) {
// //        Messaging.messaging().apnsToken = deviceToken
// //      //  print("Device Token: \(token)") // ✅ You can send thiss to your backend
// //    }
// //    
// //    // Called when APNs failed to register the device for push notifications
// //    override func application(_ application: UIApplication,
// //                     didFailToRegisterForRemoteNotificationsWithError error: Error) {
// //        print("Failed to register: \(error.localizedDescription)")
// //    }
// //    
// //    func messaging(_ messaging: Messaging, didReceiveRegistrationToken fcmToken: String?) {
// //          print("FCM registration token: \(String(describing: fcmToken))")
// //          
// //          // TODO: Send this token to your backend
// //      }
// }
