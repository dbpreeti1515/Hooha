import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:hooha/modules/chat/models/buy_gift_model.dart';
import 'package:hooha/modules/chat/models/gift_model.dart';
import 'package:hooha/modules/chat/models/message_response.dart';
import 'package:hooha/modules/chat/repo/chat_repository.dart';
import 'package:loader_overlay/loader_overlay.dart';

class ChatDetailController extends GetxController {
  // ----------------Variables-----------------
  var isLoading = false.obs;
  var normalGifts = <NormalGifts>[].obs;

  var surpriseGifts = <SurpriseGifts>[].obs;

  RxList<String> selectedGifts = <String>[].obs;

  RxString? selectedSuperGift = RxString('');
  RxString? selectedNormalGifts = RxString('');

  var isBuyGift = false.obs;

  var giftPurchased = false.obs;

  // ----------------Helper functions-----------------
  @override
  void onInit() {
    super.onInit();
    fetchAllGifts();
  }

  void setInitialSelected(List<String> ids) {
    selectedGifts.assignAll(ids);
  }

  void togglePreferenceForNormal(String giftId) {
    if (selectedNormalGifts!.value == giftId) {
      selectedNormalGifts!.value = '';
    } else {
      selectedNormalGifts!.value = giftId;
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

  // ----------------Dependency Injection-----------------
  final ChatRepository chatRepo = ChatRepository();

  // ---------------Api Calling-----------------
  Future<void> fetchAllGifts() async {
    try {
      isLoading.value = true;
      final response = await chatRepo.getAllGift();
      final value = GiftModel.fromJson(response);
      if (value.status == true) {
        normalGifts.value = value.data?.normalGifts ?? [];
        surpriseGifts.value = value.data?.surpriseGifts ?? [];
      }
    } catch (e) {
      Fluttertoast.showToast(msg: e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> purchaseGift(
      BuildContext context, String? giftId, int? ammount) async {
    try {
      context.loaderOverlay.show();
      final body = {
        "transactionId": "txn_${DateTime.now().millisecondsSinceEpoch}",
        "giftId": giftId,
        "amount": ammount,
        "currency": "USD",
        "paymentStatus": "completed"
      };
      final response = await chatRepo.buyGift(body);
      final value = BuyGiftModel.fromJson(response);
      if (value.status == true) {
        giftPurchased.value = true;
        // print(value.data?.giftId);
        // print('*****************************$giftPurchased');
        Fluttertoast.showToast(
            msg: value.message ?? 'Gift Purchased Successfully');
      }
    } catch (e) {
      Fluttertoast.showToast(msg: e.toString());
      return;
    } finally {
      context.loaderOverlay.hide();
    }
  }
}
