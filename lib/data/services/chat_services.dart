import 'dart:async';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/routes/app_pages.dart';
import 'package:hooha/utils/components/dialogue/alert_dialogue.dart';
import 'package:hooha/utils/constants/app_images.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

class ChatService {
  late IO.Socket socket;
  bool isConnected = false;
  String? _userId;
  String? _partnerId;

  final _messageController = StreamController<Map<String, dynamic>>.broadcast();
  final _statusUpdateController =
      StreamController<Map<String, dynamic>>.broadcast();

  Stream<Map<String, dynamic>> get messagesStream => _messageController.stream;
  Stream<Map<String, dynamic>> get messagesStatusUpdateStream =>
      _statusUpdateController.stream;

  void initializeSocket(String userId, BuildContext context) {
    _userId = userId;

    socket = IO.io(
      "https://api.hooha-social.com", // "https://hooha-dating-app-x93ea.ondigitalocean.app",
      IO.OptionBuilder()
          .setTransports(['websocket'])
          .setAuth({'userId': userId})
          .enableReconnection()
          .setReconnectionDelay(2000)
          .build(),
    );

    _setupListeners(context);
    socket.connect();
  }

  void _setupListeners(BuildContext context) {
    socket.onConnect((_) {
      isConnected = true;
      print("✅ Connected with userId: $_userId");
    });

    socket.onDisconnect((reason) {
      isConnected = false;
      print("❌ Disconnected: $reason");
    });

    socket.onConnectError((err) {
      print("🚫 Connection error: $err");
    });

    socket.on('receiveMessage', (data) {
      print("📥 Message received: $data");
      final msg = Map<String, dynamic>.from(data);
      _messageController.add(msg); // push to stream
    });

    socket.on('messageStatusUpdated', (data) {
      print("📦 Message status updated: $data");
      final msg = Map<String, dynamic>.from(data);
      _statusUpdateController.add(msg); // push to stream
    });

    socket.on('messageRead', (data) {
      print("👀 Message read: $data");
    });

    socket.on('error', (data) {
      print("🚫 Error event: $data");

      if (data is Map && data.containsKey('message')) {
        AlertMessege.showAlert(context,
            imageIcon: AppImages.membershipIcon,
            title: "Message Limit Exceeded",
            message: data['message'], cancelTap: () {
          context.pop();
        }, confirmTap: () {
          context.pop();
          context.push(AppRoutes.SUBSCRIPTION_SCREEN, extra: {
            "origin": "chat_detail",
          });
        });
      } else {
        Fluttertoast.showToast(
          msg: data.toString(),
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
      }
    });
  }

  // Join a chat room with another user
  void joinChat(String partnerId) {
    _partnerId = partnerId;
    if (_userId != null) {
      socket.emit('joinChat', {
        'userId': _userId,
        'partnerId': partnerId,
      });
      print("📡 Joined chat with $_partnerId");
    }
  }

  // Send a message
  void sendMessage(String text, String type, String? giftId) {
    if (_userId != null && _partnerId != null && isConnected) {
      socket.emit("sendMessage", {
        "senderId": _userId,
        "receiverId": _partnerId,
        "text": text,
        "type": type,
        "giftId": giftId,
      });
      log("📤 Sent: $text");
      log(" 🎃 Type: $type");
      log("🎁 Gift Sent: $giftId");
    } else {
      print("⚠️ Cannot send, socket not ready");
    }
  }

  void messageDelivered(String messageId, String receiverId) {
    if (isConnected) {
      socket.emit("messageDelivered", {
        "messageId": messageId,
        "receiverId": receiverId,
      });
      print("📤 Sent: $messageId");
    } else {
      print("⚠️ Cannot send, socket not ready");
    }
  }

  void messageRead(String messageId, String receiverId) {
    if (isConnected) {
      socket.emit("messageRead", {
        "messageId": messageId,
        "receiverId": receiverId,
      });
      print("📤 Sent: $messageId");
    } else {
      print("⚠️ Cannot send, socket not ready");
    }
  }

  // Dispose socket
  void dispose() {
    socket.disconnect();
    socket.dispose();
    // Close stream controllers to prevent memory leaks
    _messageController.close();
    _statusUpdateController.close();
  }
}
