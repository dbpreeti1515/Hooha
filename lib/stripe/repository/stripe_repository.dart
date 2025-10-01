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

  // Purchase Plan Api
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

  // Sending payment status to server 
    Future<MapSD> paymentStatus(MapSD body) async {
    try {
      final response = await networkApiServices.sendHttpRequest11(
        url: AppUrls.paymentStatus,
        method: HttpMethod.put,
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
}
