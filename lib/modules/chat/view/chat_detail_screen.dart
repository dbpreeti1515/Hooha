import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:hooha/kits/call/call_page.dart';
import 'package:hooha/modules/chat/widgets/chat_bubble.dart';
import 'package:hooha/modules/chat/widgets/gift_bottomsheet.dart';
import 'package:hooha/modules/home/controller/current_user_controller.dart';
import 'package:hooha/utils/common/simple_app_bar.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_images.dart';
import 'package:hooha/utils/constants/app_sizer.dart';
import 'package:hooha/utils/constants/app_svg.dart';
import '../../../data/services/chat_services.dart';
import '../../../kits/controller/call_controller.dart';
import '../controller/chat_controller.dart';
import '../models/matched_user_model.dart';
import '../models/message_response.dart';

class ChatDetailScreen extends StatefulWidget {
  final UserInfoModel userInfo;

  ChatDetailScreen({super.key, required this.userInfo});

  @override
  State<ChatDetailScreen> createState() => _ChatDetailScreenState();
}

class _ChatDetailScreenState extends State<ChatDetailScreen> {
  final ChatService chatService = ChatService();
  final CurrentUserController currentUserController = Get.find();
  final TextEditingController messageController = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  final ChatController chatController = Get.put(ChatController());


  final CallController callCtrl = Get.put(CallController());

  @override
  void initState() {
    var currentId = currentUserController.userModel.value?.data?.userId ?? '';
    super.initState();
    chatService.initializeSocket(currentId);
    chatService.joinChat(widget.userInfo.id ?? '');
    chatController.fetchAllMessages(currentId, widget.userInfo.id ?? '');

    _focusNode.addListener(() {
      if (_focusNode.hasFocus) {
        print("📱 Keyboard OPEN");
      } else {
        print("📴 Keyboard CLOSED");
      }
      scrollToBottom();
    });

    chatService.messagesStream.listen((msg) {
      print("🔥 New message in Stream: $msg");
      var messageId = msg['messageId'] ?? '';
      var roomId = msg['roomId'] ?? '';
      var sender = msg['senderId'] ?? '';
      var receiver = msg['receiverId'] ?? '';
      var message = msg['message'] ?? '';
      var sentAt = msg['sentAt'] ?? '';
      var messageModel = MessageModel(
        messageId: messageId,
        roomId: roomId,
        sender: sender,
        receiver: receiver,
        message: message,
        sentAt: sentAt,
      );
      chatController.messageResponse.add(messageModel);

      scrollToBottom();
      // UI ko update karo (Provider, GetX, Riverpod, etc)
    });
  }

  @override
  void dispose() {
    chatService.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (chatController.scrollController.hasClients) {
        chatController.scrollController.animateTo(
          chatController.scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;


    return Scaffold(
        backgroundColor: AppColors.chatBackground,
        resizeToAvoidBottomInset: true,
        appBar: SimpleAppbar(
          title: widget.userInfo.name ?? '',
          videoTap: () {
            callCtrl.callUser(
              targetUserId: widget.userInfo.id.toString(),
              isVideo: true,
            );
          },
          callTap: () {
            callCtrl.callUser(
              targetUserId: widget.userInfo.id.toString(),
              isVideo: false,
            );
          },

          // videoTap: () {
          //   Navigator.push(
          //     context,
          //     MaterialPageRoute(
          //       builder: (context) => CallPage(
          //         callID: "vc_${currentUser?.userId}_${widget.userInfo.id}",
          //         userID: currentUser?.userId ?? '',
          //         userName: currentUser?.name ?? '',
          //         isVideo: true,
          //       ),
          //     ),
          //   );
          // },
          // callTap: () {
          //   Navigator.push(
          //     context,
          //     MaterialPageRoute(
          //       builder: (context) => CallPage(
          //         callID: "call_${currentUser?.userId}_${widget.userInfo.id}",
          //         userID: currentUser?.userId ?? '',
          //         userName: currentUser?.name ?? '',
          //         isVideo: false,
          //       ),
          //     ),
          //   );
          // },

          leadingIcon: Icon(
            Icons.arrow_back_ios,
            color: Colors.white,
            size: AppRes.width * 0.049,
          ),
          actionWidget1: SvgPicture.asset(AppSvg.videoCall,
              colorFilter: ColorFilter.mode(AppColors.white, BlendMode.srcIn)),
          actionWidget2: SvgPicture.asset(AppSvg.callIcon,
              colorFilter: ColorFilter.mode(AppColors.white, BlendMode.srcIn)),
          profileIcon: Image.network(
            widget.userInfo.image ?? '',
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => Image.asset(
              AppImages.dummyProfile,
              fit: BoxFit.fitWidth,
            ),
          ),
        ),
        body: Obx(
          () {
            if (chatController.isLoading.value) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }
            return Stack(
              children: [
                ListView.builder(
                    controller: chatController.scrollController,
                    itemCount: chatController.messageResponse.length ?? 0,
                    padding: EdgeInsets.only(
                        top: height * 0.01, bottom: height * 0.12),
                    itemBuilder: (context, index) {
                      var message = chatController.messageResponse[index];
                      var currentId =
                          currentUserController.userModel.value?.data?.userId ??
                              '';
                      bool isSender = message.sender == currentId;
                      // Parse message date
                      DateTime messageDate =
                          DateTime.tryParse(message.sentAt) ?? DateTime.now();

                      // Check if need to show date divider
                      bool showDateDivider = false;
                      if (index == 0) {
                        showDateDivider = true;
                      } else {
                        var prevMessage =
                            chatController.messageResponse[index - 1];
                        DateTime prevDate =
                            DateTime.tryParse(prevMessage.sentAt) ??
                                DateTime.now();
                        if (messageDate.day != prevDate.day ||
                            messageDate.month != prevDate.month ||
                            messageDate.year != prevDate.year) {
                          showDateDivider = true;
                        }
                      }

                      return Column(
                        children: [
                          if (showDateDivider)
                            Padding(
                              padding:
                                  EdgeInsets.symmetric(vertical: height * 0.01),
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 6),
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade300,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  _formatDateDivider(messageDate),
                                  style: TextStyle(
                                      color: Colors.black87, fontSize: 12),
                                ),
                              ),
                            ),
                          ChatBubble(
                            message: message.message,
                            isSender: isSender,
                            time:
                                formatChatTime(DateTime.parse(message.sentAt)),
                          ),
                        ],
                      );
                    }),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Container(
                    height: _focusNode.hasFocus ? width * .2 : width * .25,
                    decoration: BoxDecoration(
                      color: AppColors.whiteBlur.withAlpha((.3 * 255).round()),
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(width * 0.03),
                        topRight: Radius.circular(width * 0.03),
                      ),
                    ),
                    padding: EdgeInsets.symmetric(
                      horizontal: width * 0.04,
                      vertical: height * 0.01,
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: width * 0.04),
                                decoration: BoxDecoration(
                                  color: AppColors.white,
                                  borderRadius:
                                      BorderRadius.circular(width * 0.09),
                                  border: Border.all(
                                    width: width * .0002,
                                    color: AppColors.secondary,
                                  ),
                                ),
                                child: TextField(
                                  controller: messageController, // 👈 added
                                  focusNode: _focusNode, // 👈 attach focus node
                                  style: TextStyle(
                                    fontSize: width * 0.035,
                                    color: AppColors.secondary,
                                  ),
                                  decoration: InputDecoration(
                                    hintText: 'Start typing...',
                                    border: InputBorder.none,
                                    suffixIcon: GestureDetector(
                                      onTap: () {
                                        final text =
                                            messageController.text.trim();
                                        if (text.isNotEmpty) {
                                          chatService.sendMessage(text);
                                          messageController
                                              .clear(); // 👈 clear after sending
                                        }
                                      },
                                      child: SvgPicture.asset(
                                        AppSvg.sendMessageIcon,
                                        fit: BoxFit.scaleDown,
                                      ),
                                    ),
                                    suffixIconConstraints: BoxConstraints(
                                      minHeight: width * 0.035,
                                      minWidth: width * 0.035,
                                    ),
                                    hintStyle: TextStyle(
                                      color: AppColors.secondary,
                                      fontSize: width * 0.035,
                                    ),
                                  ),
                                  cursorColor: AppColors.darkgrey,
                                ),
                              ),
                            ),
                            SizedBox(width: width * 0.03),
                            GestureDetector(
                              onTap: () {
                                showGiftBottomSheet(context);
                              },
                              child: CircleAvatar(
                                backgroundColor: AppColors.background,
                                radius: width * 0.07,
                                child: SvgPicture.asset(
                                  AppSvg.gift,
                                  fit: BoxFit.scaleDown,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: height * 0.005),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ));
  }

  String _formatDateDivider(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final msgDate = DateTime(date.year, date.month, date.day);

    if (msgDate == today) {
      return "Today";
    } else if (msgDate == yesterday) {
      return "Yesterday";
    } else {
      return "${date.day}-${date.month}-${date.year}"; // Or use intl for better format
    }
  }
}
