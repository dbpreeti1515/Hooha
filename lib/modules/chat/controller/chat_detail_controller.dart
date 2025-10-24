import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/forDeployment/app_controller/app_status_controller.dart';
import 'package:hooha/modules/chat/controller/chat_controller.dart';
import 'package:hooha/modules/chat/models/buy_gift_model.dart';
import 'package:hooha/modules/chat/models/gift_model.dart';
import 'package:hooha/modules/chat/models/message_response.dart';
import 'package:hooha/modules/chat/repo/chat_repository.dart';
import 'package:hooha/modules/liked_by/controller/liked_by_controller.dart';
import 'package:loader_overlay/loader_overlay.dart';

import '../../home/controller/home_controller.dart';

class ChatDetailController extends GetxController {
  // ----------------Dependency Injection-----------------
  final ChatRepository chatRepo = ChatRepository();

  final ChatController chatController = Get.put(ChatController());
  final HomeController homeController = Get.put(HomeController());
  final LikedByController likedByController = Get.put(LikedByController());
  final AppStatusController appStatusController = Get.find();
  
  // ----------------Variables-----------------
  var isLoading = false.obs;

  RxBool isBlocked = false.obs;
  RxBool isReported = false.obs;
  RxString? surpriseGiftImage = RxString('');

  var totalSurpriseGiftPacksAvailable = 0.obs;

  var normalGifts = <NormalGifts>[].obs;
  var normalGiftsForIOSTesting = <NormalGifts>[].obs;
  var surpriseGifts = <SurpriseGifts>[].obs;
  final ScrollController scrollController = ScrollController();
  RxList<String> selectedGifts = <String>[].obs;

  RxString? selectedSuperGift = RxString('');
  RxString? selectedNormalGifts = RxString('');

  final TextEditingController reportController = TextEditingController();

  var messageResponse = <MessageModel>[].obs;

  var isBuyGift = false.obs;

  var giftPurchased = false.obs;

  // ----------------Helper functions-----------------
  @override
  void onInit() {
    super.onInit();
    fetchAllGifts();
  }

  void togglePreferenceForNormal(String giftId) {
    if (selectedNormalGifts?.value == giftId) {
      selectedNormalGifts?.value = '';
    } else {
      selectedNormalGifts?.value = giftId;
    }
    // Reset purchase flag when user changes selection
    giftPurchased.value = false;
  }

// Toggle preference by ID
  void togglePreferenceForSuper(String id) {
    if (selectedSuperGift?.value == id) {
      selectedSuperGift?.value = ''; // unselect if tapped again
    } else {
      selectedSuperGift?.value = id; // replace previous
    }
    giftPurchased.value = false;
  }

  // ---------------Api Calling-----------------
  Future<void> fetchAllGifts() async {
    try {
      final response = await chatRepo.getAllGift();
      final value = GiftModel.fromJson(response);
      totalSurpriseGiftPacksAvailable.value =
          value.data?.totalSurpriseGiftPacksAvailable ?? 0;
      if (value.status == true) {
        normalGifts.value = value.data?.normalGifts ?? [];
        surpriseGifts.value = value.data?.surpriseGifts ?? [];
        normalGiftsForIOSTesting.value =
            value.data?.normalGiftsForIOSTesting ?? [];
      }
    } catch (e) {
      Fluttertoast.showToast(msg: e.toString());
    }
  }

  Future<void> surpriseGiftTapped(
      BuildContext context, MessageModel chatData) async {
    try {
      context.loaderOverlay.show();

      final response = await chatRepo.surpriseGiftTapped();

      if (response['status'] == true) {
        final data = response['data'];
        final newGiftUrl = data['giftImage'];

        log("🎁 Surprise Gift Updated: $newGiftUrl");

        // Replace the message in the RxList
        int index = messageResponse
            .indexWhere((m) => m.messageId == chatData.messageId);
        if (index != -1) {
          messageResponse[index] = chatData.copyWith(message: newGiftUrl);
          messageResponse.refresh(); // triggers UI rebuild
        }
      }
    } catch (e) {
      log("❌ Error fetching surprise gift: $e");
    } finally {
      context.loaderOverlay.hide();
    }
  }

  // Future<void> purchaseGift(
  //   BuildContext context,
  //   String? giftId,
  //   int? ammount,
  //   String transactionId,
  //   String paymentStatus,
  //   String platform,
  //   String purchaseToken,
  //   String productId,
  // ) async {
  //   if (giftId == null) return;
  //   try {
  //     // context.loaderOverlay.show();
  //     final body = {
  //       "transactionId": transactionId,
  //       "giftId": giftId,
  //       "amount": ammount,
  //       "currency": "SGD",
  //       "paymentStatus": paymentStatus,
  //       "platform": platform,
  //       "purchaseToken": purchaseToken,
  //       "productId": productId,
  //     };
  //     final response = await chatRepo.buyGift(body);
  //     final value = BuyGiftModel.fromJson(response);
  //     if (value.status == true) {
  //       // Trigger UI update
  //       surpriseGifts.refresh();
  //       totalSurpriseGiftPacksAvailable.refresh();
  //
  //       giftPurchased.value = true;
  //
  //       await fetchAllGifts();
  //       // Fluttertoast.showToast(
  //       //     msg: value.message ?? 'Gift Purchased Successfully');
  //     }
  //   } catch (e) {
  //     Fluttertoast.showToast(msg: e.toString());
  //     return;
  //   } finally {
  //     // context.loaderOverlay.hide();
  //   }
  // }
  Future<void> purchaseGift(
      BuildContext context,
      String? giftId,
      int? ammount,
      String transactionId,
      String paymentStatus,
      String platform,
      String purchaseToken,
      String productId,
      ) async {
    if (giftId == null) return;
    try {
      // context.loaderOverlay.show();
      final body = {
        "transactionId": transactionId,
        "giftId": giftId,
        "amount": ammount,
        "currency": "SGD",
        "paymentStatus": paymentStatus,
        "platform": platform,
        "purchaseToken": purchaseToken,
        "productId": productId,
      };

      log("Body of purchase gift: $body");

      final response = await chatRepo.buyGift(body);
      final value = BuyGiftModel.fromJson(response);


      log("Response of purchase gift: $response");

      if (value.status == true) {
        // Trigger UI update
        surpriseGifts.refresh();
        totalSurpriseGiftPacksAvailable.refresh();

        giftPurchased.value = true;

        await fetchAllGifts();
        // Fluttertoast.showToast(
        //     msg: value.message ?? 'Gift Purchased Successfully');
      }
    } catch (e) {
      log("Error in purchase gift: $e");
      Fluttertoast.showToast(msg: e.toString());
      return;
    } finally {
      // context.loaderOverlay.hide();
    }
  }

  SurpriseGifts? getAvailableSurpriseGift() {
    try {
      return surpriseGifts.firstWhere(
        (gift) => (gift.userRemainingGifts ?? 0) > 0,
        orElse: () => SurpriseGifts(
          id: null,
          giftTitle: null,
          giftImage: null,
          price: 0,
          giftPackOf: 0,
          userRemainingGifts: 0,
        ),
      );
    } catch (e) {
      return null;
    }
  }

  String generateRoomId(String userId1, String userId2) {
    final sorted = [userId1, userId2]..sort();
    return "${sorted[0]}_${sorted[1]}";
  }

  // Method to clear all messages (useful when switching chats)
  void clearMessages() {
    messageResponse.clear();
    messageResponse.refresh();
  }

  Future<void> fetchAllMessages(String userId, String partnerId) async {
    var roomId = generateRoomId(userId, partnerId);
    // log("---->>> Room ID: $roomId");

    try {
      final response = await chatRepo.getAllMessages(roomId);
      final value = MessageResponse.fromJson(response);
      if (value.status == true) {
        // Sort messages by creation time (oldest first)
        final sortedMessages = value.data.toList()
          ..sort((a, b) {
            final dateA = DateTime.tryParse(a.createdAt) ?? DateTime(1970);
            final dateB = DateTime.tryParse(b.createdAt) ?? DateTime(1970);
            return dateA.compareTo(dateB); // Ascending order (oldest first)
          });

        // Clear existing messages to prevent duplicates
        messageResponse.clear();
        messageResponse.value = sortedMessages;
        print("---->>> Messages: ${messageResponse.length}");
        scrollWithoutAnimationBottom();
      }
    } catch (e) {
      Fluttertoast.showToast(msg: e.toString());
    }
  }

  void scrollWithoutAnimationBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (scrollController.hasClients) {
        scrollController.jumpTo(
          scrollController.position.maxScrollExtent,
        );
      }
    });
  }

  // ----- Block User -----
  Future<void> blockUser(String userId) async {
    try {
      final body = {
        "blockedUserId": userId,
      };

      final response = await chatRepo.blockUser(body);

      if (response['status'] == true) {
        isBlocked.value = true;
      }
    } catch (e) {
      Fluttertoast.showToast(msg: e.toString());
    }
  }

  // ----- Unblock User -----
  // ----- Unblock User -----
  Future<void> unblockUser(String userId) async {
    try {
      final body = {
        "blockedUserId": userId,
      };

      final response = await chatRepo.unblockUser(body);

      if (response['status'] == true) {
        isBlocked.value = false;
      }
    } catch (e) {
      Fluttertoast.showToast(msg: e.toString());
    }
  }

  // ----- Report User -----
  Future<void> reportUser(BuildContext context, String userId) async {
    var appStatus = appStatusController.appStatus.value?.data?.appStatus;
    try {
      // context.loaderOverlay.show();
      final body = {
        "reportedUserId": userId,
        "reason": appStatus == true ?  "Apple Review" : reportController.text.trim() 
      };

      final response = await chatRepo.reportUser(body);
      if (response['status'] == true) {
        Fluttertoast.showToast(
          msg: appStatus == true ? "Blocked successfully" : response['message'] ?? 'Reported successfully',
          toastLength: Toast.LENGTH_LONG,
        );
        context.pop();
        reportController.clear();
        await chatController.getMatchedProfiles();
        await homeController.fetchMatchedProfiles();
        await likedByController.getLikedByUsers();
        Future.delayed(const Duration(milliseconds: 200), () {
          context.pop();
        });
      } else {
        context.pop();
        reportController.clear();
      }
    } catch (e) {
      log(".....error: ${e.toString()}");
    }
    // finally {
    //   context.loaderOverlay.hide();
    // }
  }
}
