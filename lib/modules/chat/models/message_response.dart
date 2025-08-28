import 'package:intl/intl.dart';

class MessageResponse {
  final bool status;
  final String message;
  final List<MessageModel> data;

  MessageResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  factory MessageResponse.fromJson(Map<String, dynamic> json) {
    return MessageResponse(
      status: json['status'] ?? false,
      message: json['message'] ?? '',
      data: (json['data'] as List<dynamic>? ?? [])
          .map((e) => MessageModel.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "status": status,
      "message": message,
      "data": data.map((e) => e.toJson()).toList(),
    };
  }
}

class MessageModel {
  final String messageId;
  final String roomId;
  final String sender;
  final String receiver;
  final String message;
  final String sentAt;
  final String status;

  MessageModel({
    required this.messageId,
    required this.roomId,
    required this.sender,
    required this.receiver,
    required this.message,
    required this.sentAt,
    required this.status,
  });

  factory MessageModel.fromJson(Map<String, dynamic> json) {
    return MessageModel(
      messageId: json['messageId'] ?? '',
      roomId: json['roomId'] ?? '',
      sender: json['sender'] ?? '',
      receiver: json['receiver'] ?? '',
      message: json['message'] ?? '',
      sentAt: json['sentAt'] ?? '',
      status: json['status'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "messageId": messageId,
      "roomId": roomId,
      "sender": sender,
      "receiver": receiver,
      "message": message,
      "sentAt": sentAt,
      "status": status,
    };
  }
}


String formatChatTime(DateTime dateTime) {
  final now = DateTime.now();
  final diff = now.difference(dateTime);

  if (diff.inMinutes < 1) {
    return "Just now";
  } else if (diff.inMinutes < 60) {
    return "${diff.inMinutes} min ago";
  } else if (diff.inHours < 24 && dateTime.day == now.day) {
    return DateFormat.jm().format(dateTime); // "5:50 PM"
  } else if (diff.inHours < 48 &&
      dateTime.day == now.subtract(const Duration(days: 1)).day) {
    return "Yesterday ${DateFormat.jm().format(dateTime)}";
  } else if (diff.inDays < 7) {
    return "${DateFormat.E().format(dateTime)} ${DateFormat.jm().format(dateTime)}"; 
    // "Fri 5:50 PM"
  } else {
    return DateFormat('dd MMM, h:mm a').format(dateTime); 
    // "26 Aug, 5:50 PM"
  }
}