import '../../../data/datasources/remote/network_api_service.dart';
import '../../../utils/constants/app_urls.dart';
import '../../../utils/constants/enum.dart';

class LikedByRepository {
  NetworkApiServices services = NetworkApiServices();

  // Getting Liked by profiles
  Future<MapSD> getLikedByUser() async {
    try {
      return await services.sendHttpRequest(
        url: AppUrls.getLikedByProfiles,
        method: HttpMethod.get,
        includeHeaders: true,
      );
    } catch (e) {
      rethrow;
    }
  }
  

    Future<MapSD> getFriendFinder() async {
    try {
      return await services.sendHttpRequest(
        url: AppUrls.getFriend,
        method: HttpMethod.get,
        includeHeaders: true,
      );
    } catch (e) {
      rethrow;
    }
  }

}
