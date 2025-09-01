import 'package:flutter/material.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';
import '../constants/zego_constant.dart';

// class CallPage extends StatelessWidget {
//   final String callID;
//   final String userID;
//   final String userName;
//   final bool isVideo;

//   const CallPage({
//     super.key,
//     required this.callID,
//     required this.userID,
//     required this.userName,
//     this.isVideo = false,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return ZegoUIKitPrebuiltCall(
//       appID: ZegoConfig.appId,
//       appSign: ZegoConfig.appSign,
//       userID: userID,
//       userName: userName,
//       callID: callID,
//       config: isVideo
//           ? ZegoUIKitPrebuiltCallConfig.oneOnOneVideoCall()
//           : ZegoUIKitPrebuiltCallConfig.oneOnOneVoiceCall(),
//     );
//   }
// }

class CallPage extends StatelessWidget {
  final String callID;
  final String userID;
  final String userName;
  final bool isVideo;

  const CallPage({
    super.key,
    required this.callID,
    required this.userID,
    required this.userName,
    this.isVideo = false,
  });

  // Method to send the call invitation
  void sendCallInvitation() {
    ZegoUIKitPrebuiltCallInvitationService().send(
      invitees: [ZegoCallUser(userID, userName)],
      isVideoCall: isVideo,
      callID: callID,
    );
  }

  @override
  Widget build(BuildContext context) {
    return ZegoUIKitPrebuiltCall(
      appID: ZegoConfig.appId,
      appSign: ZegoConfig.appSign,
      userID: userID,
      userName: userName,
      callID: callID,
      config: isVideo
          ? ZegoUIKitPrebuiltCallConfig.oneOnOneVideoCall()
          : ZegoUIKitPrebuiltCallConfig.oneOnOneVoiceCall(),

      // onJoinRoom: (ZegoUIKitPrebuiltCallController controller) {
      //   // This is where you can handle what happens when the call starts
      //   print('Joined call with call ID: $callID');
      // },
    );
  }
}
