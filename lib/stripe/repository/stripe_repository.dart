import 'package:hooha/data/datasources/remote/network_api_service.dart';
import 'package:hooha/utils/constants/app_urls.dart';

import '../../utils/constants/enum.dart';

class StripeRepository {
  final NetworkApiServices networkApiServices = NetworkApiServices();

  // create payment intent api
  Future<MapSD> createPaymentIntent() async {
    try {
      final response = await networkApiServices.sendHttpRequest11(
        url: AppUrls.likeApi,
        method: HttpMethod.post,
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }
}
