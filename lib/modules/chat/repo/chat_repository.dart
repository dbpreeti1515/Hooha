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

  // Block user api
  Future<MapSD> blockUser(MapSD body) async {
    try {
      return await services.sendHttpRequest1(
        url: AppUrls.blockUser,
        method: HttpMethod.post,
        body: body,
        useToken: true,
      );
    } catch (e) {
      rethrow;
    }
  }

  // unblock user api
  Future<MapSD> unblockUser(MapSD body) async {
    try {
      return await services.sendHttpRequest1(
        url: AppUrls.unblockUser,
        method: HttpMethod.post,
        body: body,
        useToken: true,
      );
    } catch (e) {
      rethrow;
    }
  }

  // report user api
  Future<MapSD> reportUser(MapSD body) async {
    try {
      return await services.sendHttpRequest1(
        url: AppUrls.reportUser,
        method: HttpMethod.post,
        body: body,
        useToken: true,
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<MapSD> surpriseGiftTapped() async {
    try {
      return await services.sendHttpRequest1(
        url: AppUrls.randomGift,
        method: HttpMethod.get,
        useToken: true,
      );
    } catch (e) {
      rethrow;
    }
  }
}
