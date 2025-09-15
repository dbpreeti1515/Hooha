import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:go_router/go_router.dart';
import 'package:loader_overlay/loader_overlay.dart';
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Identity Verification"), 
        automaticallyImplyLeading: true, 
      ),
      body: InAppWebView(
        initialUrlRequest: URLRequest(url: WebUri.uri(Uri.parse(widget.sessionUrl))),
        initialSettings: InAppWebViewSettings(
          javaScriptEnabled: true,
          mediaPlaybackRequiresUserGesture: false,
        ),
        onLoadStart: (_, __) {
  setState(() => context.loaderOverlay.show());
},
onLoadStop: (_, __) {
  setState(() => context.loaderOverlay.hide());
},

        onWebViewCreated: (controller) {
        },
          onPermissionRequest: (controller, request) async {
          return PermissionResponse(
            resources: request.resources,
            action: PermissionResponseAction.GRANT,
          );
        },
        shouldOverrideUrlLoading: (controller, navigationAction) async {
          final url = navigationAction.request.url.toString();
          debugPrint("🌐 URL: $url");

          if (url.contains("success") || url.contains("completed")) {
           context.pop();
            return NavigationActionPolicy.CANCEL;
          } else if (url.contains("fail") || url.contains("cancel")) {
            Navigator.pop(context, false); 
            return NavigationActionPolicy.CANCEL;
          }

          return NavigationActionPolicy.ALLOW;
        },
      ),
    );
  }
}
