import 'package:get/get.dart';

import '../../../utils/constants/app_images.dart';
import '../../home/model/dummy_user.dart';

class ChatController extends GetxController {
  var selectedTab = 0.obs;

  void switchTab(int index) {
    selectedTab.value = index;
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



