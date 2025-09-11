import 'dart:developer';

import 'package:get/get.dart';
import 'package:hooha/modules/call/models/end_call_model.dart';
import 'package:hooha/modules/call/models/get_call_logs_model.dart';
import 'package:hooha/modules/call/models/start_call_model.dart';
import 'package:hooha/modules/call/repository/call_repository.dart';

class CallController extends GetxController {
  final CallRepository callRepository = CallRepository();
  var callLogValue = Rxn<GetCallLogsModel>();

  var callReceiverId = "".obs;

  // Variable to store the call ID
  var callLogId = "".obs;

  // Method to start call and use at onPress

  Future<void> startCall(String callType, String callReceiverId) async {
    log("fdffdfdfdfdfdfdfdfdf ");
    try {
      final body = {"callType": callType, "callReceiverId": callReceiverId};

      final response = await callRepository.startCall(body);
      final value = StartCallModel.fromJson(response);
      if (value.status == true) {
        callLogId.value = value.data!.id.toString();
        log("calling id ${callLogId.value}");
      }

      log("Call Started Successfully & Body is ----->>> $body");
    } catch (e) {
      log("Error in starting call: $e");
    }
  }

// for ending a call
  Future<void> callEnd(String status) async {
    try {
      final body = {"status": status};

      final response = await callRepository.updateCallStatus(
          body: body, id: callLogId.value);
      log(response.toString());
      final value = EndCallModel.fromJson(response);
      if (value.status == true) {
        await getCallLog();
        log('*************Status Updated Successfully ${value.data!.status}');
      }
    } catch (e) {
      log(e.toString());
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
      log("Error in starting call: $e");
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
