import 'package:app_tracking_transparency/app_tracking_transparency.dart';
import 'package:facebook_app_events/facebook_app_events.dart';

/// A service class to handle initialization and event logging
/// for Meta (Facebook) SDK inside Flutter.
class MetaSdkService {
  static final FacebookAppEvents _fbAppEvents = FacebookAppEvents();

  /// Initialize Meta SDK.
  /// Call this once in `main()` before runApp().
  static Future<void> initialize() async {
    try {
      // Enable advertiser tracking (required for iOS 14+)
      await _fbAppEvents.setAdvertiserTracking(enabled: true);
      // Enable automatic app event logging
      await _fbAppEvents.setAutoLogAppEventsEnabled(true);
      // GDPR / Data processing compliance setup (optional)
      await _fbAppEvents.setDataProcessingOptions([]);
      print('✅ Meta SDK initialized successfully');
    } catch (e) {
      print('❌ Failed to initialize Meta SDK: $e');
    }
  }

  /// Permission to track the user

  Future<void> initMetaSdkWithATT() async {
    // 1) Request ATT permission
    final status = await AppTrackingTransparency.requestTrackingAuthorization();
    final bool trackingAllowed = status == TrackingStatus.authorized;

    // 2) Inform Facebook SDK about advertiser tracking and id collection
    await _fbAppEvents.setAdvertiserTracking(
      enabled: trackingAllowed,
      collectId: trackingAllowed, // whether to collect idfa
    );

    // Optional auto-log
    await _fbAppEvents.setAutoLogAppEventsEnabled(true);

    // Optional flush
    await _fbAppEvents.flush();
  }

  /// Log when the app launches.
  static Future<void> logAppLaunch() async {
    try {
      await _fbAppEvents.logEvent(name: 'app_launch');
      print('✅ Meta Event: app_launch logged');
    } catch (e) {
      print('❌ Failed to log app_launch event: $e');
    }
  }

  /// Log a completed registration/signup event.
  static Future<void> logRegistration({String method = 'email'}) async {
    try {
      await _fbAppEvents.logCompletedRegistration(
        registrationMethod: method,
      );
      print('✅ Meta Event: completed_registration logged');
    } catch (e) {
      print('❌ Failed to log registration: $e');
    }
  }

  /// Log a purchase event.
  static Future<void> logPurchase({
    required double amount,
    required String currency,
  }) async {
    try {
      await _fbAppEvents.logPurchase(
        amount: amount,
        currency: currency,
      );
      print('✅ Meta Event: purchase logged');
    } catch (e) {
      print('❌ Failed to log purchase: $e');
    }
  }

  /// Log viewed content (e.g., profile viewed, item viewed, etc.)
  static Future<void> logViewedContent({
    String? id,
    String? type,
    String? currency,
    double? price,
  }) async {
    try {
      await _fbAppEvents.logViewContent(
        id: id,
        type: type,
        currency: currency,
        price: price,
      );
      print('✅ Meta Event: viewed_content logged');
    } catch (e) {
      print('❌ Failed to log viewed content: $e');
    }
  }

  /// Flush events to server manually (optional)
  static Future<void> flushEvents() async {
    try {
      await _fbAppEvents.flush();
      print('✅ Meta Events flushed to server');
    } catch (e) {
      print('❌ Failed to flush events: $e');
    }
  }
}
