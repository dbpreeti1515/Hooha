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

  // Put Api to update call status
  Future<MapSD> updateCallStatus({MapSD? queryParams}) async {
    try {
      return await networkApiServices.sendHttpRequest11(
          url: AppUrls.endCall,
          method: HttpMethod.put,
          useToken: true,
          queryParams: queryParams);
    } catch (e) {
      rethrow;
    }
  }

  // Get Api to get call logs
  Future<MapSD> getCallLogs() async {
    try {
      return await networkApiServices.sendHttpRequest11(
        url: AppUrls.callLogs,
        method: HttpMethod.get,
        useToken: true
      );
    } catch (e) {
      rethrow;
    }
  }
}
