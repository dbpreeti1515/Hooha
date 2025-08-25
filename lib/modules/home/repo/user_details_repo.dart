import '../../../data/datasources/remote/network_api_service.dart';
import '../../../utils/constants/app_urls.dart';
import '../../../utils/constants/enum.dart';

class UserDetailsRepository {
  NetworkApiServices services = NetworkApiServices();

  // Getting current user data
  Future<MapSD> getUserDetail(String userId) async {
   MapSS? body;
    body = {
      "targetUserId": userId,
    };
    try {
      return await services.sendHttpRequest(
        url: AppUrls.getUserById,
        method: HttpMethod.get,
        includeHeaders: true,
        body: body,
      );
    } catch (e) {
      rethrow;
    }
  }
}
