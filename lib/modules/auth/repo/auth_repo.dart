import '../../../data/datasources/remote/network_api_service.dart';
import '../../../utils/constants/app_urls.dart';
import '../../../utils/constants/enum.dart';

class AuthRepo {
  NetworkApiServices services = NetworkApiServices();

  // Login
  Future<MapSD> login(MapSS body) async {
    try {
      return await services.sendHttpRequest(
        url: AppUrls.login,
        method: HttpMethod.post,
        body: body,
        includeHeaders: false,
      );
    } catch (e) {
      rethrow;
    }
  }

  // Signup
  Future<MapSD> signup(MapSS body) async {
    try {
      return await services.sendHttpRequest(
        url: AppUrls.signup,
        method: HttpMethod.post,
        body: body,
        includeHeaders: false,
      );
    } catch (e) {
      rethrow;
    }
  }

  // Change Password
  Future<MapSD> forgetPassword(MapSS data) async {
    try {
      return await services.sendHttpRequest(
        url: AppUrls.forgotPassword,
        method: HttpMethod.post,
        body: data,
        includeHeaders: false,
      );
    } catch (e) {
      rethrow;
    }
  }

  // otp verification
  Future<MapSD> otpVerification(MapSS data) async {
    try {
      return await services.sendHttpRequest(
        url: AppUrls.verifyOtp,
        method: HttpMethod.post,
        body: data,
        includeHeaders: false,
      );
    } catch (e) {
      rethrow;
    }
  }

    // otp verification
  Future<MapSD> forgetPasswordOtpVerification(MapSS data) async {
    try {
      return await services.sendHttpRequest(
        url: AppUrls.verifyForgetOtp,
        method: HttpMethod.post,
        body: data,
        includeHeaders: false,
      );
    } catch (e) {
      rethrow;
    }
  }

  // otp verification
  Future<MapSD> socialLogin(MapSS data) async {
    try {
      return await services.sendHttpRequest(
        url: AppUrls.socialLogin,
        method: HttpMethod.post,
        body: data,
        includeHeaders: false,
      );
    } catch (e) {
      rethrow;
    }
  }

  // // Change Password
  // Future<void> changePassword(MapSS data) async {
  //   try {
  //      await services.sendHttpRequest(
  //       url: AppUrls.changePassword,
  //       method: HttpMethod.post,
  //       body: data,
  //     );
  //   } catch (e) {
  //     rethrow;
  //   }
  // }

  // Reset Password
  Future<MapSD> resetPassword(MapSS data) async {
    try {
      return await services.sendHttpRequest(
        url: AppUrls.resetPassword,
        method: HttpMethod.post,
        body: data,
        includeHeaders: false,
      );
    } catch (e) {
      rethrow;
    }
  }

  // Logout
  Future<void> logout(MapSS body) async {
    try {
      await services.sendHttpRequest(
        url: AppUrls.logout,
        method: HttpMethod.post,
        body: body,
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<void> refreshToken(MapSS body) async {
    try {
      await services.sendHttpRequest(
        url: AppUrls.refreshToken,
        method: HttpMethod.post,
        body: body,
      );
    } catch (e) {
      rethrow;
    }
  }
}
