import 'package:hooha/data/datasources/remote/network_api_service.dart';
import 'package:hooha/utils/constants/app_urls.dart';

import '../../../utils/constants/enum.dart';

class NotificationRepo {
  final NetworkApiServices services = NetworkApiServices();

  Future<MapSD> getNotification() async {
    try {
      return await services.sendHttpRequest(
        url: AppUrls.getNotification,
        method: HttpMethod.get,
        includeHeaders: true,
      );
    } catch (e) {
      rethrow;
    }
  }
}
