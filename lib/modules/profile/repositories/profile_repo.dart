import 'package:hooha/data/datasources/remote/network_api_service.dart';
import 'package:hooha/utils/constants/app_urls.dart';
import 'package:hooha/utils/constants/enum.dart';

class ProfileRepo {
  final NetworkApiServices services = NetworkApiServices();

  Future<MapSD> deleteAccount() async {
    try {
      return await services.sendHttpRequest(
        url: AppUrls.deleteAccount,
        method: HttpMethod.delete,
        includeHeaders: true,
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<MapSD> logOut() async {
    try {
      return await services.sendHttpRequest(
        url: AppUrls.logout,
        method: HttpMethod.post,
        includeHeaders: true,
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<MapSD> updateUserName(MapSS body) async {
    try {
      return await services.sendHttpRequest(
          url: AppUrls.updateUserName,
          method: HttpMethod.put,
          includeHeaders: true,
          body: body);
    } catch (e) {
      rethrow;
    }
  }

  Future<MapSD> updateUserBio(MapSS body) async {
    try {
      return await services.sendHttpRequest(
          url: AppUrls.updateUserBio,
          method: HttpMethod.put,
          includeHeaders: true,
          body: body);
    } catch (e) {
      rethrow;
    }
  }

  Future<MapSD> updateUserJob(MapSS body) async {
    try {
      return await services.sendHttpRequest(
          url: AppUrls.updateUserJob,
          method: HttpMethod.put,
          includeHeaders: true,
          body: body);
    } catch (e) {
      rethrow;
    }
  }

  Future<MapSD> updateHobbies(MapSD body) async {
    try {
      return await services.sendHttpRequest1(
          url: AppUrls.updateHobbies,
          method: HttpMethod.put,
          useToken: true,
          body: body);
    } catch (e) {
      rethrow;
    }
  }

  Future<MapSD> updateUserEducation(MapSS body) async {
    try {
      return await services.sendHttpRequest(
          url: AppUrls.updateUserEducation,
          method: HttpMethod.put,
          includeHeaders: true,
          body: body);
    } catch (e) {
      rethrow;
    }
  }

  Future<MapSD> updateUserPreferences(MapSD body) async {
    try {
      return await services.sendHttpRequest1(
          url: AppUrls.updatePreferences,
          method: HttpMethod.put,
          useToken: true,
          body: body);
    } catch (e) {
      rethrow;
    }
  }

  Future<MapSD> updateProfileImages(
      {required List<Map<String, String>> files}) async {
    try {
      return await services.sendHttpRequest11(
        url: AppUrls.updateProfileImages,
        method: HttpMethod.put,
        useToken: true,
        files: files,
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<MapSD> getNotificationSetting() async {
    try {
      return await services.sendHttpRequest(
        url: AppUrls.notificationSetting,
        method: HttpMethod.get,
        includeHeaders: true,
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<MapSD> getPrivacyPolicy() async {
    try {
      return await services.sendHttpRequest0(
        url: AppUrls.getPrivacyPolicy,
        method: HttpMethod.get,
        useToken: true,
        
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<MapSD> updateNotificationSetting(MapSD body) async {
    try {
      return await services.sendHttpRequest1(
        url: AppUrls.updateNotificationSetting,
        method: HttpMethod.patch,
        useToken: true,
        body: body,
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<MapSD> deleteImages(MapSS body) async {
    try {
      return await services.sendHttpRequest(
          url: AppUrls.deleteImages,
          method: HttpMethod.delete,
          includeHeaders: true,
          body: body);
    } catch (e) {
      rethrow;
    }
  }
}
