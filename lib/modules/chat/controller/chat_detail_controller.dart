import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:hooha/modules/chat/models/gift_model.dart';
import 'package:hooha/modules/chat/models/message_response.dart';
import 'package:hooha/modules/chat/repo/chat_repository.dart';

class ChatDetailController extends GetxController {
  // ----------------Variables-----------------
  var isLoading = false.obs;
  var normalGifts = <NormalGifts>[].obs;

  var surpriseGifts = <SurpriseGifts>[].obs;

  RxList<String> selectedGifts = <String>[].obs;
  var isBuyGift = false.obs;

  // ----------------Helper functions-----------------
  @override
  void onInit() {
    super.onInit();
    fetchAllGifts();
  }

  void setInitialSelected(List<String> ids) {
    selectedGifts.assignAll(ids);
  }

  // Toggle preference by ID
  void togglePreference(String id) {
    if (selectedGifts.contains(id)) {
      selectedGifts.remove(id);
    } else {
      selectedGifts.add(id);
    }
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
}
