import 'dart:developer';
import 'package:get/get.dart';
import 'package:hooha/data/services/chat_services.dart';
import 'package:hooha/modules/chat/models/matched_user_model.dart';
import 'package:hooha/modules/chat/repo/chat_repository.dart';
import 'package:hooha/modules/home/controller/current_user_controller.dart';

class ChatController extends GetxController {
  final repository = ChatRepository();
  final ChatService chatService = ChatService();
  final CurrentUserController currentUserController = Get.find();

  var isLoading = false.obs;
  var selectedTab = 0.obs;

  var matchedProfiles = Rxn<MatchedUserModel>();

  void switchTab(int index) {
    selectedTab.value = index;
  }

  @override
  void onInit() {
    super.onInit();
    getMatchedProfiles();
    _setupGlobalSocketListeners();
  }

  @override
  void onClose() {
    // Don't dispose chatService here as it might be used by other controllers
    super.onClose();
  }

  // Setup global socket listeners for real-time updates
  void _setupGlobalSocketListeners() {
    // Listen for new messages globally
    chatService.messagesStream.listen((msg) {
      log("🔥 Global message received: $msg");
      _updateChatListWithNewMessage(msg);
    });

    // Listen for message status updates globally
    chatService.messagesStatusUpdateStream.listen((msg) {
      log("📦 Global status update: $msg");
      _updateMessageStatus(msg);
    });
  }

  // Update chat list when a new message is received
  void _updateChatListWithNewMessage(Map<String, dynamic> messageData) {
    if (matchedProfiles.value?.chats == null) return;

    final senderId = messageData['senderId'] ?? '';
    final receiverId = messageData['receiverId'] ?? '';
    final message = messageData['message'] ?? '';
    final type = messageData['type'] ?? '';
    final createdAt = messageData['createdAt'] ?? DateTime.now().toIso8601String();
    final currentUserId = currentUserController.userModel.value?.data?.userId ?? '';

    // Determine if this is an incoming or outgoing message
    final isIncoming = receiverId == currentUserId;
    final partnerId = isIncoming ? senderId : receiverId;

    // Find the chat with this partner
    final chatIndex = matchedProfiles.value!.chats!.indexWhere(
      (chat) => chat.id == partnerId,
    );

    if (chatIndex != -1) {
      final chat = matchedProfiles.value!.chats![chatIndex];
      
      // Update the chat with new message info
      final updatedChat = chat.copyWith(
        lastMessage: type == 'image' ? 'Gift' : message,
        time: createdAt,
        status: isIncoming ? 'delivered' : 'sent',
        sentOrDeliveredCount: isIncoming 
          ? ((int.tryParse(chat.sentOrDeliveredCount ?? '0') ?? 0) + 1).toString()
          : chat.sentOrDeliveredCount,
      );

      // Update the chat in the list and sort by time
      final updatedChats = List<UserInfoModel>.from(matchedProfiles.value!.chats!);
      updatedChats[chatIndex] = updatedChat;
      // Sort the entire list by time to maintain proper order
      updatedChats.sort(_sortChatsByTime);
      matchedProfiles.value = matchedProfiles.value!.copyWith(chats: updatedChats);
      
      // Refresh the UI
      matchedProfiles.refresh();
      
      log("📱 Updated chat list with new message from $partnerId");
    }
  }

  // Update message status in chat list
  void _updateMessageStatus(Map<String, dynamic> statusData) {
    if (matchedProfiles.value?.chats == null) return;

    final status = statusData['status'] ?? '';
    final readAt = statusData['readAt'] ?? '';
    final deliveredAt = statusData['deliveredAt'] ?? '';

    // Find the chat that contains this message and update status
    final updatedChats = List<UserInfoModel>.from(matchedProfiles.value!.chats!);
    for (int i = 0; i < updatedChats.length; i++) {
      final chat = updatedChats[i];
      
      // Update status and timestamps
      final updatedChat = chat.copyWith(
        status: status,
        readAt: status == 'read' ? readAt : chat.readAt,
        deliveredAt: status == 'delivered' ? deliveredAt : chat.deliveredAt,
        sentOrDeliveredCount: status == 'read' ? '0' : chat.sentOrDeliveredCount,
      );

      updatedChats[i] = updatedChat;
    }

    // Sort the chats by time after status update
    updatedChats.sort(_sortChatsByTime);
    matchedProfiles.value = matchedProfiles.value!.copyWith(chats: updatedChats);

    // Refresh the UI
    matchedProfiles.refresh();
    log("📦 Updated message status: $status");
  }

  // Clear unread count for a specific chat
  void clearUnreadCount(String userId) {
    if (matchedProfiles.value?.chats == null) return;

    final chatIndex = matchedProfiles.value!.chats!.indexWhere(
      (chat) => chat.id == userId,
    );

    if (chatIndex != -1) {
      final chat = matchedProfiles.value!.chats![chatIndex];
      final updatedChat = chat.copyWith(
        sentOrDeliveredCount: '0',
        status: 'read',
      );
      
      // Update the chat and maintain sorting
      final updatedChats = List<UserInfoModel>.from(matchedProfiles.value!.chats!);
      updatedChats[chatIndex] = updatedChat;
      updatedChats.sort(_sortChatsByTime);
      matchedProfiles.value = matchedProfiles.value!.copyWith(chats: updatedChats);
      
      matchedProfiles.refresh();
      log("📱 Cleared unread count for user: $userId");
    }
  }

  /// Sort chats by time in descending order (most recent first)
  /// This handles both sent and received messages based on the time field
  int _sortChatsByTime(UserInfoModel a, UserInfoModel b) {
    final timeA = _parseDateTime(a.time);
    final timeB = _parseDateTime(b.time);
    
    // If both times are valid, compare them
    if (timeA != null && timeB != null) {
      return timeB.compareTo(timeA); // Descending order (newest first)
    }
    
    // If one time is null, prioritize the one with valid time
    if (timeA != null && timeB == null) return -1;
    if (timeA == null && timeB != null) return 1;
    
    // If both are null, maintain original order
    return 0;
  }

  /// Safely parse DateTime from string
  DateTime? _parseDateTime(String? dateString) {
    if (dateString == null || dateString.isEmpty) {
      return null;
    }
    
    try {
      return DateTime.parse(dateString);
    } catch (e) {
      log("⚠️ Invalid date format: $dateString");
      return null;
    }
  }

  // Fetching matched profiles -- Your Matches section
  Future<void> getMatchedProfiles() async {
    matchedProfiles.refresh();
    try {
      isLoading.value = true;
      final response = await repository.getMatchedProfiles();

      if (response['status'] == true && response['data'] != null) {
        log("---->>> MatchedUserModel ${response['data']}");
        final matchedUserModel = MatchedUserModel.fromJson(response['data']);
        // Sort chats by time after loading
        if (matchedUserModel.chats != null) {
          matchedUserModel.chats!.sort(_sortChatsByTime);
        }
        matchedProfiles.value = matchedUserModel;
      } else {
        throw Exception(response['message'] ?? 'Failed to load user data');
      }
    } catch (e) {
      log('Error fetching user data: $e');
    } finally {
      isLoading.value = false;
    }
  }
}
