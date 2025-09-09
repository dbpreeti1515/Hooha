import 'package:get/get.dart';
import 'package:hooha/modules/call/repository/call_repository.dart';

class CallController extends GetxController {
  final CallRepository callRepository = CallRepository();

  // Method to start call and use at onPress

  Future<void> startCall(String callType, String callReceiverId) async {
    try {
      final body = {"callType": callType, "callReceiverId": callReceiverId};

      await callRepository.startCall(body);

      print("Call Started Successfully & Body is ----->>> $body");
    } catch (e) {
      print("Error in starting call: $e");
    }
  }
}

enum CallStatus {
  // ["completed", "missed", "rejected", "failed"],
  completed,
  missed,
  rejected,
  failed
}
