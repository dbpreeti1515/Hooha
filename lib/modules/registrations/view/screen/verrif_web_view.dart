import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/utils/common/custom_app_bar.dart';
import 'package:permission_handler/permission_handler.dart';

class VeriffWebViewScreen extends StatefulWidget {
  final String sessionUrl;

  const VeriffWebViewScreen({super.key, required this.sessionUrl});

  @override
  State<VeriffWebViewScreen> createState() => _VeriffWebViewScreenState();
}

class _VeriffWebViewScreenState extends State<VeriffWebViewScreen> {
  @override
  void initState() {
    super.initState();
    _requestPermissions();
  }

  Future<void> _requestPermissions() async {
    await Permission.camera.request();
    await Permission.microphone.request();
  }

  // initialOptions: InAppWebViewGroupOptions(
  //         crossPlatform: InAppWebViewOptions(
  //           mediaPlaybackRequiresUserGesture: false,
  //         ),
  //         ios: IOSInAppWebViewOptions(
  //           allowsInlineMediaPlayback: true,
  //         ),
  //         android: AndroidInAppWebViewOptions(
  //           domStorageEnabled: true,
  //         )
  //       ),

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: "Identity Verification",
        isBackIcon: true, context: context,
      ),
      body: InAppWebView(
        initialUrlRequest:  URLRequest(url: WebUri.uri(Uri.parse(widget.sessionUrl))), 

        initialSettings: InAppWebViewSettings(
          javaScriptEnabled: true,
          mediaPlaybackRequiresUserGesture: false,
          allowsInlineMediaPlayback: true,
        ),

        onLoadStart: (controller, url) {
          final currentUrl = url.toString(); // convert WebUri -> String

          if (currentUrl.contains("verification-success")) {
            context.pop(true); // success
          } else if (currentUrl.contains("verification-cancel")) {
            context.pop(false); // cancelled
          }
        },
        onWebViewCreated: (controller) {},
        onPermissionRequest: (controller, request) async {
          return PermissionResponse(
            resources: request.resources,
            action: PermissionResponseAction.GRANT,
          );
        },
        shouldOverrideUrlLoading: (controller, navigationAction) async {
          final url = navigationAction.request.url.toString();

          if (url.contains("verification-success")) {
            context.pop(true);
            return NavigationActionPolicy.CANCEL;
          }

          if (url.contains("verification-cancel")) {
            context.pop(false);
            return NavigationActionPolicy.CANCEL;
          }

          return NavigationActionPolicy.ALLOW;
        },

        // shouldOverrideUrlLoading: (controller, navigationAction) async {
        //   final url = navigationAction.request.url.toString();
        //   debugPrint("🌐 URL: $url");

        //   if (url.contains("success") || url.contains("completed")) {
        //    context.pop();
        //     return NavigationActionPolicy.CANCEL;
        //   } else if (url.contains("fail") || url.contains("cancel")) {
        //     Navigator.pop(context, false);
        //     return NavigationActionPolicy.CANCEL;
        //   }

        //   return NavigationActionPolicy.ALLOW;
        // },
      ),
    );
  }
}


