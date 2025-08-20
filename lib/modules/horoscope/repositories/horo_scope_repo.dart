import 'package:hooha/data/datasources/remote/network_api_service.dart';
import 'package:hooha/utils/constants/app_urls.dart';
import 'package:hooha/utils/constants/enum.dart';

class HoroScopeRepo {
  final NetworkApiServices services = NetworkApiServices();

  Future<MapSD> getHoroScope() async {
    try {
      return await services.sendHttpRequest(
        url: AppUrls.getHoroScopes,
        method: HttpMethod.get,
        includeHeaders: true,
      );
    } catch (e) {
      rethrow;
    }
  }
}
