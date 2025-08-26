import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/modules/home/controller/home_controller.dart';
import 'package:hooha/utils/constants/app_images.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';

import '../../../routes/app_pages.dart';
import '../../home/model/dummy_user.dart';
import '../controller/chat_controller.dart';

class ChatList extends StatelessWidget {
  final ChatController controller;
  final double height;
  final double width;
  final bool isCallLog;

  const ChatList({
    super.key,
    required this.controller,
    required this.width,
    required this.height,
    required this.isCallLog,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: controller.matchedProfiles.value!.chats!.length,
      separatorBuilder: (_, __) => const Divider(color: Colors.white12),
      itemBuilder: (context, index) {
        final userData = controller.matchedProfiles.value!.chats?[index];

        return ListTile(
          contentPadding: EdgeInsets.zero,
          leading: CircleAvatar(
            radius: width * 0.07,
            backgroundColor: Colors.white,
            child: Padding(
              padding: const EdgeInsets.all(1.0),
              child: CircleAvatar(
                radius: width * 0.068,
                backgroundColor: Color(0xFF04B2F8),
                child: ClipOval(
                  child: Image.network(
                    userData?.image ?? '',
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: double.infinity,
                    errorBuilder: (context, error, stackTrace) => Image.asset(
                      AppImages.dummyProfile,
                      fit: BoxFit.fitWidth,
                    ),
                  ),
                ),
              ),
            ),
          ),
          title: Text(
            userData?.name ?? '',
            style: TextStyle(
              color: Colors.white,
              fontSize: width * 0.04,
              fontWeight: FontWeight.w500,
            ),
          ),
          onTap: () {
            var json = userData as Object;
            context.pushNamed(AppRoutes.CHAT_DETAIL_SCREEN, extra: json);
          },
        );
      },
    );
  }
}
