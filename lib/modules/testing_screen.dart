import 'package:flutter/material.dart';

class TestingScreen extends StatefulWidget {
  const TestingScreen({super.key});

  @override
  _SubscriptionScreenState createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<TestingScreen> {
  // Initial selected index
  int selectedIndex = 1;

  // Define the gradient for the selected button
  final LinearGradient selectedGradient = LinearGradient(
    colors: [Color(0xFF48ABFF), Color(0xFFF44691)],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  // Define the gradient for the unselected buttons
  final LinearGradient unselectedGradient = LinearGradient(
    colors: [
      Colors.transparent,
      Colors.transparent,
    ],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0B022C),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: Color(0xff292143),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildSubscriptionButton(
                title: '1 Month',
                index: 0,
              ),
              SizedBox(width: 15),
              _buildSubscriptionButton(
                title: '3 Months',
                index: 1,
              ),
              SizedBox(width: 15),
              _buildSubscriptionButton(
                title: '6 Months',
                index: 2,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Function to build each button
  Widget _buildSubscriptionButton({required String title, required int index}) {
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedIndex = index; // Update the selected index
        });
      },
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 12, horizontal: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          gradient:
              selectedIndex == index ? selectedGradient : unselectedGradient,
        ),
        child: Text(
          title,
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

// class NetworkApiServices {
//   // Public method to send HTTP requests
//   Future<MapSD> sendHttpRequest({
//     required Uri url,
//     required HttpMethod method,
//     MapSS? body,
//     MapSS? queryParams,
//     Map<String, XFile>? files,
//     String? id,
//     bool includeHeaders = true,
//     bool showToastOnError = true,
//   }) async {
//     // Process URL with ID and query parameters
//     final processedUrl = _buildUrl(url, id, queryParams);
//     log(":point_right: FINAL URL-----------------------: $processedUrl");
//     try {
//       if (files != null && files.isNotEmpty) {
//         // Handle file upload requests
//         return await _sendMultipartRequest(
//           url: processedUrl,
//           method: method,
//           body: body,
//           files: files,
//           includeHeaders: includeHeaders,
//           showToastOnError: showToastOnError,
//         );
//       } else {
//         // Handle regular requests
//         return await _sendRegularRequest(
//           url: processedUrl,
//           method: method,
//           body: body,
//           includeHeaders: includeHeaders,
//           showToastOnError: showToastOnError,
//         );
//       }
//     } on SocketException {
//       Fluttertoast.showToast(msg: "No Internet Connection");
//       throw FetchDataException("No Internet Connection");
//     } on TimeoutException {
//       Fluttertoast.showToast(msg: "Request timed out. Please try again later.");
//       throw FetchDataException("Request timed out. Please try again later.");
//     }
//   }
//   // Private helper to build URL with ID and query parameters
//   Uri _buildUrl(Uri url, String? id, MapSS? queryParams) {
//     if (id != null && id.isNotEmpty) {
//       final pathWithId = '${url.path}/$id';
//       url = url.replace(path: pathWithId);
//     }
//     return queryParams != null
//         ? Uri.https(url.authority, url.path, queryParams)
//         : url;
//   }
//   // Private method to send regular HTTP requests
//   Future<MapSD> _sendRegularRequest({
//     required Uri url,
//     required HttpMethod method,
//     MapSS? body,
//     bool includeHeaders = true,
//     bool showToastOnError = true,
//   }) async {
//     final request = _createRequest(url, method, body);
//     log("request: $request");
//     if (includeHeaders) {
//       final headers = await UserPreferences().getHeader();
//       request.headers.addAll(headers);
//     } else {
//       request.headers.addAll({'Accept': 'application/json'});
//     }
//     request.headers.log("Headers");
//     final response = await _sendAndHandleRequest(request);
//     // return handleApiResponse(response);
//     return handleApiResponse(response, showToastOnError: showToastOnError);
//   }
//
//   // Private method to send multipart requests
//   Future<MapSD> _sendMultipartRequest({
//     required Uri url,
//     required HttpMethod method,
//     MapSS? body,
//     required Map<String, XFile> files,
//     bool includeHeaders = true,
//     bool showToastOnError = true,
//   }) async {
//     final request = http.MultipartRequest(method.name.toUpperCase(), url);
//     // Add fields to the request
//     if (body != null) {
//       request.fields.addAll(body);
//     }
//     // Add files to the request
//     for (var entry in files.entries) {
//       final file = entry.value;
//       final fileStream = http.ByteStream(file.openRead());
//       final fileLength = await file.length();
//       final multipartFile = http.MultipartFile(
//         entry.key,
//         fileStream,
//         fileLength,
//         filename: file.path.split('/').last,
//       );
//       request.files.add(multipartFile);
//     }
//     // Add headers
//     if (includeHeaders) {
//       final headers = await UserPreferences().getHeader();
//       request.headers.addAll(headers);
//     } else {
//       request.headers.addAll({'Accept': 'application/json'});
//     }
//     final response = await _sendAndHandleRequest(request);
//     return handleApiResponse(response);
//   }
//
//   // Private helper to create a request for regular HTTP methods
//   http.Request _createRequest(Uri url, HttpMethod method, MapSS? body) {
//     final request = http.Request(method.name.toUpperCase(), url);
//     if (body != null) {
//       request.body = jsonEncode(body);
//       request.headers['Content-Type'] = 'application/json';
//     }
//     // if (body != null) {
//     //   if (method == HttpMethod.post || method == HttpMethod.delete) {
//     //     // request.bodyFields = body;
//     //     request.body = jsonEncode(body);
//     //     request.headers['Content-Type'] = 'application/json';
//     //   } else if (method == HttpMethod.put) {
//     //     request.body = json.encode(body);
//     //   }
//     // }
//     return request;
//   }
//   // Private helper to send the request and handle streaming
//   Future<http.Response> _sendAndHandleRequest(http.BaseRequest request) async {
//     final streamedResponse =
//     await request.send().timeout(const Duration(seconds: 30));
//     return await http.Response.fromStream(streamedResponse);
//   }
//   MapSD handleApiResponse(http.Response response,
//       {bool showToastOnError = true}) {
//     try {
//       final statusCode = response.statusCode;
//       final responseJson = statusCode != 500 ? jsonDecode(response.body) : null;
//       print("responseBody--------------------: ${response.body}");
//       if (statusCode >= 200 && statusCode < 300) {
//         print("responseBody--------------------: $statusCode");
//         return responseJson;
//       } else if (statusCode >= 400 && statusCode < 500) {
//         if (responseJson != null && responseJson.containsKey('message')) {
//           final dynamic message = responseJson['message'];
//           String errorMessage = "An error occurred.";
//           if (message is List && message.isNotEmpty) {
//             errorMessage = message.join("\n");
//           } else if (message is String) {
//             errorMessage = message;
//           }
//           // :fire: Show error message
//           // Fluttertoast.showToast(msg: errorMessage);
//           // :fire: Conditionally show toast
//           if (showToastOnError) {
//             Fluttertoast.showToast(msg: errorMessage);
//           }
//           throw ApiException(errorMessage);
//         } else {
//           throw ApiException("An error occurred. Status code: $statusCode");
//         }
//       } else if (statusCode == 500) {
//         throw InternalSeverException(
//             "Internal server error. Please try again.");
//       } else {
//         throw Exception("Unexpected error. Status code: $statusCode");
//       }
//     } catch (e) {
//       throw FetchDataException("Failed to process response: ${e.toString()}");
//     }
//   }
//
//
//   Future sendHttpRequest0({
//     required Uri url,
//     required HttpMethod method,
//     Map<String, dynamic>? body,
//     Map<String, dynamic>? queryParams,
//     List<Map<String, dynamic>>? files, // List of file maps
//     // List<Map<String, String>>? files, // Your current structure
//     Map<String, String>? headers,
//     String? id,
//     bool useToken = false,
//   }) async {
//     var connectivityResult = await (Connectivity().checkConnectivity());
//
//     // connection
//     if (connectivityResult == ConnectivityResult.none) {
//       throw FetchDataException(
//           "No Internet Connection. Please check your network settings.");
//     }
//
//
//     if (id != null) {
//       url = Uri.parse('$url/$id');
//       print(':paperclip: Final URL with ID: $url');
//     }
//
//
//     final uri = queryParams != null && queryParams.isNotEmpty
//         ? url.replace(queryParameters: {...url.queryParameters, ...queryParams})
//         : url;
//
//
//     print(':globe_with_meridians: Full URI: $uri');
//
//     final getHeader = await UserPreferences().getHeader();
//
//     print(':package: Headers: $getHeader');
//
//     try {
//       http.BaseRequest request;
//       if (files != null && files.isNotEmpty) {
//         print(':file_folder: Preparing Multipart Request...');
//         if (method == HttpMethod.get) {
//           throw FetchDataException(
//               "GET method is not supported for multipart requests.");
//         }
//         http.MultipartRequest multipartRequest =
//         http.MultipartRequest(method.name, uri)..headers.addAll(getHeader);
//         if (body != null) {
//           body.forEach((key, value) {
//             multipartRequest.fields[key] = value.toString();
//           });
//         }
//         for (var fileMap in files) {
//           for (var entry in fileMap.entries) {
//             final key = entry.key;
//             final path = entry.value;
//             print(":frame_with_picture: Adding file to multipart - key: $key, path: $path");
//             multipartRequest.files
//                 .add(await http.MultipartFile.fromPath(key, path));
//           }
//         }
//         // for (var file in files) {
//         //   String key = file.keys.first;
//         //   String path = file.values.first;
//         //   print(":frame_with_picture: Adding file to multipart - key: $key, path: $path");
//         //   multipartRequest.files
//         //       .add(await http.MultipartFile.fromPath(key, path));
//         // }
//         print(":receipt: Multipart Fields: ${multipartRequest.fields}");
//         request = multipartRequest;
//       } else {
//         print(':outbox_tray: Preparing JSON Request...');
//         http.Request httpRequest = http.Request(method.name, uri)
//           ..headers.addAll(getHeader);
//         if (method != HttpMethod.get && body != null) {
//           httpRequest.headers["Content-Type"] = "application/json";
//           httpRequest.body = jsonEncode(body);
//           print(":receipt: JSON Body: ${httpRequest.body}");
//         }
//         request = httpRequest;
//       }
//       print(":rocket: Sending ${method.name} request to: $uri");
//       http.StreamedResponse streamedResponse =
//       await request.send().timeout(const Duration(seconds: 30));
//       http.Response response = await http.Response.fromStream(streamedResponse);
//       print(":mailbox_with_mail: Status Code: ${response.statusCode}");
//       print(":incoming_envelope: Raw Response Body: ${response.body}");
//       dynamic responseJson = errorHandling(response);
//       print(":white_check_mark: Parsed Response JSON: $responseJson");
//       return responseJson;
//     } on SocketException {
//       throw FetchDataException("No Internet Connection");
//     } on TimeoutException {
//       throw FetchDataException("Request timed out. Please try again later.");
//     } catch (e) {
//       print(':x: Error occurred: $e');
//       print(':x: Headers received (if any): ${HttpHeaders.responseHeaders}');
//       throw FetchDataException(e.toString());
//     }
//   }
//
//
//
//
//   // controller
//
//   Future<void> addNewAnimal(BuildContext context) async {
//     try {
//       context.loaderOverlay.show();
//
//       List<Map<String, String>> files =
//       images.map((file) => {'images': file.path}).toList();
//
//
//       final Map<String, dynamic> body = {
//         "shelterId": shelterId,
//         //-----------------------------------1 screen---------------------------
//         "name": nameController.text,
//         "speciesId": speciesDropdown.selectedItem.value?.id,
//         "ageCategoryId": ageCategoryDropdown.selectedItem.value?.id,
//         "gender": selectedGender.value,
//         "weight": weightController.text,
//         "weightUnit": selectedWeightUnit.value,
//         //-----------------------------------2 screen---------------------------
//         "admissionDate": selectedDate.value,
//         "admissionTime": selectedTime.value,
//         "rescueLocation": rescueLocation,
//         "rescueLatitude": searchController.selectedLatitude.value.toString(),
//         "rescueLongitude": searchController.selectedLongitude.value.toString(),
//         if (reasonForAdmissionDropdown.selectedItem.value != null)
//           "reasonForAdmissionId":
//           reasonForAdmissionDropdown.selectedItem.value?.id,
//         // if (injuriesDropdown.selectedItem.value != null)
//         //   "injuryId": injuriesDropdown.selectedItem.value?.id,
//         "note": noteController.text,
//         //-----------------------------------3 screen--------------------------
//         "rescuerName": rescuerNameController.text,
//         "rescuerPhoneNumber": rescuerNumberController.text,
//         "rescuerCode": rescuerCodeController.text,
//         if (additionalInfo.isNotEmpty)
//           "rescuerAdditionalInformation": additionalInfo,
//       };
//       log("body ---------------------------------------------:sparkling_heart::heartpulse::heartpulse::heartbeat::heartbeat::revolving_hearts::revolving_hearts::two_hearts::heavy_heart_exclamation_mark_ornament::broken_heart::white_heart::white_heart::white_heart:: $body");
//       final response = await animalRepo.addNewAnimal(body, files);
//
//
//       if (response['status'] == true) {
//         if (context.mounted) {
//           MySnackBar.showSuccess(
//               durationInSeconds: 2,
//               message: "Animal added successfully",
//               context: context);
//         }
//         Future.delayed(Duration(seconds: 1), () async {
//           if (context.mounted) {
//             Get.find<AnimalScreenController>()
//                 .animalsScreen(int.parse(shelterId), {});
//             // await AnimalScreenController()
//             //     .animalsScreen(int.parse(shelterId), {});
//             context.goNamed(
//               RouteConstants.bottomNavigation,
//               extra: {
//                 'shelterId': shelterId,
//                 'index': 1,
//               },
//             );
//           }
//         });
//         if (context.mounted) {
//           context.loaderOverlay.hide();
//         }
//         clearAllInputs();
//       } else {
//         if (context.mounted) {
//           context.loaderOverlay.hide();
//         }
//       }
//     } catch (e) {
//       if (context.mounted) {
//         context.loaderOverlay.hide();
//       }
//       log("Error adding new animal: ------------------------------------:boom::boom::boom::boom::boom::boom::boom::boom::boom:$e");
//     }
//   }
//
//   // repo
//   Future<Map<String, dynamic>> addNewAnimal(
//       Map<String, dynamic> body,
//       List<Map<String, String>> files
//       ) async {
//     try {
//       return await services.sendHttpRequest0(
//         url: AppUrls.addNewAnimal,
//         method: HttpMethod.post,
//         body: body,
//         files: files,
//       );
//     } catch (e) {
//       rethrow;
//     }
//   }
//
//
//
//   ////
//
//
///
//   Future<MapSD> _sendMultipartRequest({
//     required Uri url,
//     required HttpMethod method,
//     MapSS? body,
//     required Map<String, List<XFile>>? files, // now supports multiple files per field
//     bool includeHeaders = true,
//     List<String>? values,
//   }) async {
//     try {
//       final request = http.MultipartRequest(method.name.toUpperCase(), url);
//
//       if (body != null) {
//         body.forEach((key, value) {
//           request.fields[key] = value;
//         });
//       }
//
//       // Add hobbies as individual fields or as array notation
//       if (values != null && values.isNotEmpty) {
//         // Option 1: Send as comma-separated string
//         // request.fields['hobbies'] = hobbies.join(',');
//
//
//         // Option 2: If API expects array notation, uncomment below and comment above
//         for (int i = 0; i < values.length; i++) {
//           print("values[$i] = ${values[i]}");
//           request.fields['hobbies[$i]'] = values[i];
//         }
//
//         print(".............${request.fields} fields");
//         // Option 3: If API expects multiple fields with same name, uncomment below
//         // for (String hobby in hobbies) {
//         //   request.fields['hobbies[]'] = hobby;
//         // }
//
//         // 🔹 Optional: If backend expects multiple `hobbies` keys (like array), use this:
//         // for (var hobby in values) {
//         //   request.fields.addAll({'hobbies': hobby});
//         // }
//       }
//
//       // Add multiple files for each field
//       if (files != null) {
//
//         print("CODE IN _sendMultipartRequest in files!=null condition and the files: $files");
//         // Old one
//         // for (var entry in files.entries) {
//         //   for (var file in entry.value) {
//         //     final fileStream = http.ByteStream(file.openRead());
//         //     final fileLength = await file.length();
//         //     final multipartFile = http.MultipartFile(
//         //       entry.key,
//         //       fileStream,
//         //       fileLength,
//         //       filename: file.path
//         //           .split('/')
//         //           .last,
//         //     );
//         //     request.files.add(multipartFile);
//         //   }
//         // }
//
//         // New one
//         for (var entry in files.entries) {
//           print(" ----entry.key: ${entry.key}");
//           for (var file in entry.value) {
//             final fileStream = http.ByteStream(file.openRead());
//             final fileLength = await file.length();
//
//             print(" ----fileStream: $fileStream");
//             print(" ----fileLength: $fileLength");
//
//             final multipartFile = http.MultipartFile(
//               entry.key,
//               fileStream,
//               fileLength,
//               filename: file.path.split('/').last,
//             );
//
//             print(" ----multipartFile: $multipartFile");
//
//             request.files.add(multipartFile);
//           }
//         }
//       }
//
//       // Add headers
//       if (includeHeaders) {
//         final headers = await UserPreferences().getHeader();
//         headers.remove('Content-Type');
//         print("------------HEADER-------${headers}");
//         request.headers.addAll(headers);
//       } else {
//         request.headers.addAll({'Accept': 'application/json'});
//       }
//
//       // 📢 LOG FINAL PAYLOAD FOR DEBUGGING
//       print("🎯 FINAL MULTIPART FIELDS SENT:");
//       request.fields.forEach((key, value) {
//         print("   Field: $key = $value");
//       });
//
//       print("📂📂 FILES ATTACHED:");
//       request.files.forEach((file) {
//         print("   File field: ${file.field}, Name: ${file.filename}, Size: ${file.length}");
//       });
//
//       // Log all fields and files being sent
//       print("Multipart Request Fields: ${request.fields}");
//       print("Multipart Request Files: ${request.files.map((f) => '${f.field}: ${f.filename}').toList()}");
//
//       final response = await _sendAndHandleRequest(request);
//       return handleApiResponse(response);
//     } catch (e, s) {
//       print("Error sending multipart request: $e ---- $s");
//       rethrow;
//     }
//   }


// Future sendHttpRequest1({
//   required Uri url,
//   required HttpMethod method,
//   Map<String, dynamic>? body,
//   Map<String, dynamic>? queryParams,
//   String? id,
//   bool useToken = false,
// }) async {
//   if (id != null) {
//     url = Uri.parse("$url/$id");
//   }
//
//   print('url: $url');
//
//   final uri = queryParams != null && queryParams.isNotEmpty
//       ? url.replace(queryParameters: {...url.queryParameters, ...queryParams})
//       : url;
//   print(uri);
//   print(
//       "(((((((((((((((((((((((((((((((((((((object)))))))))))))))))))))))))))))))))))))");
//   if (body != null) log("body : $body : ${uri.path}");
//
//   dynamic responseJson;
//
//   print(useToken);
//   final getHeader = await UserPreferences().getHeader1(useToken);
//   print(getHeader);
//   try {
//     late final http.Request request;
//     switch (method) {
//       case HttpMethod.get:
//         request = http.Request('GET', uri);
//         request.headers.addAll(getHeader);
//         break;
//       case HttpMethod.post:
//         request = http.Request('POST', uri);
//         if (body != null) {
//           print("Request body before encoding: $body");
//
//           request.body = jsonEncode(body); // Encode body as JSON
//         }
//         request.headers.addAll({
//           ...getHeader,
//           "Content-Type": "application/json", // Use JSON content-type
//         });
//         break;
//
//       case HttpMethod.put:
//         request = http.Request('PUT', uri);
//         request.body = jsonEncode(body); // Encode body as JSON
//         request.headers.addAll(getHeader);
//         break;
//
//       case HttpMethod.delete:
//         request = http.Request('DELETE', uri);
//         if (body != null) {
//           request.body = jsonEncode(body); // Encode body as JSON
//         }
//         request.headers.addAll(getHeader);
//         break;
//       case HttpMethod.patch:
//         request = http.Request('PATCH', uri);
//         request.body = jsonEncode(body); // Encode body as JSON
//         request.headers.addAll(getHeader);
//         break;
//     }
//
//     print("Header: ${request.headers}");
//
//     http.StreamedResponse streamedResponse =
//     await request.send().timeout(const Duration(seconds: 30));
//
//     http.Response response = await http.Response.fromStream(streamedResponse);
//     print("response : $body :${uri.path}");
//     print(response.statusCode);
//     print(
//         "responseJson ---------------------------- ${response.body} resssssssssssssssss");
//
//     ///response handle
//     responseJson = errorHandling(response); //AppSizer.context
//     print(
//         "response : ${response.statusCode} : ${response.request!.url.path}");
//     print(
//         "responseJson ---------------------------- $responseJson resssssssssssssssss");
//     return responseJson;
//   } on SocketException {
//     print(
//         "responseJson -----------------444444----------- ${responseJson} resssssssssssssssss");
//
//     throw FetchDataException("No Internet Connection");
//   } on TimeoutException {
//     print(
//         "responseJson -----------------555555555----------- ${responseJson} resssssssssssssssss");
//
//     throw FetchDataException("Request timed out. Please try again later.");
//   } catch (e) {
//     print(
//         "responseJson -----------------66666666666----------- ${e.toString()} resssssssssssssssss");
//     throw FetchDataException(e.toString());
//   }
// }