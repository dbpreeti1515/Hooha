import 'package:image_picker/image_picker.dart';
import '../../../data/datasources/remote/network_api_service.dart';
import '../../../utils/constants/app_urls.dart';
import '../../../utils/constants/enum.dart';

class RegistrationRepo {
  NetworkApiServices services = NetworkApiServices();

  // DOB API
  Future<MapSD> dobApi(MapSS body) async {
    try {
      return await services.sendHttpRequest(
        url: AppUrls.dobApi,
        method: HttpMethod.post,
        body: body,
        includeHeaders: true,
      );
    } catch (e) {
      rethrow;
    }
  }

  // Personal Details API
  Future<MapSD> createProfile({
    required MapSS body,
    // required Map<String, List<XFile>> files,
    required List<Map<String, String>> files,
    required List<String> hobbies,
  }) async {
    try {
      print("Repository ----- body: $body");
      print("Repository ----- hobbies: $hobbies");
      // print("Repository ----- files count: ${files['images']?.length ?? 0}");
      return await services.sendHttpRequest0(
        url: AppUrls.createProfile,
        method: HttpMethod.post,
        body: body,
        files: files,
        values: hobbies,
        useToken: true,
      );
    } catch (e,s) {
      print("🚨 Repository error: $e");
      // print("🚨 Repository stack Trace: $s");
      rethrow;
    }
  }
}



