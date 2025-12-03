import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/forDeployment/app_controller/app_status_controller.dart';
import 'package:hooha/modules/call/controller/call_controller.dart';
import 'package:hooha/modules/chat/widgets/bottomsheet.dart';
import 'package:hooha/modules/chat/widgets/chat_bubble.dart';
import 'package:hooha/modules/chat/widgets/gift_bottom_sheet.dart';
import 'package:hooha/modules/chat/widgets/typing_user_animation.dart';
import 'package:hooha/modules/home/controller/current_user_controller.dart';
import 'package:hooha/routes/app_pages.dart';
import 'package:hooha/utils/common/simple_app_bar.dart';
import 'package:hooha/utils/components/dialogue/alert_dialogue.dart';
import 'package:hooha/utils/components/images/cache_image.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_images.dart';
import 'package:hooha/utils/constants/app_sizer.dart';
import 'package:hooha/utils/constants/app_svg.dart';
import 'package:zego_uikit/zego_uikit.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';
import '../../../data/services/chat_services.dart';
import '../../../kits/service/zego_service.dart';
import '../../../utils/customTexts/my_sf_text.dart';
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
    Get.put<ZegoService>(ZegoService(context));
    var currentId = currentUserController.userModel.value?.data?.userId ?? '';
    super.initState();

    chatController.isBlocked.value = widget.userInfo.isBlockedByMe ?? false;

    // ZegoService().initializeSession(); 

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

    var currentUser = currentUserController.userModel.value?.data;

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      }, 
      child: Scaffold(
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
                child: currentUser?.planName == 'Basic'
                    ? InkWell(
                        onTap: () {
                          AlertMessege.showAlert(
                            context,
                            cancelTap: () {
                              context.pop();
                            },
                            confirmTap: () {
                              context.push(AppRoutes.SUBSCRIPTION_SCREEN, extra: {
                                "origin": "chat_detail",
                              });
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
                    : currentUser?.remainingCallMinutes == 0
                        ? InkWell(
                            onTap: () {
                              AlertMessege.showAlert(
                                context,
                                cancelTap: () {
                                  context.pop();
                                },
                                confirmTap: () {
                                  context.push(AppRoutes.SUBSCRIPTION_SCREEN,
                                      extra: {
                                        "origin": "chat_detail",
                                      });
                                  context.pop();
                                },
                                imageIcon: AppImages.membershipIcon,
                                title: "Video Call",
                                message: "You have no remaining call minutes",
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
                child: currentUser?.planName == 'Basic'
                    ? InkWell(
                        onTap: () {
                          AlertMessege.showAlert(
                            context,
                            cancelTap: () {
                              context.pop();
                            },
                            confirmTap: () {
                              context.push(AppRoutes.SUBSCRIPTION_SCREEN,
                                  extra: {"origin": "chat_detail"});
                            },
                            imageIcon: AppImages.membershipIcon,
                            title: currentUser?.planName ?? 'Basic',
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
                    : currentUser?.remainingCallMinutes == 0
                        ? InkWell(
                            onTap: () {
                              AlertMessege.showAlert(
                                context,
                                message: "You have no remaining call minutes",
                                cancelTap: () {
                                  context.pop();
                                },
                                confirmTap: () {
                                  context.push(AppRoutes.SUBSCRIPTION_SCREEN,
                                      extra: {
                                        "origin": "chat_detail",
                                      });
                                  context.pop();
                                },
                                imageIcon: AppImages.membershipIcon,
                                title: "Audio Call",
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
                final isBlockedByMe = chatController.isBlocked.value;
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
                          child: TypingUserAnimation(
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
                                      chatService.messageRead(message.messageId, message.receiver);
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
                                          chatController
                                              .formatDateDivider(messageDate),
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
          )),
    );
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
    ).then((String? value) async {
      if (value != null) {
        await _handleMenuAction(value, context);
      }
    });
  }

  Future<void> _handleMenuAction(String action, BuildContext context) async {
    switch (action) {
      case 'block':
        _showBlockConfirmation(context);
        break;
      case 'unblock':
        await chatController.unblockUser(widget.userInfo.id.toString());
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
              onPressed: () async {
                await chatController.blockUser(widget.userInfo.id.toString());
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
}
