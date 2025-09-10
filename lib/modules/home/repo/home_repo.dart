import '../../../data/datasources/remote/network_api_service.dart';
import '../../../utils/constants/app_urls.dart';
import '../../../utils/constants/enum.dart';

class HomeRepo {
  NetworkApiServices services = NetworkApiServices();

  // Get Matched Profile
  Future<MapSD> matchedProfiles({MapSD? queryParams}) async {
    try {
      return await services.sendHttpRequest11(
          url: AppUrls.getmatchedProfile,
          method: HttpMethod.get,
          useToken: true,
          queryParams: queryParams
          );
    } catch (e) {
      rethrow;
    }
  }

  // Get User By ID
  Future<MapSD> getUserById(MapSD? body) async {
    try {
      return await services.sendHttpRequest11(
          url: AppUrls.getUserById,
          method: HttpMethod.get,
          body: body,
          useToken: true,
          );
    } catch (e) {
      rethrow;
    }
  }

  // Like API
  Future<MapSD> likeApiCall(MapSS? body) async {
    try {
      return await services.sendHttpRequest11(
          url: AppUrls.likeApi,
          method: HttpMethod.post,
          body: body,
          useToken: true,
          );
    } catch (e) {
      rethrow;
    }
  }

  // Like API
  Future<MapSD> dislikeApiCall(MapSS? body) async {
    try {
      return await services.sendHttpRequest11(
        url: AppUrls.dislikeApi,
        method: HttpMethod.post,
        body: body,
        useToken: true,
      );
    } catch (e) {
      rethrow;
    }
  }

}
