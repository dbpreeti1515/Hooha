import 'package:hooha/data/datasources/remote/network_api_service.dart';
import 'package:hooha/utils/constants/app_urls.dart';

import '../../utils/constants/enum.dart';

class StripeRepository {
  final NetworkApiServices networkApiServices = NetworkApiServices();

  // create payment intent api
  Future<MapSD> createPaymentIntent(MapSD body) async {
    try {
      final response = await networkApiServices.sendHttpRequest11(
        url: AppUrls.createPaymentIntent,
        method: HttpMethod.post,
        body: body,
        useToken: true,
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }


  // Apply coupon api
    Future<MapSD> applyCoupon(MapSD body) async {
    try {
      final response = await networkApiServices.sendHttpRequest11(
        url: AppUrls.applyCoupon,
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
