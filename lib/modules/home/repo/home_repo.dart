
import '../../../data/datasources/remote/network_api_service.dart';
import '../../../utils/constants/app_urls.dart';
import '../../../utils/constants/enum.dart';

class HomeRepo {
  NetworkApiServices services = NetworkApiServices();

  // Get Matched Profile
  Future<MapSD> matchedProfile() async {
    try {
      return await services.sendHttpRequest(
        url: AppUrls.getmatchedProfile,
        method: HttpMethod.get,
        includeHeaders: true,
      );
    } catch (e) {
      rethrow;
    }
  }

}