import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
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
    Map<String, List<XFile>>? files,
    String? id,
    bool includeHeaders = true,
    List<String>? values,
  }) async {
    // Process URL with ID and query parameters
    final processedUrl = _buildUrl(url, id, queryParams);

    try {
      if (files != null && files.isNotEmpty ||
          values != null && values.isNotEmpty) {
        // Handle file upload requests
        print("^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^");
        return await _sendMultipartRequest(
          url: processedUrl,
          method: method,
          body: body,
          files: files,
          includeHeaders: includeHeaders,
          values: values,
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
    print("bodyyyyyyyyy------ $body");
    if (includeHeaders) {
      final headers = await UserPreferences().getHeader();
      print("------------HEADER = -------${headers}");
      request.headers.addAll(headers);
    } else {
      request.headers.addAll(
          {'Content-Type': 'application/json', 'Accept': 'application/json'});
    }

    print("Headers: ${request.headers}");
    final response = await _sendAndHandleRequest(request);
    return errorHandling(response);
  }

  /// Private method to send multipart requests
  // Future<MapSD> _sendMultipartRequest({
  //   required Uri url,
  //   required HttpMethod method,
  //   MapSS? body,
  //   required Map<String, XFile> files,
  //   bool includeHeaders = true,
  // }) async {
  //
  //   final request = http.MultipartRequest(method.name.toUpperCase(), url);
  //
  //   // Add fields to the request
  //   if (body != null) {
  //     request.fields.addAll(body);
  //
  //   }
  //
  //   // Add files to the request
  //   for (var entry in files.entries) {
  //     final file = entry.value;
  //     final fileStream = http.ByteStream(file.openRead());
  //     final fileLength = await file.length();
  //     final multipartFile = http.MultipartFile(
  //       entry.key,
  //       fileStream,
  //       fileLength,
  //       filename: file.path.split('/').last,
  //     );
  //     print("(((((((((((((((+++++++++++++++)))))))))))))))");
  //     request.files.add(multipartFile);
  //     print("filesInserted---$files");
  //   }
  //
  //   // Add headers
  //   if (includeHeaders) {
  //     final headers = await UserPreferences().getHeader();
  //     request.headers.addAll(headers);
  //   } else {
  //     request.headers.addAll({'Accept': 'application/json'});
  //   }
  //
  //   final response = await _sendAndHandleRequest(request);
  //   print(response.statusCode);
  //   print(response.body);
  //   print("&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&");
  //   return handleApiResponse(response);
  // }

  /// UPDATED BY T
  Future<MapSD> _sendMultipartRequest({
    required Uri url,
    required HttpMethod method,
    MapSS? body,
    required Map<String, List<XFile>>?
        files, // now supports multiple files per field
    bool includeHeaders = true,
    List<String>? values,
  }) async {
    try {
      final request = http.MultipartRequest(method.name.toUpperCase(), url);

      if (body != null) {
        body.forEach((key, value) {
          request.fields[key] = value;
        });
      }

      // Add hobbies as individual fields or as array notation
      if (values != null && values.isNotEmpty) {
        // Option 1: Send as comma-separated string
        // request.fields['hobbies'] = hobbies.join(',');

        // Option 2: If API expects array notation, uncomment below and comment above
        for (int i = 0; i < values.length; i++) {
          print("values[$i] = ${values[i]}");
          request.fields['hobbies[$i]'] = values[i];
        }

        print(".............${request.fields} fields");
        // Option 3: If API expects multiple fields with same name, uncomment below
        // for (String hobby in hobbies) {
        //   request.fields['hobbies[]'] = hobby;
        // }

        // 🔹 Optional: If backend expects multiple `hobbies` keys (like array), use this:
        // for (var hobby in values) {
        //   request.fields.addAll({'hobbies': hobby});
        // }
      }

      // Add multiple files for each field
      if (files != null) {
        print(
            "CODE IN _sendMultipartRequest in files!=null condition and the files: $files");
        // Old one
        // for (var entry in files.entries) {
        //   for (var file in entry.value) {
        //     final fileStream = http.ByteStream(file.openRead());
        //     final fileLength = await file.length();
        //     final multipartFile = http.MultipartFile(
        //       entry.key,
        //       fileStream,
        //       fileLength,
        //       filename: file.path
        //           .split('/')
        //           .last,
        //     );
        //     request.files.add(multipartFile);
        //   }
        // }

        // New one
        for (var entry in files.entries) {
          print(" ----entry.key: ${entry.key}");
          for (var file in entry.value) {
            final fileStream = http.ByteStream(file.openRead());
            final fileLength = await file.length();

            print(" ----fileStream: $fileStream");
            print(" ----fileLength: $fileLength");

            final multipartFile = http.MultipartFile(
              entry.key,
              fileStream,
              fileLength,
              filename: file.path.split('/').last,
            );

            print(" ----multipartFile: $multipartFile");

            request.files.add(multipartFile);
          }
        }
      }

      // Add headers
      if (includeHeaders) {
        final headers = await UserPreferences().getHeader();
        headers.remove('Content-Type');
        print("------------HEADER-------${headers}");
        request.headers.addAll(headers);
      } else {
        request.headers.addAll({'Accept': 'application/json'});
      }

      // 📢 LOG FINAL PAYLOAD FOR DEBUGGING
      print("🎯 FINAL MULTIPART FIELDS SENT:");
      request.fields.forEach((key, value) {
        print("   Field: $key = $value");
      });

      print("📂📂 FILES ATTACHED:");
      request.files.forEach((file) {
        print(
            "   File field: ${file.field}, Name: ${file.filename}, Size: ${file.length}");
      });

      // Log all fields and files being sent
      print("Multipart Request Fields: ${request.fields}");
      print(
          "Multipart Request Files: ${request.files.map((f) => '${f.field}: ${f.filename}').toList()}");

      final response = await _sendAndHandleRequest(request);
      return handleApiResponse(response);
    } catch (e, s) {
      print("Error sending multipart request: $e ---- $s");
      rethrow;
    }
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
    final streamedResponse =
        await request.send().timeout(const Duration(seconds: 30));
    return await http.Response.fromStream(streamedResponse);
  }

  Future sendHttpRequest1({
    required Uri url,
    required HttpMethod method,
    Map<String, dynamic>? body,
    Map<String, dynamic>? queryParams,
    List<Map<String, dynamic>>? files, // Added: files support
    Map<String, String>? headers, // Added: custom headers
    String? id,
    bool useToken = false,
    bool useFormData = false, // Added: form-data toggle
  }) async {
    // Connectivity check
    var connectivityResult = await (Connectivity().checkConnectivity());
    if (connectivityResult == ConnectivityResult.none) {
      throw FetchDataException(
          "No Internet Connection. Please check your network settings.");
    }

    if (id != null) {
      url = Uri.parse("$url/$id");
    }
    print('url: $url');

    final uri = queryParams != null && queryParams.isNotEmpty
        ? url.replace(queryParameters: {...url.queryParameters, ...queryParams})
        : url;
    print(":globe_with_meridians: Full URI: $uri");

    dynamic responseJson;
    final getHeader = await UserPreferences().getHeader1(useToken);

    // Merge default + custom headers
    final mergedHeaders = {
      ...getHeader,
      if (headers != null) ...headers,
    };
    print(":package: Headers: $mergedHeaders");

    try {
      http.BaseRequest request;

      // Multipart case (form-data or files)
      if ((files != null && files.isNotEmpty) || useFormData) {
        if (method == HttpMethod.get) {
          throw FetchDataException(
              "GET method is not supported for multipart requests.");
        }
        print(':file_folder: Preparing Multipart Request...');
        http.MultipartRequest multipartRequest =
            http.MultipartRequest(method.name, uri)
              ..headers.addAll(mergedHeaders);

        // Add fields
        if (body != null) {
          body.forEach((key, value) {
            multipartRequest.fields[key] = value.toString();
          });
        }

        // Add files
        if (files != null) {
          for (var fileMap in files) {
            for (var entry in fileMap.entries) {
              final key = entry.key;
              final path = entry.value;
              print(
                  ":frame_with_picture: Adding file to multipart - key: $key, path: $path");
              multipartRequest.files
                  .add(await http.MultipartFile.fromPath(key, path));
            }
          }
        }

        print(":receipt: Multipart Fields: ${multipartRequest.fields}");
        request = multipartRequest;
      } else {
        // JSON request
        print(':outbox_tray: Preparing JSON Request...');
        http.Request httpRequest = http.Request(method.name, uri)
          ..headers.addAll(mergedHeaders);

        if (method != HttpMethod.get && body != null) {
          httpRequest.headers["Content-Type"] = "application/json";
          httpRequest.body = jsonEncode(body);
          print(":receipt: JSON Body: ${httpRequest.body}");
        }
        request = httpRequest;
      }

      print(":rocket: Sending ${method.name} request to: $uri");

      http.StreamedResponse streamedResponse =
          await request.send().timeout(const Duration(seconds: 30));
      http.Response response = await http.Response.fromStream(streamedResponse);

      print(":mailbox_with_mail: Status Code: ${response.statusCode}");
      print(":incoming_envelope: Raw Response Body: ${response.body}");

      responseJson = errorHandling(response);
      print(":white_check_mark: Parsed Response JSON: $responseJson");

      return responseJson;
    } on SocketException {
      throw FetchDataException("No Internet Connection");
    } on TimeoutException {
      throw FetchDataException("Request timed out. Please try again later.");
    } catch (e) {
      print(':x: Error occurred: $e');
      throw FetchDataException(e.toString());
    }
  }

  // error handling method
  Map<String, dynamic> errorHandling(
    http.Response response,
  ) {
    //BuildContext context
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

  // To handle the api response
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
    } catch (e, s) {
      print("ERROR in handle response stack--- $s");
      throw FetchDataException("Failed to process response: ${e.toString()}");
    }
  }

  // NEW METHOD
  Future sendHttpRequest0({
    required Uri url,
    required HttpMethod method,
    Map<String, dynamic>? body,
    Map<String, dynamic>? queryParams,
    List<Map<String, dynamic>>? files, // List of file maps
    // List<Map<String, String>>? files, // Your current structure
    Map<String, String>? headers,
    String? id,
    bool useToken = false,
    List<String>? values,
  }) async {
    var connectivityResult = await (Connectivity().checkConnectivity());

    // connection
    if (connectivityResult == ConnectivityResult.none) {
      throw FetchDataException(
          "No Internet Connection. Please check your network settings.");
    }

    if (id != null) {
      url = Uri.parse('$url/$id');
      log('👉👉👉 Final URL with ID: $url');
    }

    final uri = queryParams != null && queryParams.isNotEmpty
        ? url.replace(queryParameters: {...url.queryParameters, ...queryParams})
        : url;

    log('~~~~~~~~~~ Full URI: $uri');

    final getHeader = await UserPreferences().getHeader();

    getHeader.remove('Content-Type');

    log('➡➡➡➡➡➡➡➡➡➡➡➡ Headers: $getHeader');

    try {
      http.BaseRequest request;

      final request1 = http.MultipartRequest(method.name.toUpperCase(), url);

      // Values logic like hobbies
      // Add hobbies as individual fields or as array notation
      if (values != null && values.isNotEmpty) {
        for (int i = 0; i < values.length; i++) {
          log("..values[$i] = ${values[i]}");
          request1.fields['hobbies[$i]'] = values[i];
        }
        log(".............${request1.fields} fields");
      }

      if (files != null && files.isNotEmpty) {
        log('~~~~~~~ Preparing Multipart Request...');
        if (method == HttpMethod.get) {
          throw FetchDataException(
              "GET method is not supported for multipart requests.");
        }
        http.MultipartRequest multipartRequest =
            http.MultipartRequest(method.name, uri)..headers.addAll(getHeader);
        if (body != null) {
          body.forEach((key, value) {
            multipartRequest.fields[key] = value.toString();
          });
        }
        for (var fileMap in files) {
          for (var entry in fileMap.entries) {
            final key = entry.key;
            final path = entry.value;
            log("➡➡➡➡➡➡➡➡➡➡➡➡ Adding file to multipart - key: $key, path: $path");
            multipartRequest.files
                .add(await http.MultipartFile.fromPath(key, path));
          }
        }
        // for (var file in files) {
        //   String key = file.keys.first;
        //   String path = file.values.first;
        //   print(":frame_with_picture: Adding file to multipart - key: $key, path: $path");
        //   multipartRequest.files
        //       .add(await http.MultipartFile.fromPath(key, path));
        // }

        log("!!!!!!!!!! Multipart Fields: ${multipartRequest.fields}");
        request = multipartRequest;
      } else {
        log('........ Preparing JSON Request...');
        http.Request httpRequest = http.Request(method.name, uri)
          ..headers.addAll(getHeader);
        if (method != HttpMethod.get && body != null) {
          httpRequest.headers["Content-Type"] = "application/json";
          httpRequest.body = jsonEncode(body);
          log("-------- JSON Body: ${httpRequest.body}");
        }
        request = httpRequest;
      }
      log("🚀🚀 Sending ${method.name} request to: $uri");
      http.StreamedResponse streamedResponse =
          await request.send().timeout(const Duration(seconds: 30));
      http.Response response = await http.Response.fromStream(streamedResponse);

      log("➡➡➡➡➡➡ Status Code: ${response.statusCode}");
      log("🛒🛒 Raw Response Body: ${response.body}");

      dynamic responseJson = errorHandling(response);
      log("---------- Parsed Response JSON: $responseJson");
      return responseJson;
    } on SocketException {
      throw FetchDataException("No Internet Connection");
    } on TimeoutException {
      throw FetchDataException("Request timed out. Please try again later.");
    } catch (e, s) {
      print('⚡⚡ Error occurred: $e');
      print('⚡⚡ Headers received (if any): ${HttpHeaders.responseHeaders}');
      print('⚡⚡ STACK: $s');
      throw FetchDataException(e.toString());
    }
  }

  // MAIN
  Future sendHttpRequest11({
    required Uri url,
    required HttpMethod method,
    Map<String, dynamic>? body,
    Map<String, dynamic>? queryParams,
    List<Map<String, dynamic>>? files, // List of file maps
    String? id,
    bool useToken = false,
  }) async {
    var connectivityResult = await (Connectivity().checkConnectivity());
    if (connectivityResult == ConnectivityResult.none) {
      throw FetchDataException(
          "No Internet Connection. Please check your network settings.");
    }

    if (id != null) {
      url = Uri.parse('$url/$id');
    }

    print('url: $url');

    final uri = queryParams != null && queryParams.isNotEmpty
        ? url.replace(queryParameters: {...url.queryParameters, ...queryParams})
        : url;
    print(uri);

    final getHeader = await UserPreferences().getHeader();
    print(getHeader);

    try {
      http.BaseRequest request;

      if (files != null && files.isNotEmpty) {
        if (method == HttpMethod.get) {
          throw FetchDataException(
              "GET method is not supported for multipart requests.");
        }
        http.MultipartRequest multipartRequest =
            http.MultipartRequest(method.name, uri)..headers.addAll(getHeader);

        if (body != null) {
          body.forEach((key, value) {
            multipartRequest.fields[key] = value.toString();
          });
        }

        for (var file in files) {
          String key = file.keys.first;
          String value = file.values.first;
          multipartRequest.files
              .add(await http.MultipartFile.fromPath(key, value));
        }

        // multipartRequest.files.add(await http.MultipartFile.fromPath("images", files[0]["image"]));

        request = multipartRequest;
      } else {
        // Handle regular requests (GET, POST, PUT, DELETE with JSON body)
        http.Request httpRequest = http.Request(method.name, uri)
          ..headers.addAll(getHeader);

        if (method != HttpMethod.get && body != null) {
          httpRequest.headers["Content-Type"] = "application/json";
          httpRequest.body = jsonEncode(body);
        }
        request = httpRequest;
      }

      http.StreamedResponse streamedResponse =
          await request.send().timeout(const Duration(seconds: 30));
      http.Response response = await http.Response.fromStream(streamedResponse);
      print(response.statusCode);
      print("responseJson ---------------------------- ${response.body}");

      dynamic responseJson = errorHandling(response);
      print("responseJson ---------------------------- $responseJson");
      return responseJson;
    } on SocketException {
      throw FetchDataException("No Internet Connection");
    } on TimeoutException {
      throw FetchDataException("Request timed out. Please try again later.");
    } catch (e, s) {
      print('⚡⚡ Error occurred: $s');

      print(HttpHeaders.responseHeaders);
      print(e);
      throw FetchDataException(e.toString());
    }
  }
}
