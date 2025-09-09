import 'package:hooha/data/datasources/remote/network_api_service.dart';
import 'package:hooha/utils/constants/app_urls.dart';
import 'package:hooha/utils/constants/enum.dart'; 

class ImageVerificationRepository {
  final NetworkApiServices networkApiServices = NetworkApiServices();


  // Post api to enroll session
  Future<MapSD> enrollSession(MapSS body) async {
    return networkApiServices.sendHttpRequest(
      url: AppUrls.likeApi,
      method: HttpMethod.post,
      body: body,
    );
  }

  // Post api to verify the images
  Future<MapSD> verifySession(MapSS body) async {
    return networkApiServices.sendHttpRequest(
      url: AppUrls.likeApi,
      method: HttpMethod.post,
      body: body,
    );
  }

  // Post api for the final webhook status
  Future<MapSD> finalWebhook(MapSS body) async {
    return networkApiServices.sendHttpRequest(
      url: AppUrls.likeApi,
      method: HttpMethod.post,
      body: body,
    );
  }

}