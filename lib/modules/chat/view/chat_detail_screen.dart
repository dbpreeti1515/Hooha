import 'dart:developer';
import 'dart:io';
import 'dart:math' as math;
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/forDeployment/app_controller/app_status_controller.dart';
import 'package:hooha/modules/chat/models/gift_model.dart';
import 'package:hooha/modules/call/controller/call_controller.dart';
import 'package:hooha/modules/chat/widgets/bottomsheet.dart';
import 'package:hooha/modules/chat/widgets/chat_bubble.dart';
import 'package:hooha/modules/chat/widgets/gift_card.dart';
import 'package:hooha/modules/home/controller/current_user_controller.dart';
import 'package:hooha/routes/app_pages.dart';
import 'package:hooha/utils/common/custom_elevated_button.dart';
import 'package:hooha/utils/common/simple_app_bar.dart';
import 'package:hooha/utils/components/dialogue/alert_dialogue.dart';
import 'package:hooha/utils/components/images/cache_image.dart';
import 'package:hooha/utils/components/tab_bar/custom_tab_bar.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_images.dart';
import 'package:hooha/utils/constants/app_sizer.dart';
import 'package:hooha/utils/constants/app_svg.dart';
import 'package:zego_uikit/zego_uikit.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';
import '../../../data/services/chat_services.dart';
import '../../../kits/service/zego_service.dart';
import '../../../utils/customTexts/my_sf_text.dart';
import '../../inapp_purchase/controller/in_app_purchase_controller.dart';
import '../controller/chat_detail_controller.dart';
import '../models/matched_user_model.dart';
import '../models/message_response.dart';
import 'package:visibility_detector/visibility_detector.dart';

class ChatDetailScreen extends StatefulWidget {
  final UserInfoModel userInfo;

  const ChatDetailScreen({super.key, required this.userInfo});

  @override
  State<ChatDetailScreen> createState() => _ChatDetailScreenState();
}

class _ChatDetailScreenState extends State<ChatDetailScreen>
    with WidgetsBindingObserver {
  final ChatService chatService = ChatService();
  final CurrentUserController currentUserController = Get.find();
  final TextEditingController messageController = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  final ChatDetailController chatController = Get.put(ChatDetailController());
  final CallController callController = Get.put(CallController());

  final AppStatusController appStatusController = Get.find();
  final GlobalKey _moreMenuKey = GlobalKey();

  // Add loading state for chat messages
  final RxBool isLoadingMessages = true.obs;

  // final StripeController stripeController = Get.put(StripeController());

  @override
  void initState() {
    var currentId = currentUserController.userModel.value?.data?.userId ?? '';
    super.initState();

    ZegoService().initializeSession();

    // ✅ Clear previous chat messages immediately to prevent flickering
    chatController.clearMessages();

    // ✅ initialize socket & join chat
    chatService.initializeSocket(currentId, context);
    chatService.joinChat(widget.userInfo.id ?? '');

    // ✅ listen for keyboard open/close (system metrics)
    WidgetsBinding.instance.addObserver(this);

    // ✅ Small delay to ensure UI clears before loading new messages
    Future.delayed(const Duration(milliseconds: 50), () {
      // ✅ fetch messages from API
      chatController
          .fetchAllMessages(currentId, widget.userInfo.id ?? '')
          .then((_) {
        isLoadingMessages.value = false; // Hide loading state
        Future.delayed(const Duration(milliseconds: 200), scrollToBottom);
      });
    });

    // ✅ focus listener (manual focus detection)
    _focusNode.addListener(() {
      if (_focusNode.hasFocus) {
        debugPrint("📱 Keyboard OPEN (focus)");
      } else {
        debugPrint("📴 Keyboard CLOSED (focus)");
      }
      scrollToBottom();
    });

    // ✅ listen for status updates (delivered/read)
    chatService.messagesStatusUpdateStream.listen((msg) {
      final messageId = msg['messageId'] ?? '';
      final status = msg['status'] ?? '';
      final readAt = msg['readAt'] ?? "2025-08-29T10:40:09.139Z";
      final deliveredAt = msg['deliveredAt'] ?? '2025-08-29T10:40:09.139Z';

      final index = chatController.messageResponse.indexWhere(
        (m) => m.messageId == messageId,
      );

      if (index != -1) {
        final oldMessage = chatController.messageResponse[index];
        final updatedMessage = MessageModel(
          messageId: oldMessage.messageId,
          roomId: oldMessage.roomId,
          sender: oldMessage.sender,
          receiver: oldMessage.receiver,
          message: oldMessage.message,
          type: oldMessage.type,
          createdAt: oldMessage.createdAt,
          status: status,
          readAt: readAt,
          deliveredAt: deliveredAt,
        );
        chatController.messageResponse[index] = updatedMessage;
        chatController.messageResponse.refresh();
      }
    });

    // ✅ listen for new messages
    chatService.messagesStream.listen((msg) {
      debugPrint("🔥 New message in Stream: $msg");

      final messageModel = MessageModel(
        messageId: msg['messageId'] ?? '',
        roomId: msg['roomId'] ?? '',
        sender: msg['senderId'] ?? '',
        receiver: msg['receiverId'] ?? '',
        message: msg['message'] ?? '',
        type: msg['type'] ?? '',
        createdAt: msg['createdAt'] ?? DateTime.now().toIso8601String(),
        status: msg['status'] ?? 'sent',
        readAt: msg['readAt'] ?? '',
        deliveredAt: msg['deliveredAt'] ?? '',
      );

      final currentId =
          currentUserController.userModel.value?.data?.userId ?? '';
      final isSender = messageModel.sender == currentId;

      // mark as read if it's incoming
      if (!isSender &&
          (messageModel.status == "delivered" ||
              messageModel.status == "sent")) {
        chatService.messageRead(messageModel.messageId, messageModel.receiver);
        // Update the message status to read
        final updatedMessage = messageModel.copyWith(status: "read");
        // Update the message in the list
        final messageIndex = chatController.messageResponse.indexWhere(
          (m) => m.messageId == messageModel.messageId,
        );
        if (messageIndex != -1) {
          chatController.messageResponse[messageIndex] = updatedMessage;
        }
      }

      // Insert message in correct chronological position
      _insertMessageInOrder(messageModel);
      chatController.messageResponse.refresh(); // 🔥 update UI
      scrollToBottom();
    });

    // ✅ ensure on first build we scroll down
    WidgetsBinding.instance.addPostFrameCallback((_) => scrollToBottom());
  }

// 👇 this will trigger on keyboard open/close
  @override
  void didChangeMetrics() {
    final bottomInset = WidgetsBinding.instance.window.viewInsets.bottom;
    final isKeyboardOpen = bottomInset > 0.0;

    if (isKeyboardOpen) {
      scrollToBottom();
    }
    super.didChangeMetrics();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    chatService.dispose();
    _focusNode.dispose();
    isLoadingMessages.close(); // Close the loading state stream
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

  // Insert message in correct chronological order
  void _insertMessageInOrder(MessageModel newMessage) {
    // Check if message already exists to prevent duplicates
    final existingMessageIndex = chatController.messageResponse.indexWhere(
      (msg) => msg.messageId == newMessage.messageId,
    );

    if (existingMessageIndex != -1) {
      debugPrint(
          "Message already exists, skipping duplicate: ${newMessage.messageId}");
      return;
    }

    // Validate messageId is not empty
    if (newMessage.messageId.isEmpty) {
      debugPrint("Skipping message with empty messageId");
      return;
    }

    final messageDate =
        DateTime.tryParse(newMessage.createdAt) ?? DateTime.now();

    // Find the correct position to insert the message
    int insertIndex = chatController.messageResponse.length;

    for (int i = 0; i < chatController.messageResponse.length; i++) {
      final existingDate =
          DateTime.tryParse(chatController.messageResponse[i].createdAt) ??
              DateTime(1970);
      if (messageDate.isBefore(existingDate)) {
        insertIndex = i;
        break;
      }
    }

    // Insert the message at the correct position
    chatController.messageResponse.insert(insertIndex, newMessage);
    debugPrint(
        "Inserted message at index $insertIndex: ${newMessage.messageId}");
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    // var appStatus = appStatusController.appStatus.value?.data?.appStatus;

    return Scaffold(
        backgroundColor: AppColors.chatBackground,
        resizeToAvoidBottomInset: true,
        appBar: SimpleAppbar(
          title: widget.userInfo.name?.capitalize ?? '',
          leadingIcon: Icon(
            Icons.arrow_back_ios,
            color: Colors.white,
            size: AppRes.width * 0.049,
          ),
          profileIcon: InkWell(
            onTap: () {
              context.push(AppRoutes.USER_DETAIL_SCREEN,
                  extra: {"userId": widget.userInfo.id, "origin": "chat"});
            },
            child: ClipRRect(
              borderRadius: BorderRadius.circular(width * 0.1),
              child: CacheImage(
                image: widget.userInfo.image ?? '',
                fit: BoxFit.cover,
                emptyImage: AppImages.dummyProfile,
                emptyWidget: Image.asset(AppImages.dummyProfile),
              ),
            ),
          ),
          actions: [
            SizedBox(
              width: width * 0.15,
              child: currentUserController.userModel.value?.data?.planName ==
                      'Basic'
                  ? InkWell(
                      onTap: () {
                        AlertMessege.showAlert(
                          context,
                          cancelTap: () {
                            context.pop();
                          },
                          confirmTap: () {
                            context.push(AppRoutes.SUBSCRIPTION_SCREEN);
                            context.pop();
                          },
                          imageIcon: AppImages.membershipIcon,
                          title: currentUserController
                                  .userModel.value?.data?.planName ??
                              'Basic',
                        );
                      },
                      child: SvgPicture.asset(
                        AppSvg.videoCall,
                        colorFilter: ColorFilter.mode(
                          AppColors.white,
                          BlendMode.srcIn,
                        ),
                      ),
                    )
                  : ZegoSendCallInvitationButton(
                      onPressed: (code, message, p2) {
                        callController.startCall(
                            "video", widget.userInfo.id.toString());
                      },
                      callID:
                          "call_${currentUserController.userModel.value?.data?.userId}_${widget.userInfo.id}",
                      isVideoCall: true,
                      resourceID: "hooha_resource",
                      timeoutSeconds: 30,
                      invitees: [
                        ZegoUIKitUser(
                          id: widget.userInfo.id.toString(),
                          name: widget.userInfo.name.toString(),
                        ),
                      ],
                      icon: ButtonIcon(
                        icon: SvgPicture.asset(
                          AppSvg.videoCall,
                          colorFilter: ColorFilter.mode(
                            AppColors.white,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                      iconSize: Size(width * 0.08, width * 0.08),
                    ),
            ),
            SizedBox(
              width: width * 0.1,
              child: currentUserController.userModel.value?.data?.planName ==
                      'Basic'
                  ? InkWell(
                      onTap: () {
                        AlertMessege.showAlert(
                          context,
                          cancelTap: () {
                            context.pop();
                          },
                          confirmTap: () {
                            context.push(AppRoutes.SUBSCRIPTION_SCREEN);
                            context.pop();
                          },
                          imageIcon: AppImages.membershipIcon,
                          title: currentUserController
                                  .userModel.value?.data?.planName ??
                              'Basic',
                        );
                      },
                      child: SvgPicture.asset(
                        AppSvg.callIcon,
                        colorFilter: ColorFilter.mode(
                          AppColors.white,
                          BlendMode.srcIn,
                        ),
                      ),
                    )
                  : ZegoSendCallInvitationButton(
                      onPressed: (code, message, p2) {
                        callController.startCall(
                            "audio", widget.userInfo.id.toString());
                      },
                      callID:
                          "call_${currentUserController.userModel.value?.data?.userId}_${widget.userInfo.id}",
                      isVideoCall: false,
                      resourceID: "hooha_resource",
                      timeoutSeconds: 30,
                      invitees: [
                        ZegoUIKitUser(
                          id: widget.userInfo.id.toString(),
                          name: widget.userInfo.name.toString(),
                        ),
                      ],
                      icon: ButtonIcon(
                        icon: SvgPicture.asset(
                          AppSvg.callIcon,
                          colorFilter: ColorFilter.mode(
                            AppColors.white,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                      iconSize: Size(width * 0.07, width * 0.07),
                    ),
            ),
            SizedBox(
                width: width * 0.1,
                child: GestureDetector(
                  key: _moreMenuKey,
                  onTap: () {
                    _showOptionsMenu(context, width);
                  },
                  child: Icon(
                    Icons.more_vert,
                    color: AppColors.white,
                    size: width * 0.07,
                  ),
                )),
            SizedBox(width: width * 0.035),
          ],
        ),
        body: SafeArea(
          bottom: true,
          child: Obx(
            () {
              final isBlockedByMe = widget.userInfo.isBlockedByMe ?? false;
              final hasBlockedMe = widget.userInfo.hasBlockedMe ?? false;
              return Stack(
                children: [
                  Obx(() {
                    if (isLoadingMessages.value) {
                      // Show loading indicator while fetching messages
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CircularProgressIndicator(
                              color: AppColors.primary,
                            ),
                            SizedBox(height: height * 0.02),
                            MySFText(
                              text: "Loading messages...",
                              color: AppColors.white,
                              fontSize: width * 0.04,
                              fontWeight: FontWeight.w400,
                            ),
                          ],
                        ),
                      );
                    } else if (chatController.messageResponse.isEmpty) {
                      // Show empty state when no messages
                      return Center(
                        child: _TypingUserAnimation(
                          width: width,
                          height: height,
                          imageUrl: widget.userInfo.image ?? '',
                        ),
                      );
                    } else {
                      // Show messages
                      return ListView.builder(
                        controller: chatController.scrollController,
                        itemCount: chatController.messageResponse.length,
                        padding: EdgeInsets.only(
                          top: height * 0.01,
                          bottom: height * 0.12,
                        ),
                        itemBuilder: (context, index) {
                          var message = chatController.messageResponse[index];
                          var currentId = currentUserController
                                  .userModel.value?.data?.userId ??
                              '';
                          bool isSender = message.sender == currentId;

                          // Parse message date
                          DateTime messageDate =
                              DateTime.tryParse(message.createdAt) ??
                                  DateTime.now();

                          // Check if need to show date divider
                          bool showDateDivider = false;
                          if (index == 0) {
                            showDateDivider = true;
                          } else {
                            var prevMessage =
                                chatController.messageResponse[index - 1];
                            DateTime prevDate =
                                DateTime.tryParse(prevMessage.createdAt) ??
                                    DateTime.now();
                            if (messageDate.day != prevDate.day ||
                                messageDate.month != prevDate.month ||
                                messageDate.year != prevDate.year) {
                              showDateDivider = true;
                            }
                          }

                          return VisibilityDetector(
                            key: Key("chat_item_$index"),
                            onVisibilityChanged: (visibilityInfo) {
                              if (visibilityInfo.visibleFraction > 0) {
                                if (!isSender) {
                                  debugPrint(
                                      "Sender message visible → index: $index");
                                  if (message.status == "delivered" ||
                                      message.status == "sent") {
                                    chatService.messageRead(
                                        message.messageId, message.receiver);
                                  }
                                } else {
                                  debugPrint(
                                      "Receiver message visible → index: $index");
                                }
                              }
                            },
                            child: Column(
                              children: [
                                if (showDateDivider)
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                        vertical: height * 0.01),
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 12, vertical: 6),
                                      decoration: BoxDecoration(
                                        color: Colors.grey.shade300,
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Text(
                                        _formatDateDivider(messageDate),
                                        style: const TextStyle(
                                            color: Colors.black87,
                                            fontSize: 12),
                                      ),
                                    ),
                                  ),

                                // Your chat bubble
                                ChatBubble(
                                  isSender: isSender,
                                  chatData: message,
                                ),
                              ],
                            ),
                          );
                        },
                      );
                    }
                  }),
                  chatController.isBlocked.value ||
                          isBlockedByMe ||
                          hasBlockedMe
                      ? Align(
                          alignment: Alignment.bottomCenter,
                          child: ClipRRect(
                            child: BackdropFilter(
                              filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                              child: Container(
                                height: width * .20,
                                decoration: BoxDecoration(
                                  color: Colors.white
                                      .withOpacity(0.2), // glass effect
                                ),
                                padding: EdgeInsets.symmetric(
                                  horizontal: width * 0.04,
                                  vertical: height * 0.011,
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Container(
                                            padding: EdgeInsets.symmetric(
                                                horizontal: width * 0.04,
                                                vertical: height * 0.011),
                                            decoration: BoxDecoration(
                                              color: AppColors.white,
                                              borderRadius:
                                                  BorderRadius.circular(
                                                      width * 0.09),
                                              border: Border.all(
                                                width: width * .0002,
                                                color: AppColors.secondary,
                                              ),
                                            ),
                                            child: MySFText(
                                                text: isBlockedByMe
                                                    ? "You have blocked ${widget.userInfo.name}"
                                                    : "You have been blocked",
                                                color: AppColors.secondary,
                                                fontSize: width * 0.035,
                                                fontWeight: FontWeight.w500),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        )
                      : Align(
                          alignment: Alignment.bottomCenter,
                          child: ClipRRect(
                            // borderRadius: BorderRadius.circular(40),
                            child: BackdropFilter(
                              filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                              child: Container(
                                height: width * .20,
                                decoration: BoxDecoration(
                                  color: Colors.white
                                      .withOpacity(0.2), // glass effect
                                ),
                                padding: EdgeInsets.symmetric(
                                  horizontal: width * 0.04,
                                  vertical: height * 0.011,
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
                                                  BorderRadius.circular(
                                                      width * 0.09),
                                              border: Border.all(
                                                width: width * .0002,
                                                color: AppColors.secondary,
                                              ),
                                            ),
                                            child: TextField(
                                              controller:
                                                  messageController, // 👈 added
                                              focusNode:
                                                  _focusNode, // 👈 attach focus node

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
                                                        messageController.text
                                                            .trim();
                                                    if (text.isNotEmpty) {
                                                      chatService.sendMessage(
                                                          text, "text", '');
                                                      messageController.clear();
                                                      Future.delayed(
                                                          const Duration(
                                                              milliseconds:
                                                                  100),
                                                          scrollToBottom);
                                                    }
                                                  },
                                                  child: SvgPicture.asset(
                                                    AppSvg.sendMessageIcon,
                                                    fit: BoxFit.scaleDown,
                                                  ),
                                                ),
                                                suffixIconConstraints:
                                                    BoxConstraints(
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
                                        // appStatus == true
                                        //     ? SizedBox.shrink()
                                        //     :
                                        GestureDetector(
                                          onTap: () {
                                            showModalBottomSheet(
                                              context: context,
                                              isScrollControlled: true,
                                              backgroundColor:
                                                  AppColors.background,
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.vertical(
                                                  top: Radius.circular(
                                                      width * .075),
                                                ),
                                              ),
                                              builder: (context) {
                                                return giftBottomSheet(context);
                                              },
                                            );
                                          },
                                          child: CircleAvatar(
                                            backgroundColor:
                                                AppColors.background,
                                            radius: width * 0.07,
                                            child: SvgPicture.asset(
                                              AppSvg.gift,
                                              fit: BoxFit.scaleDown,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                ],
              );
            },
          ),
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

  void _showOptionsMenu(BuildContext context, double width) {
    final RenderBox overlay =
        Overlay.of(context).context.findRenderObject() as RenderBox;
    final RenderBox? button =
        _moreMenuKey.currentContext?.findRenderObject() as RenderBox?;

    final Offset rightTop = button?.localToGlobal(Offset(button.size.width, 0),
            ancestor: overlay) ??
        Offset(overlay.size.width, kToolbarHeight);
    final Offset rightBottom = button?.localToGlobal(
            button.size.bottomRight(Offset.zero),
            ancestor: overlay) ??
        Offset(overlay.size.width, kToolbarHeight + 1);

    final RelativeRect position = RelativeRect.fromRect(
      Rect.fromPoints(rightTop, rightBottom),
      Offset.zero & overlay.size,
    );

    showMenu<String>(
      context: context,
      position: position,
      color: AppColors.chatBlueGrey,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(width * 0.02),
      ),
      items: [
        PopupMenuItem<String>(
          value: chatController.isBlocked.value ? 'unblock' : 'block',
          child: Row(
            children: [
              Icon(
                chatController.isBlocked.value ? Icons.lock_open : Icons.block,
                color: AppColors.white,
                size: width * 0.05,
              ),
              SizedBox(width: width * 0.03),
              MySFText(
                text: chatController.isBlocked.value ? 'Unblock' : 'Block',
                color: AppColors.white,
                fontSize: width * 0.035,
                fontWeight: FontWeight.w500,
              ),
            ],
          ),
        ),
        PopupMenuItem<String>(
          value: 'report',
          child: Row(
            children: [
              Icon(
                Icons.report,
                color: AppColors.white,
                size: width * 0.05,
              ),
              SizedBox(width: width * 0.03),
              MySFText(
                text: 'Report',
                color: AppColors.white,
                fontSize: width * 0.035,
                fontWeight: FontWeight.w500,
              ),
            ],
          ),
        ),
      ],
    ).then((String? value) {
      if (value != null) {
        _handleMenuAction(value, context);
      }
    });
  }

  void _handleMenuAction(String action, BuildContext context) {
    switch (action) {
      case 'block':
        _showBlockConfirmation(context);
        break;
      case 'unblock':
        chatController.unblockUser(widget.userInfo.id.toString());
        Fluttertoast.showToast(
          msg: "${widget.userInfo.name} has been unblocked",
          backgroundColor: AppColors.chatBlueGrey,
          textColor: AppColors.white,
        );
        break;
      case 'report':
        _showReportConfirmation(
          context,
        );
        break;
    }
  }

  void _showBlockConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: AppColors.chatBlueGrey,
          title: MySFText(
              text: "Block User",
              color: AppColors.white,
              fontSize: AppSizer.width * 0.035,
              fontWeight: FontWeight.w500),
          content: MySFText(
              text:
                  "Are you sure you want to block ${widget.userInfo.name}? You won't be able to send or receive messages from this user.",
              color: AppColors.white,
              fontSize: AppSizer.width * 0.035,
              fontWeight: FontWeight.w500),
          actions: [
            TextButton(
              onPressed: () {
                context.pop();
              },
              child: Text("Cancel"),
            ),
            TextButton(
              onPressed: () {
                chatController.blockUser(widget.userInfo.id.toString());
                Fluttertoast.showToast(
                  msg: "${widget.userInfo.name} has been blocked",
                  backgroundColor: AppColors.chatBlueGrey,
                  textColor: AppColors.white,
                );
                context.pop();
              },
              child: Text("Block"),
            ),
          ],
        );
      },
    );
  }

  void _showReportConfirmation(
    BuildContext context,
  ) {
    Bottomsheet.showReportUser(context,
        controller: chatController.reportController, proceedTap: () {
      if (chatController.reportController.text.isNotEmpty) {
        chatController.reportUser(context, widget.userInfo.id ?? '');
      } else {
        Fluttertoast.showToast(
          msg: "Please enter a reason to report",
          backgroundColor: AppColors.error,
          textColor: AppColors.white,
        );
      }
    });
  }

  Widget giftBottomSheet(BuildContext context) {
    var appStatus = appStatusController.appStatus.value?.data?.appStatus;
    final ChatDetailController controller = Get.put(ChatDetailController());
    final InAppPurchaseController inAppPurchaseController =
        Get.put(InAppPurchaseController(context));
    var normalGifts = controller.normalGifts;
    var surpriseGifts = controller.surpriseGifts;
    var normalGiftsForIOSTesting = controller.normalGiftsForIOSTesting;

    final gradient = LinearGradient(
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
      stops: const [0.0, 0.29, 0.63, 1.0],
      colors: const [
        Color(0xFF5F3AFF),
        Color(0xFFFC5E9B),
        Color(0xFF5F3AFF),
        Color(0xFFFC5E9B),
      ],
    );

    final mq = MediaQuery.of(context).size;
    List<String> tabs = ['Gifts', 'Surprise Gift'];

    List<Widget> tabViews = [
      Column(crossAxisAlignment: CrossAxisAlignment.center, children: [
        SizedBox(
          height: mq.height * 0.32, // set bottom sheet height
          child: Column(
            children: [
              // 🔹 Gift Grid
              Expanded(
                child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    childAspectRatio: 0.75,
                    crossAxisSpacing: mq.width * 0.005,
                    mainAxisSpacing: mq.width * 0.01,
                    crossAxisCount: 3,
                  ),
                  itemCount: appStatus == true
                      ? normalGiftsForIOSTesting.length
                      : normalGifts.length,
                  itemBuilder: (context, index) {
                    var normalGift = appStatus == true
                        ? normalGiftsForIOSTesting[index]
                        : normalGifts[index];
                    return Obx(() {
                      bool isSelected = controller.selectedNormalGifts!
                          .contains(normalGift.id.toString());

                      return Column(
                        children: [
                          GestureDetector(
                            onTap: () {
                              controller.togglePreferenceForNormal(
                                  normalGift.id.toString());
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                gradient: isSelected ? gradient : null,
                                borderRadius:
                                    BorderRadius.circular(mq.width * .035),
                              ),
                              padding: EdgeInsets.all(mq.width * .005),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: AppColors.chatBlueGrey,
                                  borderRadius:
                                      BorderRadius.circular(mq.width * .03),
                                ),
                                child: GiftCard(
                                  imageUrl: normalGift.giftImage,
                                  giftName: normalGift.giftTitle,
                                  giftPrice: normalGift.price.toString(),
                                  width: mq.width * 0.30,
                                  height: mq.width * 0.35,
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    });
                  },
                ),
              ),

              Obx(() {
                bool isSelected = controller.selectedNormalGifts!.isNotEmpty;
                return isSelected
                    ? CustomElevatedButton(
                        onPressed: () {
                          context.pop();
                          showModalBottomSheet(
                            context: context,
                            isScrollControlled: true,
                            backgroundColor: AppColors.background,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.vertical(
                                top: Radius.circular(20),
                              ),
                            ),
                            builder: (context) {
                              return Obx(() {
                                final selectedItems = appStatus == true
                                    ? normalGiftsForIOSTesting
                                        .where((gift) => controller
                                            .selectedNormalGifts!
                                            .contains(gift.id.toString()))
                                        .toList()
                                    : normalGifts
                                        .where((gift) => controller
                                            .selectedNormalGifts!
                                            .contains(gift.id.toString()))
                                        .toList();

                                return SizedBox(
                                  height: mq.height * 0.4,
                                  child: Column(
                                    children: [
                                      SizedBox(
                                        height: mq.height * 0.02,
                                      ),
                                      Container(
                                        width: mq.width * .15,
                                        height: mq.height * .005,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              mq.width * .04),
                                          color: AppColors.lightgrey,
                                        ),
                                      ),
                                      SizedBox(height: mq.height * 0.02),
                                      Row(
                                        children: [
                                          SizedBox(width: mq.width * 0.02),
                                          Align(
                                            alignment: Alignment.topLeft,
                                            child: InkWell(
                                              onTap: () => context.pop(),
                                              child: Icon(
                                                Icons
                                                    .arrow_back_ios_new_rounded,
                                                color: AppColors.white,
                                              ),
                                            ),
                                          ),
                                          SizedBox(width: mq.width * 0.23),
                                          Align(
                                            alignment: Alignment.topCenter,
                                            child: MySFText(
                                              text: 'Your Selected Gift',
                                              color: AppColors.white,
                                              fontWeight: FontWeight.w600,
                                              fontSize: AppSizer.fontSize20,
                                              textAlign: TextAlign.center,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Expanded(
                                        child: Center(
                                          child: Obx(() {
                                            final selectedId = controller
                                                        .selectedNormalGifts
                                                        ?.value
                                                        .isNotEmpty ==
                                                    true
                                                ? controller
                                                    .selectedNormalGifts!.value
                                                : null;

                                            final selectedGift = appStatus ==
                                                    true
                                                ? normalGiftsForIOSTesting
                                                    .firstWhere(
                                                    (gift) =>
                                                        gift.id.toString() ==
                                                        selectedId,
                                                    orElse: () => NormalGifts(
                                                      id: '',
                                                      giftTitle: '',
                                                      giftImage: '',
                                                      price: 0,
                                                    ),
                                                  )
                                                : normalGifts.firstWhere(
                                                    (gift) =>
                                                        gift.id.toString() ==
                                                        selectedId,
                                                    orElse: () => NormalGifts(
                                                      id: '',
                                                      giftTitle: '',
                                                      giftImage: '',
                                                      price: 0,
                                                    ),
                                                  );
                                            return Container(
                                              decoration: BoxDecoration(
                                                gradient: isSelected
                                                    ? gradient
                                                    : null,
                                                borderRadius:
                                                    BorderRadius.circular(
                                                        mq.width * .035),
                                              ),
                                              padding: EdgeInsets.all(
                                                  mq.width * .005),
                                              child: GiftCard(
                                                imageUrl:
                                                    selectedGift.giftImage,
                                                giftName:
                                                    selectedGift.giftTitle,
                                                giftPrice: selectedGift.price
                                                    .toString(),
                                                width: mq.width * 0.35,
                                                height: mq.width * 0.35,
                                              ),
                                            );
                                          }),
                                        ),
                                      ),
                                      SafeArea(
                                        child: ReusableButton(
                                          onTap: controller.giftPurchased.value
                                              ? () {
                                                  // Send Gift
                                                  if (selectedItems.first
                                                              .giftImage !=
                                                          null ||
                                                      selectedItems.first
                                                              .giftImage !=
                                                          '') {
                                                    chatService.sendMessage(
                                                        selectedItems.first
                                                                .giftImage ??
                                                            "",
                                                        "image",
                                                        "");
                                                  }
                                                  context.pop();
                                                  controller.giftPurchased
                                                      .value = false;
                                                }
                                              : () {
                                                  // purchase gift
                                                  final selectedGift =
                                                      selectedItems.first;

                                                  final giftName =
                                                      selectedGift.giftTitle;
                                                  final giftProductId;

                                                  giftProductId =
                                                      inAppPurchaseController
                                                          .getGiftProductId(
                                                              giftName ?? '');

                                                  print(
                                                      ' my gift id is ${giftProductId} and gift name ${giftName}');

                                                  inAppPurchaseController
                                                      .handleOneTimePurchase(
                                                    productId:
                                                        giftProductId, // or "cakeGift", etc.
                                                    amount: selectedGift.price
                                                            ?.toDouble() ??
                                                        0.0,
                                                    planId:
                                                        selectedGift.id ?? '',
                                                    paymentType: "gift",
                                                  );

                                                  // stripeController.buyGift(
                                                  //   context,
                                                  //   selectedGift.price ?? 0,
                                                  //   selectedGift.id ?? '',
                                                  // );

                                                  print(
                                                      "Purchasing gifts: ${selectedGift.id} and ${selectedGift.price}");
                                                },
                                          text: controller.giftPurchased.value
                                              ? "Send"
                                              : "Proceed to Purchase",
                                          backgroundColor: AppColors.primary,
                                          textColor: AppColors.white,
                                          width: mq.width * .75,
                                          height: mq.width * .15,
                                        ),
                                      ),
                                      SizedBox(height: mq.height * .02)
                                    ],
                                  ),
                                );
                              });
                            },
                          );
                        },
                        text: 'Select Gift',
                        buttonColor: AppColors.primary,
                        textColor: AppColors.white,
                        buttonWidth: mq.width * .9,
                      )
                    : const SizedBox.shrink();
              }),
            ],
          ),
        ),
      ]),
      // Surprise Gift Ui
      Column(crossAxisAlignment: CrossAxisAlignment.center, children: [
        Obx(() {
          final total = controller.totalSurpriseGiftPacksAvailable.value;
          return Column(
            children: [
              Align(
                alignment: Alignment.topRight,
                child: Container(
                  width: mq.width * .35,
                  padding: EdgeInsets.all(mq.width * .01),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.chatBlueGrey,
                    borderRadius: BorderRadius.circular(mq.width * .015),
                  ),
                  child: MySFText(
                    text: "Boxes Left : $total",
                    color: AppColors.white,
                  ),
                ),
              ),
              SizedBox(height: mq.height * .04),
              total == 0
                  ? SizedBox(
                      height: mq.height * 0.253, // set bottom sheet height
                      child: Column(
                        children: [
                          // 🔹 Gift Grid
                          Expanded(
                            child: GridView.builder(
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                childAspectRatio: 0.78,
                                crossAxisSpacing: mq.width * 0.02,
                                mainAxisSpacing: mq.width * 0.02,
                                crossAxisCount: 3,
                              ),
                              itemCount: surpriseGifts.length,
                              itemBuilder: (context, index) {
                                var surpriseGift = surpriseGifts[index];
                                return Obx(() {
                                  bool isSelected =
                                      controller.selectedSuperGift?.value ==
                                          surpriseGift.id.toString();
                                  return Column(
                                    children: [
                                      GestureDetector(
                                        onTap: () {
                                          controller.togglePreferenceForSuper(
                                              surpriseGift.id.toString());
                                        },
                                        child: Container(
                                          decoration: BoxDecoration(
                                            gradient:
                                                isSelected ? gradient : null,
                                            borderRadius: BorderRadius.circular(
                                                mq.width * .035),
                                          ),
                                          padding:
                                              EdgeInsets.all(mq.width * .005),
                                          child: Container(
                                            decoration: BoxDecoration(
                                              color: AppColors.chatBlueGrey,
                                              borderRadius:
                                                  BorderRadius.circular(
                                                      mq.width * .03),
                                            ),
                                            child: GiftCard(
                                              imageUrl: surpriseGift.giftImage,
                                              giftName: surpriseGift.giftTitle,
                                              giftPrice:
                                                  surpriseGift.price.toString(),
                                              giftPackOf: surpriseGift
                                                  .giftPackOf
                                                  .toString(),
                                              width: mq.width * 0.28,
                                              height: mq.width * 0.35,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  );
                                });
                              },
                            ),
                          ),
                          // 🔹 Button at bottom
                          Obx(() {
                            bool isSelected = controller
                                    .selectedSuperGift?.value.isNotEmpty ??
                                false;

                            final selectGift = surpriseGifts.firstWhere(
                              (gift) =>
                                  gift.id.toString() ==
                                  controller.selectedSuperGift?.value,
                              orElse: () => SurpriseGifts(
                                id: '',
                                giftTitle: '',
                                giftImage: '',
                                price: 0,
                                giftPackOf: 0,
                              ),
                            );

                            return SafeArea(
                              child: ReusableButton(
                                text: isSelected && selectGift.id!.isNotEmpty
                                    ? controller.giftPurchased.value
                                        ? 'Send'
                                        : "Buy ${selectGift.giftPackOf} Boxes"
                                    : "Select a surprise Box",
                                onTap: isSelected
                                    ? controller.giftPurchased.value
                                        ? () {
                                            // send button pressed
                                            context.pop();
                                            controller.giftPurchased.value =
                                                false;
                                          }
                                        : () {
                                            final selectedGift = selectGift;

                                            final giftName =
                                                selectedGift.giftTitle;
                                            final giftProductId =
                                                inAppPurchaseController
                                                    .getGiftProductId(
                                                        giftName ?? '');

                                            inAppPurchaseController
                                                .handleOneTimePurchase(
                                              productId:
                                                  giftProductId, // or "cakeGift", etc.
                                              amount: selectedGift.price
                                                      ?.toDouble() ??
                                                  0.0,
                                              planId: selectedGift.id ?? '',
                                              paymentType: "gift",
                                            );

                                            // stripeController.buyGift(
                                            //   context,
                                            //   selectGift.price ?? 0,
                                            //   selectGift.id ?? '',
                                            // );
                                          }
                                    : () {},
                                backgroundColor: isSelected
                                    ? AppColors.primary
                                    : AppColors.lightgrey,
                                borderRadius: mq.width * .04,
                                textColor: AppColors.white,
                                width: mq.width * .9,
                                height: mq.width * .15,
                              ),
                            );
                          })
                        ],
                      ),
                    )
                  :
                  // Obx(() {

                  //     return
                  Column(
                      children: [
                        Container(
                          width: mq.width * .27,
                          height: mq.width * .28,
                          padding: EdgeInsets.all(mq.width * .025),
                          decoration: BoxDecoration(
                            color: AppColors.chatBlueGrey,
                            borderRadius:
                                BorderRadius.circular(mq.width * .035),
                          ),
                          child: SvgPicture.asset(
                            AppSvg.giftBox,
                            width: (mq.width * .3) * 0.5,
                            fit: BoxFit.contain,
                          ),
                        ),
                        SizedBox(height: mq.height * .03),
                        total == 0
                            ? CustomElevatedButton(
                                text: 'Buy Gift',
                                onPressed: () {
                                  controller.isBuyGift.value = true;
                                },
                                buttonColor: AppColors.primary,
                                borderRadius: mq.width * .04,
                                textColor: AppColors.white,
                                buttonWidth: mq.width * .8,
                              )
                            : CustomElevatedButton(
                                text: 'Send',
                                onPressed: () async {
                                  final availableGift =
                                      controller.getAvailableSurpriseGift();

                                  log("---->>> availableGift?.id ${availableGift?.id}");

                                  if (availableGift != null &&
                                      (availableGift.id?.isNotEmpty ?? false)) {
                                    chatService.sendMessage(
                                      availableGift.giftImage ?? "",
                                      "image",
                                      availableGift.id ?? "",
                                    );

                                    await controller.fetchAllGifts();

                                    // decrement local count since 1 gift is sent
                                    // availableGift.copyWith(
                                    //   userRemainingGifts:
                                    //       (availableGift.userRemainingGifts ??
                                    //               1) -
                                    //           1,
                                    // );

                                    controller.surpriseGifts.refresh();
                                    controller.totalSurpriseGiftPacksAvailable
                                        .refresh();
                                    context.pop();
                                  } else {
                                    context.pop();
                                    Fluttertoast.showToast(
                                        msg: "No available gifts left!");
                                  }
                                },
                                buttonColor: AppColors.primary,
                                borderRadius: mq.width * .04,
                                textColor: AppColors.white,
                                buttonWidth: mq.width * .8,
                              ),
                      ],
                    ),
              //   }
              // ),
            ],
          );
        }),
      ])
    ];
    return SafeArea(
      child: Container(
        height: mq.height * .45,
        padding: EdgeInsets.all(mq.width * .04),
        child: Column(
          children: [
            Container(
              width: mq.width * .15,
              height: mq.height * .005,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(mq.width * .04),
                color: AppColors.lightgrey,
              ),
            ),
            SizedBox(height: mq.height * .02),

            // Tab bar
            Expanded(
              child: CustomTabBar(
                tabs: tabs,
                tabViews: tabViews,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AnimatedChatBubble extends StatefulWidget {
  final double width;
  final double height;
  const _AnimatedChatBubble({required this.width, required this.height});

  @override
  State<_AnimatedChatBubble> createState() => _AnimatedChatBubbleState();
}

class _AnimatedChatBubbleState extends State<_AnimatedChatBubble>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            // Sine wave for smooth left-right movement
            double offsetX = 30 * math.sin(_controller.value * 2 * math.pi);
            return Transform.translate(
              offset: Offset(offsetX, 0),
              child: Transform.scale(
                scale: 0.85 + 0.15 * math.cos(_controller.value * 2 * math.pi),
                child: Text(
                  "💬",
                  style: TextStyle(fontSize: widget.width * 0.18),
                ),
              ),
            );
          },
        ),
        SizedBox(height: widget.height * 0.02),
        TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: 1),
          duration: const Duration(milliseconds: 900),
          curve: Curves.easeInOut,
          builder: (context, value, child) {
            return Opacity(
              opacity: value,
              child: Transform.translate(
                offset: Offset(0, 10 * (1 - value)),
                child: MySFText(
                  text: "No messages yet.\nStart the conversation!",
                  color: Colors.white,
                  fontSize: widget.width * 0.04,
                  fontWeight: FontWeight.w400,
                  textAlign: TextAlign.center,
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

class _TypingUserAnimation extends StatefulWidget {
  final double width;
  final double height;
  final String imageUrl;
  const _TypingUserAnimation({
    required this.width,
    required this.height,
    required this.imageUrl,
  });

  @override
  State<_TypingUserAnimation> createState() => _TypingUserAnimationState();
}

class _TypingUserAnimationState extends State<_TypingUserAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            double offsetY = 10 * math.sin(_controller.value * 2 * math.pi);
            return Transform.translate(
              offset: Offset(0, offsetY),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Text(
                    "💬",
                    style: TextStyle(fontSize: widget.width * 0.18),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 9.0, left: 1.0),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        // color: Colors.white.withOpacity(0.85),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          DotWidget(),
                          SizedBox(width: 4),
                          DotWidget(delay: 0.2),
                          SizedBox(width: 4),
                          DotWidget(delay: 0.4),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
        SizedBox(height: widget.height * 0.02),
        TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: 1),
          duration: const Duration(milliseconds: 900),
          curve: Curves.easeInOut,
          builder: (context, value, child) {
            return Opacity(
              opacity: value,
              child: MySFText(
                text: "No messages yet.\nStart the conversation!",
                color: Colors.white,
                fontSize: widget.width * 0.04,
                fontWeight: FontWeight.w400,
                textAlign: TextAlign.center,
              ),
            );
          },
        ),
      ],
    );
  }
}

// Helper widget for animated typing dots
class DotWidget extends StatefulWidget {
  final double delay;
  const DotWidget({super.key, this.delay = 0});

  @override
  State<DotWidget> createState() => _DotWidgetState();
}

class _DotWidgetState extends State<DotWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat();
    _animation = Tween<double>(begin: 0.3, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Interval(widget.delay, 1.0, curve: Curves.easeInOut),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _animation,
      child: Container(
        width: 7,
        height: 7,
        decoration: BoxDecoration(
          color: Colors.grey[700],
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}
