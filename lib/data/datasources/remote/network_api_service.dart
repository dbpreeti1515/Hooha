import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import '../../../routes/app_pages.dart';
import '../../../utils/constants/app_sizer.dart';
import '../../../utils/constants/enum.dart';
import '../local/user_prefrence.dart';
import '../../exceptions/app_exception.dart';

typedef MapSS = Map<String, String>;
typedef MapSD = Map<String, dynamic>;

class NetworkApiServices {
  // Public method to send HTTP requests
  Future<MapSD> sendHttpRequest({
    required Uri url,
    required HttpMethod method,
    MapSS? body,
    MapSS? queryParams,
    Map<String, XFile>? files,
    String? id,
    bool includeHeaders = true,
  }) async {
    // Process URL with ID and query parameters
    final processedUrl = _buildUrl(url, id, queryParams);

    try {
      if (files != null && files.isNotEmpty) {
        // Handle file upload requests
        print("^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^");
        return await _sendMultipartRequest(
          url: processedUrl,
          method: method,
          body: body,
          files: files,
          includeHeaders: includeHeaders,
        );
      } else {
        // Handle regular requests
        return await _sendRegularRequest(
          url: processedUrl,
          method: method,
          body: body,
          includeHeaders: includeHeaders,
        );
      }
    } on SocketException {
      Fluttertoast.showToast(msg: "No Internet Connection");
      throw FetchDataException("No Internet Connection");
    } on TimeoutException {
      throw FetchDataException("Request timed out. Please try again later.");
    }
  }

  // Private helper to build URL with ID and query parameters
  Uri _buildUrl(Uri url, String? id, MapSS? queryParams) {
    if (id != null && id.isNotEmpty) {
      final pathWithId = '${url.path}/$id';
      url = url.replace(path: pathWithId);
    }
    return queryParams != null
        ? Uri.https(url.authority, url.path, queryParams)
        : url;
  }

  // Private method to send regular HTTP requests
  Future<MapSD> _sendRegularRequest({
    required Uri url,
    required HttpMethod method,
    MapSS? body,
    bool includeHeaders = true,
  }) async {
    final request = _createRequest(url, method, body);
    log("request: $request");
    if (includeHeaders) {
      final headers = await UserPreferences().getHeader();
      print("------------HEADER = -------${headers}");
      request.headers.addAll(headers);
    } else {
      request.headers.addAll({'Content-Type': 'application/json','Accept': 'application/json'});
    }

    print("Headers: ${request.headers}");
    final response = await _sendAndHandleRequest(request);
    return errorHandling(response,AppSizer.context);
  }

  // Private method to send multipart requests
  Future<MapSD> _sendMultipartRequest({
    required Uri url,
    required HttpMethod method,
    MapSS? body,
    required Map<String, XFile> files,
    bool includeHeaders = true,
  }) async {

    final request = http.MultipartRequest(method.name.toUpperCase(), url);

    // Add fields to the request
    if (body != null) {
      request.fields.addAll(body);

    }

    // Add files to the request
    for (var entry in files.entries) {
      final file = entry.value;
      final fileStream = http.ByteStream(file.openRead());
      final fileLength = await file.length();
      final multipartFile = http.MultipartFile(
        entry.key,
        fileStream,
        fileLength,
        filename: file.path.split('/').last,
      );
      print("(((((((((((((((+++++++++++++++)))))))))))))))");
      request.files.add(multipartFile);
      print("filesInserted---$files");
    }

    // Add headers
    if (includeHeaders) {
      final headers = await UserPreferences().getHeader();
      request.headers.addAll(headers);
    } else {
      request.headers.addAll({'Accept': 'application/json'});
    }

    final response = await _sendAndHandleRequest(request);
    print(response.statusCode);
    print(response.body);
    print("&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&");
    return handleApiResponse(response);
  }

  // Private helper to create a request for regular HTTP methods
  http.Request _createRequest(Uri url, HttpMethod method, MapSS? body) {
    final request = http.Request(method.name.toUpperCase(), url);
    if (body != null) {
      print(body);
      print("##########################");
      request.body = jsonEncode(body);
    }
    return request;
  }

  // Private helper to send the request and handle streaming
  Future<http.Response> _sendAndHandleRequest(http.BaseRequest request) async {

    final streamedResponse = await request.send().timeout(const Duration(seconds: 30));
    return await http.Response.fromStream(streamedResponse);
  }







  Future sendHttpRequest1({
    required Uri url,
    required HttpMethod method,
    Map<String, dynamic>? body,
    Map<String, dynamic>? queryParams,
    String? id,
    bool useToken = false,
  }) async
  {
    if (id != null) {
      url = Uri.parse("$url/$id");
    }

    print('url: $url');

    final uri = queryParams != null && queryParams.isNotEmpty
        ? url.replace(queryParameters: {...url.queryParameters, ...queryParams})
        : url;
    print(uri);
    print("(((((((((((((((((((((((((((((((((((((object)))))))))))))))))))))))))))))))))))))");
    if (body != null) log("body : $body : ${uri.path}");

    dynamic responseJson;

    print(useToken);
    final getHeader = await UserPreferences().getHeader1(useToken);
    print(getHeader);
    try {
      late final http.Request request;
      switch (method) {
        case HttpMethod.get:
          request = http.Request('GET', uri);
          request.headers.addAll(getHeader);
          break;
        case HttpMethod.post:
          request = http.Request('POST', uri);
          if (body != null) {
            print("Request body before encoding: $body");

            request.body = jsonEncode(body); // Encode body as JSON
          }
          request.headers.addAll({
            ...getHeader,
            "Content-Type": "application/json", // Use JSON content-type
          });
          break;

        case HttpMethod.put:
          request = http.Request('PUT', uri);
          request.body = jsonEncode(body); // Encode body as JSON
          request.headers.addAll(getHeader);
          break;

        case HttpMethod.delete:
          request = http.Request('DELETE', uri);
          if (body != null) {
            request.body = jsonEncode(body); // Encode body as JSON
          }
          request.headers.addAll(getHeader);
          break;
      }

      print("Header: ${request.headers}");

      http.StreamedResponse streamedResponse = await request.send().timeout(const Duration(seconds: 30));

      http.Response response = await http.Response.fromStream(streamedResponse);
      print("response : $body :${uri.path}");
      print(response.statusCode);
      print(
          "responseJson ---------------------------- ${response.body} resssssssssssssssss");
      ///response handle
      responseJson = errorHandling(response,AppSizer.context);
      print("response : ${response.statusCode} : ${response.request!.url.path}");
      print(
          "responseJson ---------------------------- $responseJson resssssssssssssssss");
      return responseJson;
    } on SocketException {
      print("responseJson -----------------444444----------- ${responseJson} resssssssssssssssss");

      throw FetchDataException("No Internet Connection");
    } on TimeoutException {
      print("responseJson -----------------555555555----------- ${responseJson} resssssssssssssssss");

      throw FetchDataException("Request timed out. Please try again later.");
    }
    catch (e) {
      print("responseJson -----------------66666666666----------- ${e.toString()} resssssssssssssssss");
      throw FetchDataException(e.toString());
    }
  }
  Map<String, dynamic> errorHandling(http.Response response,BuildContext context) {
    UserPreferences userPreferences = UserPreferences();
    final code = response.statusCode;
    dynamic responseJson = code != 500 ? jsonDecode(response.body) : null;
    print("-----------responseJson $responseJson  $code");
    switch (response.statusCode) {
      case 200:
        return responseJson;
      case 201:
        return responseJson;
      case 400:
        if (responseJson is Map<String, dynamic> &&
            responseJson.containsKey('message')) {
          Fluttertoast.showToast(msg: responseJson['message']);
        }
        return responseJson;
      case 401:
        if (responseJson is Map<String, dynamic> &&
            responseJson.containsKey('message')) {
          userPreferences.removeToken();
          userPreferences.removeDeviceToken();
          // userPreferences.removeIsLoggedIn();
          // userPreferences.removeUserData();
          // context.push(AppRoutes.SIGNIN_SCREEN);
          Fluttertoast.showToast(msg: responseJson['message']);
        }
        return responseJson;
      case 403:
        return responseJson;
      case 404:
        throw ApiException(responseJson['message']);
      case 500:
        throw InternalSeverException("");
      default:
        return responseJson;
    }
  }










  MapSD handleApiResponse(http.Response response) {
    try {
      final statusCode = response.statusCode;
      final responseJson = statusCode != 500 ? jsonDecode(response.body) : null;

      if (kDebugMode) {
        print("responseBody: ${response.body}");
      }

      if (statusCode >= 200 && statusCode < 300) {
        return responseJson; // ✅ Successful response
      } else if (statusCode >= 400 && statusCode < 500) {
        if (responseJson != null && responseJson.containsKey('message')) {
          final dynamic message = responseJson['message'];

          String errorMessage = "An error occurred.";

          // ✅ If message is a list, join into a single string
          if (message is List && message.isNotEmpty) {
            errorMessage = message.join("\n");
          } else if (message is String) {
            errorMessage = message;
          }

          // 🔥 Show error message
          Fluttertoast.showToast(msg: errorMessage);
          throw ApiException(errorMessage);
        } else {
          throw ApiException("An error occurred. Status code: $statusCode");
        }
      } else if (statusCode == 500) {
        throw InternalSeverException(
            "Internal server error. Please try again.");
      } else {
        throw Exception("Unexpected error. Status code: $statusCode");
      }
    } catch (e) {
      throw FetchDataException("Failed to process response: ${e.toString()}");
    }
  }
}


