import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:hooha/modules/chat/models/matched_user_model.dart';
import 'package:hooha/modules/chat/repo/chat_repository.dart';

import '../../../utils/constants/app_images.dart';
import '../../home/model/dummy_user.dart';
import '../models/message_response.dart';

class ChatController extends GetxController {
  final repository = ChatRepository();

  var isLoading = false.obs;
  var selectedTab = 0.obs;

  var matchedProfiles = Rxn<MatchedUserModel>();

  void switchTab(int index) {
    selectedTab.value = index;
  }

  @override
  void onInit() {
    super.onInit();
    getMatchedProfiles();
  }

  // Fetching matched profiles -- Your Matches section
  Future<void> getMatchedProfiles() async {
    matchedProfiles.refresh();
    try {
      isLoading.value = true;
      final response = await repository.getMatchedProfiles();

      if (response['status'] == true && response['data'] != null) {
        log("---->>> MatchedUserModel ${response['data']}");
        matchedProfiles.value = MatchedUserModel.fromJson(response['data']);
      } else {
        throw Exception(response['message'] ?? 'Failed to load user data');
      }
    } catch (e) {
      print('Error fetching user data: $e');
    } finally {
      isLoading.value = false;
    }
  }
}
