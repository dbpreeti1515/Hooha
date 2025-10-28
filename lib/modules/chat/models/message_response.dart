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
  final String type;
  final String status;
  final String? readAt;
  final String? deliveredAt;
  final String createdAt;
  final String? giftId;
  MessageModel({
    required this.messageId,
    required this.roomId,
    required this.sender,
    required this.receiver,
    required this.message,
    required this.type,
    required this.status,
    this.readAt,
    this.deliveredAt,
    required this.createdAt,
    this.giftId,
  });

  factory MessageModel.fromJson(Map<String, dynamic> json) {
    return MessageModel(
      messageId: json['messageId'] ?? '',
      roomId: json['roomId'] ?? '',
      sender: json['sender'] ?? '',
      receiver: json['receiver'] ?? '',
      message: json['message'] ?? '',
      type: json['type'] ?? '',
      status: json['status'] ?? '',
      readAt: json['readAt']?.toString() ?? '',
      deliveredAt: json['deliveredAt']?.toString() ?? '',
      createdAt: json['createdAt'] ?? '',
      giftId: json['giftId']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'messageId': messageId,
      'roomId': roomId,
      'sender': sender,
      'receiver': receiver,
      'message': message,
      'type': type,
      'status': status,
      'readAt': readAt ?? '',
      'deliveredAt': deliveredAt ?? '',
      'createdAt': createdAt,
      'giftId': giftId ?? '',
    };
  }
}

// Safe date parsing utility
DateTime? safeParseDateTime(String? dateString) {
  if (dateString == null || dateString.isEmpty) {
    return null;
  }

  try {
    return DateTime.parse(dateString);
  } catch (e) {
    print("⚠️ Invalid date format: $dateString");
    return null;
  }
}

// Safe date parsing with fallback
DateTime safeParseDateTimeWithFallback(String? dateString,
    {DateTime? fallback}) {
  final parsed = safeParseDateTime(dateString);
  return parsed ?? fallback ?? DateTime.now();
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

// Safe format chat time with fallback
String safeFormatChatTime(String? dateString) {
  final dateTime = safeParseDateTimeWithFallback(dateString);
  return formatChatTime(dateTime);
}

String formatBoostDate(String dateString) {
  try {
    final dateTime = DateTime.parse(dateString);
    return DateFormat('dd/MM/yyyy').format(dateTime);
  } catch (e) {
    return 'Unknown Date';
  }
}

enum MessageStatus {
  sent,
  delivered,
  read,
}

extension MessageModelCopyWith on MessageModel {
  MessageModel copyWith({
    String? messageId,
    String? roomId,
    String? sender,
    String? receiver,
    String? message,
    String? type,
    String? status,
    String? readAt,
    String? deliveredAt,
    String? createdAt,
  }) {
    return MessageModel(
      messageId: messageId ?? this.messageId,
      roomId: roomId ?? this.roomId,
      sender: sender ?? this.sender,
      receiver: receiver ?? this.receiver,
      message: message ?? this.message,
      type: type ?? this.type,
      status: status ?? this.status,
      readAt: readAt ?? this.readAt,
      deliveredAt: deliveredAt ?? this.deliveredAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
