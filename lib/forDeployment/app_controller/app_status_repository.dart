import 'package:hooha/data/datasources/remote/network_api_service.dart';
import 'package:hooha/utils/constants/app_urls.dart';

import '../../utils/constants/enum.dart';

class AppStatusRepository {
  final NetworkApiServices services = NetworkApiServices();

  // Method to get the app status
  Future<MapSD> getAppStatus() async {
    try {
      return await services.sendHttpRequest(
        url: AppUrls.getAppStatus,
        method: HttpMethod.get,
      );
    } catch (e) {
      rethrow;
    }
  }

}