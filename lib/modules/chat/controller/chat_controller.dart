import 'dart:developer';

import 'package:get/get.dart';
import 'package:hooha/modules/chat/models/matched_user_model.dart';
import 'package:hooha/modules/chat/repo/chat_repository.dart';

import '../../../utils/constants/app_images.dart';
import '../../home/model/dummy_user.dart';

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

  // Dummy data for messages and calls
  List<Map<String, dynamic>> get chatMessages => [
        {
          'user': DummyUser(
            name: "Margaret",
            age: 24,
            image: 'assets/images/user1.jpg',
            zodiacIcon: '',
          ),
          'message': 'Hello! Just checking in to see how you’ve been...',
          'time': '08:30 AM',
          'unreadCount': 2,
        },
        {
          'user': DummyUser(
            name: "Michael Torres",
            age: 28,
            image: 'assets/images/user2.jpg',
            zodiacIcon: '',
          ),
          'message': 'Hi! I’ve been great, thanks for asking!',
          'time': '09:00 AM',
          'unreadCount': 0,
        },
        {
          'user': DummyUser(
            name: "Emily Johnson",
            age: 26,
            image: 'assets/images/user3.jpg',
            zodiacIcon: '',
          ),
          'message': 'Hello! Things have been busy but good!',
          'time': '09:15 AM',
          'unreadCount': 0,
        },
      ];

  List<Map<String, dynamic>> get callLogs => [
        {
          'user': DummyUser(
            name: 'Dawn Howell',
            age: 23,
            image: AppImages.dummyUserOne,
            zodiacIcon: '',
          ),
          'message': 'Outgoing call',
          'time': '08:30 AM',
          'type': 'outgoing',
        },
        {
          'user': DummyUser(
            name: 'Emma Watson',
            age: 25,
            image: AppImages.dummyUserThree,
            zodiacIcon: '',
          ),
          'message': 'Missed Call',
          'time': '09:30 AM',
          'type': 'missed',
        },
        {
          'user': DummyUser(
            name: 'Shane Paul',
            age: 25,
            image: AppImages.dummyUserTwo,
            zodiacIcon: '',
          ),
          'message': 'Disconnected Call',
          'time': '10:30 AM',
          'type': 'disconnected',
        },
      ];
}
