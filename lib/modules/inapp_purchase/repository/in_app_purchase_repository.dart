import 'package:hooha/data/datasources/remote/network_api_service.dart';
import 'package:hooha/utils/constants/app_urls.dart';
import 'package:hooha/utils/constants/enum.dart'; 

class InAppPurchaseRepository {
  final NetworkApiServices networkApiServices = NetworkApiServices();

  // Verify Purchase Plan Api
  Future<MapSD> verifyPurchasePlanGoogle(MapSD body) async {
    try {
      final response = await networkApiServices.sendHttpRequest11(
        url: AppUrls.verifyPurchasePlanGoogle,
        method: HttpMethod.post,
        body: body,
        useToken: true,
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }

  // Verify Purchase Plan Api
  Future<MapSD> verifyPurchasePlanIOS(MapSD body) async {
    try {
      final response = await networkApiServices.sendHttpRequest11(
        url: AppUrls.verifyPurchasePlanIOS,
        method: HttpMethod.post,
        body: body,
        useToken: true,
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }


  // Boost profile api
  Future<MapSD> boostProfile(MapSD body) async {
    try {
      final response = await networkApiServices.sendHttpRequest11(
        url: AppUrls.boostProfile,
        method: HttpMethod.post,
        body: body,
        useToken: true,
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }

    Future<MapSD> purchasePlan(MapSD body) async {
    try {
      final response = await networkApiServices.sendHttpRequest11(
        url: AppUrls.purchasePlan,
        method: HttpMethod.post,
        body: body,
        useToken: true,
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }
}
