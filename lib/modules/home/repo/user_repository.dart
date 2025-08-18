import '../../../data/datasources/remote/network_api_service.dart';
import '../../../utils/constants/app_urls.dart';
import '../../../utils/constants/enum.dart';

class UserRepository {
  NetworkApiServices services = NetworkApiServices();

  // Getting current user data
  Future<MapSD> getUser() async {
    try {
      return await services.sendHttpRequest(
        url: AppUrls.getUser,
        method: HttpMethod.get,
        includeHeaders: true,
      );
    } catch (e) {
      rethrow;
    }
  }
}
