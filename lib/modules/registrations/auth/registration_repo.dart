
import '../../../data/datasources/remote/network_api_service.dart';
import '../../../utils/constants/app_urls.dart';
import '../../../utils/constants/enum.dart';

class RegistrationRepo {
  NetworkApiServices services = NetworkApiServices();

  // Login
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

}
