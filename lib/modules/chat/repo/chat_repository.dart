import 'package:hooha/data/datasources/remote/network_api_service.dart';

import '../../../utils/constants/app_urls.dart';
import '../../../utils/constants/enum.dart';

class ChatRepository {
  final NetworkApiServices services = NetworkApiServices();

  // Getting Matched profiles
  Future<MapSD> getMatchedProfiles() async {
    try {
      return await services.sendHttpRequest(
        url: AppUrls.getMatches,
        method: HttpMethod.get,
        includeHeaders: true,
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<MapSD> getAllGift() async {
    try {
      return await services.sendHttpRequest(
        url: AppUrls.getAllGift,
        method: HttpMethod.get,
        includeHeaders: true,
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<MapSD> getAllMessages(String roomId) async {
    var url = AppUrls.getAllMessages.toString() + roomId;
    print("---->>> getAllMessages URL: $url");
    try {
      return await services.sendHttpRequest(
        url: Uri.parse(url),
        method: HttpMethod.get,
        includeHeaders: true,
      );
    } catch (e) {
      rethrow;
    }
  }
 
  Future<MapSD> buyGift(MapSD body) async {
    try {
      return await services.sendHttpRequest1(
          url: AppUrls.buyGift,
          method: HttpMethod.post,
          useToken: true,
          body: body);
    } catch (e) {
      rethrow;
    }
  }
}
