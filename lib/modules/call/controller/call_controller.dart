import 'package:get/get.dart';
import 'package:hooha/modules/call/models/get_call_logs_model.dart';
import 'package:hooha/modules/call/repository/call_repository.dart';

class CallController extends GetxController {
  final CallRepository callRepository = CallRepository();

  var callLogValue = Rxn<GetCallLogsModel>();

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

// for getting all call logs

  Future<void> getCallLog() async {
    try {
      final response = await callRepository.getCallLogs();
      final value = GetCallLogsModel.fromJson(response);
      if (value.status == true && value.data != null) {
        callLogValue.value = value;
        print("************************* ${callLogValue.value?.data?.length}");
      }
    } catch (e) {
      print("Error in starting call: $e");
    }
  }

  @override
  void onInit() {
    super.onInit();
    getCallLog();
  }
}

enum CallStatus {
  // ["completed", "missed", "rejected", "failed"],
  completed,
  missed,
  rejected,
  failed
}
