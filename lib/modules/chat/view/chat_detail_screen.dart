import 'dart:math' as math;
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:hooha/data/datasources/local/user_prefrence.dart';
import 'package:hooha/kits/constants/zego_constant.dart';
import 'package:hooha/modules/chat/widgets/chat_bubble.dart';
import 'package:hooha/modules/chat/widgets/gift_bottomsheet.dart';
import 'package:hooha/modules/home/controller/current_user_controller.dart';
import 'package:hooha/utils/common/simple_app_bar.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_images.dart';
import 'package:hooha/utils/constants/app_sizer.dart';
import 'package:hooha/utils/constants/app_svg.dart';
import 'package:zego_uikit/zego_uikit.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';
import 'package:zego_uikit_signaling_plugin/zego_uikit_signaling_plugin.dart';
import '../../../data/services/chat_services.dart';
import '../../../kits/call/call_page.dart';
import '../../../kits/controller/call_controller.dart';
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

class _ChatDetailScreenState extends State<ChatDetailScreen> {
  final ChatService chatService = ChatService();
  final CurrentUserController currentUserController = Get.find();
  final TextEditingController messageController = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  final ChatDetailController chatController = Get.put(ChatDetailController());
  TextInputType _keyboardLockMode = TextInputType.text;
  // TextInputType _keyboardLockMode = TextInputType.text;

  final CallController callCtrl = Get.put(CallController());

  @override
  void initState() {
    initializeSession();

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

    chatService.messagesStatusUpdateStream.listen((msg) {
      var messageId = msg['messageId'] ?? '';
      var status = msg['status'] ?? '';
      var readAt = msg['readAt'] ?? "2025-08-29T10:40:09.139Z";
      var deliveredAt = msg['deliveredAt'] ?? '2025-08-29T10:40:09.139Z';
      // Find the message in the list
      var index = chatController.messageResponse.indexWhere(
        (m) => m.messageId == messageId,
      );

      if (index != -1) {
        // Update status
        var oldMessage = chatController.messageResponse[index];
        var updatedMessage = MessageModel(
          messageId: oldMessage.messageId,
          roomId: oldMessage.roomId,
          sender: oldMessage.sender,
          receiver: oldMessage.receiver,
          message: oldMessage.message,
          createdAt: oldMessage.createdAt,
          status: status, // ✅ updated status
          readAt: readAt ?? oldMessage.readAt,
          deliveredAt: deliveredAt ?? oldMessage.deliveredAt,
        );
        // Replace in the list
        chatController.messageResponse[index] = updatedMessage;
        chatController.messageResponse.refresh(); // ✅ trigger UI update
      }
    });

    chatService.messagesStream.listen((msg) {
      print("🔥 New message in Stream: $msg");
      var messageId = msg['messageId'] ?? '';
      var roomId = msg['roomId'] ?? '';
      var sender = msg['senderId'] ?? '';
      var receiver = msg['receiverId'] ?? '';
      var message = msg['message'] ?? '';
      var createdAt = msg['createdAt'] ?? '2025-08-29T10:40:09.139Z';
      var status = msg['status'] ?? '';
      var readAt = msg['readAt'] ?? '2025-08-29T10:40:09.139Z';
      var deliveredAt = msg['deliveredAt'] ?? '2025-08-29T10:40:09.139Z';
      var messageModel = MessageModel(
        messageId: messageId,
        roomId: roomId,
        sender: sender,
        receiver: receiver,
        message: message,
        createdAt: createdAt,
        status: status,
        readAt: readAt,
        deliveredAt: deliveredAt,
      );

      var currentId = currentUserController.userModel.value?.data?.userId ?? '';
      bool isSender = sender == currentId;

      if (!isSender) {
        // debugPrint(
        ///  "Sender message visible → index: $index");
        if (messageModel.status == "delivered" ||
            messageModel.status == "sent") {
          chatService.messageRead(message.messageId, message.receiver);
          messageModel = messageModel.copyWith(status: "read");
        }
      }
      chatController.messageResponse.add(messageModel);
      chatController.messageResponse.refresh(); // trigger UI update
      // }

      scrollToBottom();
      // UI ko update karo (Provider, GetX, Riverpod, etc)
    });
  }

  Future<void> initializeSession() async {
    try {
      final prefs = UserPreferences();
      final userId = await prefs.getUserId();
      if (userId == null || userId.isEmpty) {
        throw Exception("❌ User ID not found in storage");
      }

      // 1. Await population of userModel
      await currentUserController.getCurrentUser();

      // 2. Read from the reactive model
      final id = currentUserController.userModel.value?.data?.userId ?? '';
      final name = currentUserController.userModel.value?.data?.name ?? '';

      if (id.isEmpty || name.isEmpty) {
        throw Exception("❌ Missing user ID or name for Zego init");
      }

      // 3. Initialize Zego Call Service
      ZegoUIKitPrebuiltCallInvitationService().init(
        appID: ZegoConfig.appId,
        appSign: ZegoConfig.appSign,
        userID: userId,
        userName: name,
        notificationConfig: ZegoCallInvitationNotificationConfig(),
        plugins: [ZegoUIKitSignalingPlugin()],
        config: ZegoCallInvitationConfig(
          canInvitingInCalling: true,
        ),
        requireConfig: (data) {
          return data.type == ZegoCallInvitationType.videoCall
              ? ZegoUIKitPrebuiltCallConfig.oneOnOneVideoCall()
              : ZegoUIKitPrebuiltCallConfig.oneOnOneVoiceCall();
        },
      );

      print("✅ Zego Call Service initialized in UserSessionInitializer");
    } catch (e) {
      print("❌ Failed during session init: $e");
      Fluttertoast.showToast(msg: "User session failed");
    } finally {
      // setState(() {
      //   isLoading = false;
      // });
    }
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
        appBar: AppBar(
          actions: [
            ZegoSendCallInvitationButton(
              callID: "call_${currentUserController.userModel.value?.data?.userId}_${widget.userInfo.id}",
              isVideoCall: true,
              resourceID: "hooha_resource",
              invitees: [
                ZegoUIKitUser(
                  id: widget.userInfo.id.toString(),
                  name: widget.userInfo.name.toString(),
                ),
              ],
            ),

            
            ZegoSendCallInvitationButton(
              callID: "call_${currentUserController.userModel.value?.data?.userId}_${widget.userInfo.id}",
              isVideoCall: false,
              resourceID: "hooha_resource",
              invitees: [
                ZegoUIKitUser(
                  id: widget.userInfo.id.toString(),
                  name: widget.userInfo.name.toString(),
                ),
              ],
            )
          ],
        ),

        // appBar: SimpleAppbar(
        //   title: widget.userInfo.name?.capitalize ?? '',

        //   videoTap: () async {
        //     print(
        //         "TAPPED ON VIDEO CALL\nwidget.userInfo.id.toString() ---->> ${widget.userInfo.id.toString()}\n"
        //         "user name ---->> ${widget.userInfo.name}");
        //     // await callCtrl.callUser(
        //     //   targetUserId: widget.userInfo.id.toString(),
        //     //   targetUserName: widget.userInfo.name?.toString() ?? '',
        //     //   isVideo: true,
        //     // );

        //     String callID =
        //         "call_${currentUserController.userModel.value?.data?.userId}_${widget.userInfo.id}";
        //     String userID = widget.userInfo.id ?? '';
        //     String userName = widget.userInfo.name ?? '';

        //     ZegoUIKitPrebuiltCallInvitationService().send(
        //       notificationTitle: "Phone",
        //       notificationMessage: "Phone Uthaa le re",
        //       timeoutSeconds: 30,
        //       invitees: [ZegoCallUser(userID, userName)],
        //       resourceID: "hooha_resource",
        //       isVideoCall: true,
        //       callID: callID,
        //     );
        //     // show toast based on ok
        //   },

        //   callTap: () {
        //     print(
        //         "TAPPED ON AUDIO CALL\nwidget.userInfo.id.toString() ---->> ${widget.userInfo.id.toString()}\n"
        //         "user name ---->> ${widget.userInfo.name}");

        //     String callID =
        //         "call_${currentUserController.userModel.value?.data?.userId}_${widget.userInfo.id}";
        //     String userID = widget.userInfo.id ?? '';
        //     String userName = widget.userInfo.name ?? '';

        //     print(
        //         "////callID ---->> $callID <> userID ---->> $userID <> userName ---->> $userName");

        //     // Send the call invitation for an audio call
        //     // final success =
        //     ZegoUIKitPrebuiltCallInvitationService().send(
        //       timeoutSeconds: 30,
        //       invitees: [ZegoCallUser(userID, userName)],
        //       resourceID: "hooha_resource",
        //       isVideoCall: false,
        //       callID: callID,
        //     );
        //   },

        //   /// controller logic
        //   // callTap: () async {
        //   //   print("TAPPED ON AUDIO CALL\nwidget.userInfo.id.toString() ---->> ${widget.userInfo.id.toString()}\n"
        //   //       "user name ---->> ${widget.userInfo.name.toString()}");
        //   //   await callCtrl.callUser(
        //   //     targetUserId: widget.userInfo.id.toString(),
        //   //     targetUserName: widget.userInfo.name?.toString() ?? '',
        //   //     isVideo: false,
        //   //   );
        //   // },

        //   leadingIcon: Icon(
        //     Icons.arrow_back_ios,
        //     color: Colors.white,
        //     size: AppRes.width * 0.049,
        //   ),
        //   actionWidget1: SvgPicture.asset(AppSvg.videoCall,
        //       colorFilter: ColorFilter.mode(AppColors.white, BlendMode.srcIn)),
        //   actionWidget2: SvgPicture.asset(AppSvg.callIcon,
        //       colorFilter: ColorFilter.mode(AppColors.white, BlendMode.srcIn)),
        //   profileIcon: ClipRRect(
        //     borderRadius: BorderRadius.circular(width * 0.1),
        //     child: Image.network(
        //       widget.userInfo.image ?? '',
        //       fit: BoxFit.cover,
        //       errorBuilder: (context, error, stackTrace) => Image.asset(
        //         AppImages.dummyProfile,
        //         fit: BoxFit.fitWidth,
        //       ),
        //     ),
        //   ),
        // ),

        body: SafeArea(
          bottom: true,
          child: Obx(
            () {
              if (chatController.isLoading.value) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }
              // if (chatController.messageResponse.isEmpty) {
              //   return Center(
              //     child: _TypingUserAnimation(
              //       width: width,
              //       height: height,
              //       imageUrl: widget.userInfo.image ?? '',
              //     ),
              //   );
              // }
              return Stack(
                children: [
                  chatController.messageResponse.isEmpty
                      ? Center(
                          child: _TypingUserAnimation(
                            width: width,
                            height: height,
                            imageUrl: widget.userInfo.image ?? '',
                          ),
                        )
                      : ListView.builder(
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
                                          borderRadius:
                                              BorderRadius.circular(20),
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
                        ),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: ClipRRect(
                      // borderRadius: BorderRadius.circular(40),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                        child: Container(
                          height: width * .20,
                          decoration: BoxDecoration(
                            color:
                                Colors.white.withOpacity(0.2), // glass effect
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
                                            BorderRadius.circular(width * 0.09),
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
                                        // textInputAction:
                                        // TextInputAction.newline,
                                        style: TextStyle(
                                          fontSize: width * 0.035,
                                          color: AppColors.secondary,
                                        ),
                                        decoration: InputDecoration(
                                          hintText: 'Start typing...',
                                          border: InputBorder.none,
                                          // prefixIcon: GestureDetector(
                                          //   child: Icon(
                                          //       Icons.emoji_emotions_outlined,
                                          //       color: Colors.grey),
                                          //   onTap: () {
                                          //     print("Emoji icon tapped");
                                          //   _keyboardLockMode = TextInputType.emoji;
                                          //   },
                                          // ),
                                          // prefixIconConstraints: BoxConstraints(
                                          //   minHeight: width * 0.035,
                                          //   minWidth: width * 0.035,
                                          // ),
                                          suffixIcon: GestureDetector(
                                            onTap: () {
                                              final text =
                                                  messageController.text.trim();
                                              if (text.isNotEmpty) {
                                                chatService.sendMessage(
                                                    text, "text");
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
  const DotWidget({this.delay = 0});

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
