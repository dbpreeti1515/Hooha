import 'package:flutter/material.dart';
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
                ? Image.network(
              height: width * 0.2,
              width: width * 0.2,
              chatData!.message,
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
                  mainAxisSize: MainAxisSize.min, // 👈 prevents stretching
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
                      mainAxisSize: MainAxisSize.min, // 👈 keeps row compact
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        if (chatData?.status == "sent") ...[
                          MySFText(
                            text: formatChatTime(DateTime.parse(
                                chatData?.createdAt ??
                                    "2025-08-29T10:40:09.139Z")),
                            color: Colors.white,
                            fontSize: width * 0.03,
                            fontWeight: FontWeight.w400,
                          ),
                          const Icon(Icons.check, size: 14, color: Colors.grey),
                        ],
                        if (chatData?.status == "delivered") ...[
                          MySFText(
                            text: formatChatTime(DateTime.parse(
                                chatData?.deliveredAt ??
                                    "2025-08-29T10:40:09.139Z")),
                            color: Colors.white,
                            fontSize: width * 0.03,
                            fontWeight: FontWeight.w400,
                          ),
                          const Icon(Icons.done_all,
                              size: 14, color: Colors.grey),
                        ],
                        if (chatData?.status == "read") ...[
                          MySFText(
                            text: formatChatTime(DateTime.parse(
                                chatData?.readAt ??
                                    "2025-08-29T10:40:09.139Z")),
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
                ? Image.network(
              height: width * 0.2,
              width: width * 0.2,
              chatData!.message,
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
                          text: formatChatTime(DateTime.parse(
                              chatData?.createdAt ??
                                  "2025-08-29T10:40:09.139Z")),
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
