import 'package:hooha/data/datasources/remote/network_api_service.dart';
import 'package:hooha/utils/constants/app_urls.dart';
import 'package:hooha/utils/constants/enum.dart';

class CallRepository {
  final NetworkApiServices networkApiServices = NetworkApiServices();

  // Method for post api to start the call
  Future<MapSD> startCall(MapSS body) async {
    try {
      return await networkApiServices.sendHttpRequest11(
        url: AppUrls.startCall,
        method: HttpMethod.post,
        useToken: true,
        body: body,
      );
    } catch (e) {
      rethrow;
    }
  }

  // Put Api to update call status -- end call
  Future<MapSD> updateCallStatus(
      {required MapSS body, required String id}) async {
    try {
      return await networkApiServices.sendHttpRequest(
        url: Uri.parse("https://api.hooha-social.com/api/call/call-end/$id"),
        method: HttpMethod.put,
        body: body,
      );
    } catch (e) {
      rethrow;
    }
  }

  // Get Api to get call logs
  Future<MapSD> getCallLogs() async {
    try {
      return await networkApiServices.sendHttpRequest11(
          url: AppUrls.callLogs, method: HttpMethod.get, useToken: true);
    } catch (e) {
      rethrow;
    }
  }
}
