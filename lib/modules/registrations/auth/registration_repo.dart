import 'dart:developer';
import '../../../data/datasources/remote/network_api_service.dart';
import '../../../utils/constants/app_urls.dart';
import '../../../utils/constants/enum.dart';

class RegistrationRepo {
  NetworkApiServices services = NetworkApiServices();

  // DOB API
  Future<MapSD> dobApi(MapSS body) async {
    try {
      return await services.sendHttpRequest(
        url: AppUrls.dobApi,
        method: HttpMethod.post,
        body: body,
        includeHeaders: true,
      );
    } catch (e) {
      rethrow;
    }
  }

  // Personal Details API
  Future<MapSD> createProfile({
    required MapSS body,
    required List<Map<String, String>> files,
  }) async {
    try {
      log("Repository ----- body: $body");
      log("Repository ----- files: ${files.first.values} & ${files.last.values}");
      return await services.sendHttpRequest11(
        url: AppUrls.createProfile,
        method: HttpMethod.post,
        body: body,
        files: files,
        useToken: true,
      );
    } catch (e) {
      print("🚨 Repository error: $e");
      // print("🚨 Repository stack Trace: $s");
      rethrow;
    }
  }

  // verrif
 Future<MapSD> createVerrifSession(MapSS body) async {
    try {
      return await services.sendHttpRequest(
        url: AppUrls.createVerrifSession,
        method: HttpMethod.post,
        body: body,
        includeHeaders: true,
      );
    } catch (e) {
      rethrow;
    }
  }

// verify by verrif
Future<MapSD> getVerifyStatus({required String id}) async {
     try {
      return await services.sendHttpRequest(
        url: Uri.parse("https://api.hooha-social.com/api/auth/verification-status/$id"),
        method: HttpMethod.get,
       includeHeaders: true 
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<MapSD> getSubscriptionPlans() async {
     try {
      return await services.sendHttpRequest(
        url: AppUrls.getSubscriptionPlans,
        method: HttpMethod.get,
       includeHeaders: true 
      );
    } catch (e) {
      rethrow;
    }
  }
}
