import 'package:facebook_app_events/facebook_app_events.dart';

class MetaEventLogger {
  static final FacebookAppEvents _fbAppEvents = FacebookAppEvents();

  /// Log a custom event with parameters
  static Future<void> logEvent(String name,
      {Map<String, dynamic>? parameters}) async {
    try {
      await _fbAppEvents.logEvent(name: name, parameters: parameters);
      print("✅ Logged Meta Event: $name with $parameters");
    } catch (e) {
      print("❌ Failed to log Meta Event: $e");
    }
  }

  /// Example: Log user signup
  static Future<void> logSignup({required String method}) async {
    await logEvent('sign_up', parameters: {'method': method});
  }

  /// Example: Log a purchase
  static Future<void> logPurchase({
    required double amount,
    required String currency,
  }) async {
    try {
      await _fbAppEvents.logPurchase(amount: amount, currency: currency);
      print("✅ Logged Purchase: $amount $currency");
    } catch (e) {
      print("❌ Failed to log purchase event: $e");
    }
  }
}
