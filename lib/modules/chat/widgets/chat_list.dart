import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/modules/chat/models/message_response.dart';
import 'package:hooha/utils/components/images/cache_image.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_images.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';
import '../../../routes/app_pages.dart';
import '../controller/chat_controller.dart';

class ChatList extends StatelessWidget {
  final ChatController controller;
  final double height;
  final double width;
  final bool isCallLog;

  const ChatList({
    super.key,
    required this.controller,
    required this.width,
    required this.height,
    required this.isCallLog,
  });

  @override
  Widget build(BuildContext context) {
    return isCallLog
        ? ListView.separated(
            itemCount: controller.matchedProfiles.value!.chats!.length,
            separatorBuilder: (_, __) => const Divider(color: Colors.white12),
            itemBuilder: (context, index) {
              final userData = controller.matchedProfiles.value!.chats?[index];
              final int sentOrDelivered = int.tryParse(userData?.sentOrDeliveredCount ?? "0") ?? 0;
              return InkWell(
                focusColor: Colors.transparent,
                highlightColor: Colors.transparent,
                hoverColor: Colors.transparent,
                splashColor: Colors.transparent,
                onTap: () {
                  var json = userData as Object;
                  context.push(AppRoutes.CHAT_DETAIL_SCREEN, extra: json);
                },
                child: Container(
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
                                    emptyWidget:
                                        Image.asset(AppImages.dummyProfile),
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
                                        text: userData?.name?.capitalize ?? '',
                                        color: Colors.white,
                                        fontSize: width * 0.035,
                                        fontWeight: FontWeight.w600,
                                        maxLines: 1),
                                    Spacer(),
                                    // ✅ Unread Count Badge

                                    // Safely parse sentOrDeliveredCount to int
                                    if (sentOrDelivered > 0)
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 8, vertical: 3),
                                        decoration: const BoxDecoration(
                                          color: AppColors.primary,
                                          shape: BoxShape.circle,
                                        ),
                                        child: Text(
                                          "${userData?.sentOrDeliveredCount}",
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: width * 0.03,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                  ],
                                ),

                                (userData?.lastMessage ?? "").isEmpty
                                    ? const SizedBox()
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
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        children: [
                                          //  SizedBox.expand(),
                                          if (userData?.status == "sent") ...[
                                            MySFText(
                                              text: formatChatTime(
                                                  DateTime.parse(userData
                                                          ?.time ??
                                                      "2025-08-29T10:40:09.139Z")),
                                              color: Colors.white,
                                              fontSize: width * 0.03,
                                              fontWeight: FontWeight.w400,
                                            ),
                                            const Icon(Icons.check,
                                                size: 14, color: Colors.grey),
                                          ],
                                          if (userData?.status ==
                                              "delivered") ...[
                                            MySFText(
                                              text: formatChatTime(
                                                  DateTime.parse(userData
                                                          ?.deliveredAt ??
                                                      "2025-08-29T10:40:09.139Z")),
                                              color: Colors.white,
                                              fontSize: width * 0.03,
                                              fontWeight: FontWeight.w400,
                                            ),
                                            const Icon(Icons.done_all,
                                                size: 14, color: Colors.grey),
                                          ],
                                          if (userData?.status == "read") ...[
                                            MySFText(
                                              text: formatChatTime(
                                                  DateTime.parse(userData
                                                          ?.readAt ??
                                                      "2025-08-29T10:40:09.139Z")),
                                              color: Colors.white,
                                              fontSize: width * 0.03,
                                              fontWeight: FontWeight.w400,
                                            ),
                                            const Icon(Icons.done_all,
                                                size: 14,
                                                color: AppColors.primary),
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
          )
        : ListView.separated(
            itemCount: controller.matchedProfiles.value!.chats!.length,
            separatorBuilder: (_, __) => const Divider(color: Colors.white12),
            itemBuilder: (context, index) {
              final userData = controller.matchedProfiles.value!.chats?[index];
              final int sentOrDelivered =
                  int.tryParse(userData?.sentOrDeliveredCount ?? "0") ?? 0;
              return InkWell(
                focusColor: Colors.transparent,
                highlightColor: Colors.transparent,
                hoverColor: Colors.transparent,
                splashColor: Colors.transparent,
                onTap: () {
                  var json = userData as Object;
                  context.push(AppRoutes.CHAT_DETAIL_SCREEN, extra: json);
                },
                child: Container(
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
                                    emptyWidget:
                                        Image.asset(AppImages.dummyProfile),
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
                                        text: userData?.name?.capitalize ?? '',
                                        color: Colors.white,
                                        fontSize: width * 0.035,
                                        fontWeight: FontWeight.w600,
                                        maxLines: 1),
                                    Spacer(),
                                    // ✅ Unread Count Badge

                                    // Safely parse sentOrDeliveredCount to int
                                    if (sentOrDelivered > 0)
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 8, vertical: 3),
                                        decoration: const BoxDecoration(
                                          color: AppColors.primary,
                                          shape: BoxShape.circle,
                                        ),
                                        child: Text(
                                          "${userData?.sentOrDeliveredCount}",
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: width * 0.03,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                  ],
                                ),

                                (userData?.lastMessage ?? "").isEmpty
                                    ? const SizedBox()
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
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        children: [
                                          //  SizedBox.expand(),
                                          if (userData?.status == "sent") ...[
                                            MySFText(
                                              text: formatChatTime(
                                                  DateTime.parse(userData
                                                          ?.time ??
                                                      "2025-08-29T10:40:09.139Z")),
                                              color: Colors.white,
                                              fontSize: width * 0.03,
                                              fontWeight: FontWeight.w400,
                                            ),
                                            const Icon(Icons.check,
                                                size: 14, color: Colors.grey),
                                          ],
                                          if (userData?.status ==
                                              "delivered") ...[
                                            MySFText(
                                              text: formatChatTime(
                                                  DateTime.parse(userData
                                                          ?.deliveredAt ??
                                                      "2025-08-29T10:40:09.139Z")),
                                              color: Colors.white,
                                              fontSize: width * 0.03,
                                              fontWeight: FontWeight.w400,
                                            ),
                                            const Icon(Icons.done_all,
                                                size: 14, color: Colors.grey),
                                          ],
                                          if (userData?.status == "read") ...[
                                            MySFText(
                                              text: formatChatTime(
                                                  DateTime.parse(userData
                                                          ?.readAt ??
                                                      "2025-08-29T10:40:09.139Z")),
                                              color: Colors.white,
                                              fontSize: width * 0.03,
                                              fontWeight: FontWeight.w400,
                                            ),
                                            const Icon(Icons.done_all,
                                                size: 14,
                                                color: AppColors.primary),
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
