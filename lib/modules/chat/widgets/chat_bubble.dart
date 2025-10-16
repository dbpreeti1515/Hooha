import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hooha/modules/chat/controller/chat_detail_controller.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';
import '../models/message_response.dart';

class ChatBubble extends StatelessWidget {
  final bool isSender;
  final MessageModel? chatData;

  const ChatBubble({
    required this.isSender,
    required this.chatData,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    final controller = Get.find<ChatDetailController>();
//formatChatTime( DateTime.parse(message.deliveredAt))
    if (isSender) {
      return Padding(
        padding: EdgeInsets.symmetric(
          vertical: height * 0.01,
          horizontal: width * 0.04,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            chatData?.type == "image"
                ? GestureDetector(
                    onTap: chatData?.giftId?.isNotEmpty.toString() == "true"
                        ? () {
                            controller.surpriseGiftTapped(context, chatData!);
                          }
                        : null,
                    child: Image.network(
                      height: width * 0.2,
                      width: width * 0.2,
                      chatData!.message,
                    ),
                  )
                : ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: width * 0.75),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: width * 0.04,
                        vertical: height * 0.01,
                      ),
                      margin: EdgeInsets.only(top: height * 0.005),
                      decoration: BoxDecoration(
                        color: AppColors.chatPink,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(width * 0.03),
                          bottomLeft: Radius.circular(width * 0.03),
                          bottomRight: Radius.circular(width * 0.005),
                          topRight: Radius.circular(width * 0.03),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisSize:
                            MainAxisSize.min, // 👈 prevents stretching
                        children: [
                          MySFText(
                            text: chatData?.message ?? "",
                            fontSize: width * 0.037,
                            fontWeight: FontWeight.w500,
                            color: AppColors.white,
                            maxLines: 100,
                          ),
                          SizedBox(height: width * .02),
                          Row(
                            mainAxisSize:
                                MainAxisSize.min, // 👈 keeps row compact
                            mainAxisAlignment: MainAxisAlignment.end,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              if (chatData?.status == "sent") ...[
                                MySFText(
                                  text: safeFormatChatTime(chatData?.createdAt),
                                  color: Colors.white,
                                  fontSize: width * 0.03,
                                  fontWeight: FontWeight.w400,
                                ),
                                const Icon(Icons.check,
                                    size: 14, color: Colors.grey),
                              ],
                              if (chatData?.status == "delivered") ...[
                                MySFText(
                                  text:
                                      safeFormatChatTime(chatData?.deliveredAt),
                                  color: Colors.white,
                                  fontSize: width * 0.03,
                                  fontWeight: FontWeight.w400,
                                ),
                                const Icon(Icons.done_all,
                                    size: 14, color: Colors.grey),
                              ],
                              if (chatData?.status == "read") ...[
                                MySFText(
                                  text: safeFormatChatTime(chatData?.readAt),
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
                  ),
          ],
        ),
      );
    } else {
      return Padding(
        padding: EdgeInsets.symmetric(
          vertical: height * 0.01,
          horizontal: width * 0.04,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(width: width * 0.02),
            chatData?.type == "image"
                ? GestureDetector(
                    onTap: chatData?.giftId?.isNotEmpty.toString() == "true"
                        ? () {
                            controller.surpriseGiftTapped(context, chatData!);
                          }
                        : null,
                    child: Image.network(
                      height: width * 0.2,
                      width: width * 0.2,
                      chatData!.message,
                    ),
                  )
                : Flexible(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: width * 0.04,
                            vertical: height * 0.01,
                          ),
                          margin: EdgeInsets.only(top: height * 0.005),
                          constraints: BoxConstraints(maxWidth: width * 0.75),
                          decoration: BoxDecoration(
                            color: AppColors.chatBlueGrey,
                            borderRadius: BorderRadius.only(
                              bottomLeft: Radius.circular(width * 0.03),
                              bottomRight: Radius.circular(width * 0.03),
                              topRight: Radius.circular(width * 0.03),
                              topLeft: Radius.circular(width * 0.005),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              MySFText(
                                text: chatData?.message ?? '',
                                fontSize: width * 0.037,
                                fontWeight: FontWeight.w500,
                                color: AppColors.white,
                                maxLines: 100,
                              ),
                              SizedBox(height: width * .02),
                              MySFText(
                                text: safeFormatChatTime(chatData?.createdAt),
                                fontSize: width * 0.03,
                                fontWeight: FontWeight.w500,
                                color: AppColors.white,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
          ],
        ),
      );
    }
  }
}
