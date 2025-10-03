import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/modules/call/controller/call_controller.dart';
import 'package:hooha/modules/chat/models/message_response.dart';
import 'package:hooha/utils/components/images/cache_image.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_images.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';
import 'package:hooha/utils/utils.dart';
import '../../../routes/app_pages.dart';
import '../controller/chat_controller.dart';

class ChatList extends StatelessWidget {
  final ChatController controller;
  final double height;
  final double width;

  const ChatList({
    super.key,
    required this.controller,
    required this.width,
    required this.height,
  });

  /// Sort chats by time in descending order (most recent first)
  /// This handles both sent and received messages based on the time field
  List<dynamic> _sortChatsByTime(List<dynamic> chats) {
    if (chats.isEmpty) return chats;
    
    // Create a copy of the list to avoid modifying the original
    final sortedChats = List<dynamic>.from(chats);
    
    // Sort by time in descending order (most recent first)
    sortedChats.sort((a, b) {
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
    });
    
    return sortedChats;
  }

  /// Safely parse DateTime from string
  DateTime? _parseDateTime(String? dateString) {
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

  @override
  Widget build(BuildContext context) {
    // Sort chats by time in descending order (most recent first)
    final sortedChats = _sortChatsByTime(controller.matchedProfiles.value!.chats!);
    
    return ListView.separated(
      itemCount: sortedChats.length,
      separatorBuilder: (_, __) => const Divider(color: Colors.white12),
      itemBuilder: (context, index) {
        final userData = sortedChats[index];
        final int sentOrDelivered =
            int.tryParse(userData?.sentOrDeliveredCount ?? "0") ?? 0;

        var readStatus = userData?.status; 
        return InkWell(
          focusColor: Colors.transparent,
          highlightColor: Colors.transparent,
          hoverColor: Colors.transparent,
          splashColor: Colors.transparent,
          onTap: () async {
            // Clear unread count when opening chat
            controller.clearUnreadCount(userData?.id ?? '');
            await context.push(AppRoutes.CHAT_DETAIL_SCREEN, extra: userData);
            // Refresh chat list when returning from chat detail
            controller.getMatchedProfiles();
          },
          child: SizedBox(
            width: width,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  spacing: width * 0.03,
                  children: [
                    CircleAvatar(
                      radius: width * 0.07,
                      backgroundColor: Colors.white,
                      child: Padding(
                        padding: const EdgeInsets.all(1.0),
                        child: CircleAvatar(
                          radius: width * 0.068,
                          backgroundColor: Color(0xFF04B2F8),
                          child: ClipOval(
                            child: CacheImage(
                              image: userData?.image ?? '',
                              fit: BoxFit.cover,
                              width: width * 0.14,
                              height: height * 0.14,
                              emptyImage: AppImages.dummyProfile,
                              emptyWidget: Image.asset(AppImages.dummyProfile),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        // mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              MySFText(
                                  text: userData?.name ?? '',
                                  color: Colors.white,
                                  fontSize: width * 0.035,
                                  fontWeight: FontWeight.w600,
                                  maxLines: 1),
                              Spacer(),
                              // ✅ Unread Count Badge - Show only for unread messages
                              if (sentOrDelivered > 0 && readStatus != "sent")
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 3),
                                  decoration: const BoxDecoration(
                                    color: AppColors.primary,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Text(
                                    sentOrDelivered > 99
                                        ? "99+"
                                        : "$sentOrDelivered",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: width * 0.03,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                )
                            ],
                          ),

                          (userData?.lastMessage ?? "").contains("gift")
                              ? Row(
                                  children: [
                                    Icon(
                                      Icons.image,
                                      color: Colors.white,
                                      size: 16,
                                    ),
                                    SizedBox(width: width * 0.02),
                                    MySFText(
                                      text: 'Gift',
                                      color: Colors.white,
                                      fontSize: width * 0.035,
                                      fontWeight: FontWeight.w400,
                                      maxLines: 1,
                                    ),
                                  ],
                                )
                              : MySFText(
                                  text: userData?.lastMessage ?? '',
                                  color: Colors.white,
                                  fontSize: width * 0.035,
                                  fontWeight: FontWeight.w400,
                                  maxLines: 1),
                          //SizedBox(height: height * 0.005),
                          (userData?.lastMessage ?? "").isEmpty
                              ? const SizedBox()
                              : Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    //  SizedBox.expand(),
                                    if (userData?.status == "sent") ...[
                                      MySFText(
                                        text:
                                            safeFormatChatTime(userData?.time),
                                        color: Colors.white,
                                        fontSize: width * 0.03,
                                        fontWeight: FontWeight.w400,
                                      ),
                                      const Icon(Icons.check,
                                          size: 14, color: Colors.grey),
                                    ],
                                    if (userData?.status == "delivered") ...[
                                      MySFText(
                                        text: safeFormatChatTime(
                                            userData?.deliveredAt),
                                        color: Colors.white,
                                        fontSize: width * 0.03,
                                        fontWeight: FontWeight.w400,
                                      ),
                                      const Icon(Icons.done_all,
                                          size: 14, color: Colors.grey),
                                    ],
                                    if (userData?.status == "read") ...[
                                      MySFText(
                                        text: safeFormatChatTime(
                                            userData?.readAt),
                                        color: Colors.white,
                                        fontSize: width * 0.03,
                                        fontWeight: FontWeight.w400,
                                      ),
                                      const Icon(Icons.done_all,
                                          size: 14, color: AppColors.primary),
                                    ],
                                  ],
                                )
                        ],
                      ),
                    ),
                  ],
                ),
                //  Divider(color: Colors.white, height: height * 0.03),
              ],
            ),
          ),
        );
      },
    );
  }
}

class CallLogsTile extends StatelessWidget {
  final CallController controller;
  final double height;
  final double width;

  const CallLogsTile(
      {super.key,
      required this.controller,
      required this.height,
      required this.width});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: controller.callLogValue.value!.data!.length,
      separatorBuilder: (_, __) => const Divider(color: Colors.white12),
      itemBuilder: (context, index) {
        final userData = controller.callLogValue.value!.data?[index];
        return InkWell(
          focusColor: Colors.transparent,
          highlightColor: Colors.transparent,
          hoverColor: Colors.transparent,
          splashColor: Colors.transparent,
          onTap: () {},
          child: SizedBox(
            width: width,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  spacing: width * 0.03,
                  children: [
                    CircleAvatar(
                      radius: width * 0.07,
                      backgroundColor: Colors.white,
                      child: Padding(
                        padding: const EdgeInsets.all(1.0),
                        child: CircleAvatar(
                          radius: width * 0.068,
                          backgroundColor: Color(0xFF04B2F8),
                          child: ClipOval(
                            child: CacheImage(
                              image: userData?.image ?? '',
                              fit: BoxFit.cover,
                              width: width * 0.14,
                              height: height * 0.14,
                              emptyImage: AppImages.dummyProfile,
                              emptyWidget: Image.asset(AppImages.dummyProfile),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              MySFText(
                                  text: userData?.name ?? 'Unkown',
                                  color: AppColors.white,
                                  fontSize: width * 0.035,
                                  fontWeight: FontWeight.w600,
                                  maxLines: 1),
                              Spacer(),
                              Text(
                                userData?.callStartTime ?? '',
                                style: TextStyle(
                                  color: AppColors.white,
                                  fontSize: width * 0.03,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          // MySFText(
                          //     text: userData?.status ?? '',
                          //     color: Colors.white,
                          //     fontSize: width * 0.035,
                          //     fontWeight: FontWeight.w400,
                          //     maxLines: 1),
                          Row(
                            children: [
                              CallLogsUtils.getCallLogsIcon(
                                  userData?.status ?? '',
                                  height: width * 0.05,
                                  width: width * 0.05),
                              MySFText(
                                  text: userData?.status ?? '',
                                  color: AppColors.white,
                                  fontSize: width * 0.035,
                                  fontWeight: FontWeight.w400,
                                  maxLines: 1),
                            ],
                          )
                        ],
                      ),
                    ),
                  ],
                ),
                //  Divider(color: Colors.white, height: height * 0.03),
              ],
            ),
          ),
        );
      },
    );
  }
}
