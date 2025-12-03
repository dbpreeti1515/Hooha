import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/modules/chat/controller/chat_detail_controller.dart';
import 'package:hooha/modules/chat/widgets/bottomsheet.dart';
import 'package:hooha/modules/home/controller/home_controller.dart';
import 'package:hooha/modules/registrations/controller/subscription_screen_controller.dart';
import 'package:hooha/utils/constants/app_svg.dart';
import 'package:hooha/utils/utils.dart';
import 'package:lottie/lottie.dart';
import '../../../forDeployment/app_controller/app_status_controller.dart';
import '../../../utils/common/custom_elevated_button.dart';
import '../../../utils/constants/app_colors.dart';
import '../../../utils/constants/app_images.dart';
import '../../../utils/customTexts/my_sf_text.dart';
import '../../liked_by/controller/liked_by_controller.dart';
import '../controller/user_detail_controller.dart';
import '../widgets/my_icon_button.dart';

class UserDetailScreen extends StatefulWidget {
  final String userId;
  final String origin;

  const UserDetailScreen(
      {super.key, required this.userId, required this.origin});

  @override
  State<UserDetailScreen> createState() => _UserDetailScreenState();
}

class _UserDetailScreenState extends State<UserDetailScreen> {
  final HomeController controller = Get.put(HomeController());
  final AppStatusController appStatusController = Get.find();
  final SubscriptionScreenController subscriptionScreenController = Get.find();
  final UserDetailController userDetailController =
      Get.put(UserDetailController());
  final ChatDetailController chatController = Get.put(ChatDetailController());
  final LikedByController likedByController = Get.put(LikedByController());
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _moreMenuKey = GlobalKey();

  bool showMenu = true;
  double blurValue = 0.0;
  @override
  void initState() {
    super.initState();
    userDetailController.getUserDetails(widget.userId);
    _scrollController.addListener(() {
      if (_scrollController.offset > 50 && showMenu) {
        setState(() => showMenu = false); // hide dots when scrolled down
        blurValue =
            (userDetailController.userModel.value?.data?.images?.length ?? 0) *
                5;
      } else if (_scrollController.offset <= 50 && !showMenu) {
        setState(() => showMenu = true); // show dots when back at top
        blurValue = 0;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.sizeOf(context).height;
    var width = MediaQuery.sizeOf(context).width;
    var appStatus = appStatusController.appStatus.value?.data?.appStatus;
    return SafeArea(
      child: Scaffold(
        body: Obx(() {
          if (userDetailController.isLoading.value) {
            return Center(
              child: Lottie.asset("assets/lottie/wave_loader.json", height: height * 0.1,),
            );
          }
          final user = userDetailController.userModel.value?.data;
          // final hasSuperLikePlan = subscriptionScreenController
          //         .subscriptionplan.value?.data
          //         ?.any((plan) =>
          //             plan.isActive == true && plan.superLike == true) ??
          //     false;
          if (user == null) {
            return const Center(
              child: Text('User not found'),
            );
          }
          return Stack(
            children: [
              SizedBox(
                width: width,
                height: height * 0.7,
                child: PageView.builder(
                  physics: const BouncingScrollPhysics(),
                  controller: controller.imageController,
                  itemCount: userDetailController
                          .userModel.value?.data?.images?.length ??
                      0,
                  onPageChanged: controller.updatePage,
                  itemBuilder: (_, index) {
                    return Image.network(
                      userDetailController
                              .userModel.value?.data?.images?[index] ??
                          '',
                      fit: BoxFit.cover,
                      width: width,
                      height: height * 0.7,
                      errorBuilder: (context, error, stackTrace) => Image.asset(
                        AppImages.dummyProfile,
                        fit: BoxFit.fitWidth,
                      ),
                    );
                  },
                ),
              ),

              /// Blur overlay
              Positioned.fill(
                child: AnimatedOpacity(
                  opacity: blurValue > 0 ? 1 : 0,
                  duration: const Duration(milliseconds: 200),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(
                      sigmaX: blurValue,
                      sigmaY: blurValue,
                    ),
                    child: Container(color: Colors.transparent),
                  ),
                ),
              ),
              SingleChildScrollView(
                controller: _scrollController,
                padding: EdgeInsets.only(top: height * 0.4),
                child: Column(
                  children: [
                    SizedBox(height: height * 0.18),
                    if (appStatus == true) ...[
                      if (widget.origin.trim() == 'home') ...[
                        CustomElevatedButton(
                            text: "Send Request",
                            buttonHeight: width * 0.12,
                            buttonWidth: width - 40,
                            buttonColor: AppColors.primary,
                            textColor: AppColors.white,
                            borderColor: AppColors.primary,
                            onPressed: () {
                              likedByController.likeUser(
                                  context, widget.userId);
                            })
                      ] else ...[
                        CustomElevatedButton(
                            text: "Accepted",
                            buttonHeight: width * 0.12,
                            buttonWidth: width - 40,
                            buttonColor: AppColors.primary,
                            textColor: AppColors.white,
                            borderColor: AppColors.primary,
                            onPressed: () {
                              likedByController.likeUser(
                                  context, widget.userId);
                            })
                      ]
                    ] else ...[
                      if (widget.origin.trim() == 'likedBy') ...[
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SizedBox(width: width * 0.03),
                              MyIconButton(
                                color: AppColors.white,
                                width: width,
                                iconImg: AppImages.dislikeIcon,
                                onTap: () async {
                                  await likedByController.dislikeApi(
                                      context, widget.userId);
                                },
                              ),
                              SizedBox(width: width * 0.03),
                              MyIconButton(
                                color: AppColors.white,
                                width: width,
                                iconImg: AppImages.likeIcon,
                                onTap: () async {
                                  await likedByController.likeUser(
                                      context, widget.userId);
                                },
                              ),
                              SizedBox(width: width * 0.03),
                              // hasSuperLikePlan
                              //     ?
                              MyIconButton(
                                width: width,
                                iconImg: AppSvg.icSuperLike,
                                onTap: () async {
                                  controller.isSuperLike.value = true;
                                  await likedByController.likeUser(
                                      context, widget.userId);
                                },
                              )
                              // : SizedBox.shrink()
                            ],
                          ),
                        ),
                      ],
                    ],
                    Container(
                      width: width,
                      padding: EdgeInsets.symmetric(
                          horizontal: width * 0.05, vertical: height * 0.03),
                      decoration: BoxDecoration(
                          color: AppColors.background,
                          borderRadius: BorderRadius.circular(width * 0.06)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          MySFText(
                            text: userDetailController
                                    .userModel.value?.data?.name ??
                                '',
                            fontWeight: FontWeight.w600,
                            color: AppColors.white,
                            fontSize: width * 0.062,
                          ),
                          SizedBox(height: height * 0.01),
                          Wrap(
                            spacing: width * 0.03,
                            runSpacing: height * 0.01,
                            children: [
                              appStatus == true
                                  ? SizedBox.shrink()
                                  : TileWidget(
                                      isZodiac: true,
                                      iconImg: userDetailController
                                          .userModel.value?.data?.zodiacSign,
                                      text: userDetailController.userModel.value
                                              ?.data?.zodiacSign ??
                                          ''),
                              TileWidget(
                                  iconImg: AppImages.balloonIcon,
                                  text: userDetailController
                                          .userModel.value?.data?.age
                                          .toString() ??
                                      ''),
                              TileWidget(
                                  iconImg: userDetailController
                                              .userModel.value?.data?.gender
                                              ?.contains('Male') ??
                                          false
                                      ? AppImages.maleIcon
                                      : AppImages.femaleIcon,
                                  text: userDetailController
                                          .userModel.value?.data?.gender
                                          .toString() ??
                                      ''),
                              appStatus == true
                                  ? SizedBox.shrink()
                                  : TileWidget(
                                      iconImg: AppImages.zodiacLogo,
                                      text:
                                          "${userDetailController.userModel.value?.data?.matchPercentage.toString()} %"),
                              TileWidget(
                                  iconImg: AppSvg.flagIcon,
                                  text: userDetailController
                                          .userModel.value?.data?.location ??
                                      ''),
                            ],
                          ),
                          SizedBox(height: height * 0.02),
                          MySFText(
                            text: 'Bio',
                            fontSize: width * 0.04,
                            fontWeight: FontWeight.w500,
                            color: AppColors.pink,
                          ),
                          // SizedBox(height: height * 0.01),
                          MySFText(
                            text: userDetailController
                                    .userModel.value?.data?.bio ??
                                '',
                            color: AppColors.white,
                          ),

                          SizedBox(height: height * 0.01),
                          if (appStatus == false) ...[
                            MySFText(
                              text: 'Preferences',
                              fontSize: width * 0.04,
                              fontWeight: FontWeight.w500,
                              color: AppColors.pink,
                            ),
                            // SizedBox(height: height * 0.01),

                            MySFText(
                              text:
                                  "${(userDetailController.userModel.value?.data?.partnerPreferences?.gender ?? []).join(', ')} , ${userDetailController.userModel.value?.data?.partnerPreferences?.ageRange?.min}",
                              // -${userDetailController.userModel.value?.data?.partnerPreferences?.ageRange?.max}",
                              fontSize: width * 0.04,
                              fontWeight: FontWeight.w500,
                              color: AppColors.white,
                            ),
                          ],
                          // Interests

                          SizedBox(height: height * 0.01),

                          MySFText(
                            text: 'Job',
                            color: AppColors.pink,
                            fontSize: width * 0.04,
                            fontWeight: FontWeight.w500,
                          ),
                          // SizedBox(height: height * 0.01),

                          MySFText(
                            text: userDetailController
                                    .userModel.value?.data?.job ??
                                '',
                            color: AppColors.white,
                          ),

                          SizedBox(height: height * 0.01),

                          MySFText(
                            text: 'Common Hobbies',
                            color: AppColors.pink,
                            fontSize: width * 0.04,
                            fontWeight: FontWeight.w500,
                          ),
                          SizedBox(height: height * 0.01),
                          Wrap(
                            spacing: width * 0.025,
                            runSpacing: height * 0.01,
                            children: (userDetailController
                                        .userModel.value?.data?.commonHobbies ??
                                    [])
                                .map((hobby) => CommonSelectWidget(text: hobby))
                                .toList(),
                          ),

                          SizedBox(height: height * 0.01),
                          MySFText(
                            text: 'Hobbies',
                            color: AppColors.pink,
                            fontSize: width * 0.04,
                            fontWeight: FontWeight.w500,
                          ),
                          SizedBox(height: height * 0.01),
                          Wrap(
                            spacing: width * 0.025,
                            runSpacing: height * 0.01,
                            children: (userDetailController
                                        .userModel.value?.data?.hobbies ??
                                    [])
                                .map((hobby) => CommonSelectWidget(text: hobby))
                                .toList(),
                          ),

                          SizedBox(
                            height: height * 0.1,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SafeArea(
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Back button
                      InkWell(
                        onTap: () => context.pop(),
                        child: Container(
                          padding: EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: AppColors.black.withOpacity(0.4),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.arrow_back_ios_new,
                            color: Colors.white,
                          ),
                        ),
                      ),

                      appStatus == true
                          ? SizedBox.shrink()
                          : userDetailController
                                      .userModel.value?.data?.images?.length ==
                                  1
                              ? SizedBox(
                                  height: 0,
                                  width: 0,
                                )
                              : Obx(
                                  () => AnimatedOpacity(
                                    opacity: showMenu ? 1.0 : 0.0,
                                    duration: const Duration(milliseconds: 300),
                                    child: Row(
                                      children: List.generate(
                                        3,
                                        // userDetailController.userModel.value
                                        //         ?.data?.images?.length ??
                                        //     0,
                                        (index) => AnimatedContainer(
                                          duration:
                                              const Duration(milliseconds: 300),
                                          margin: const EdgeInsets.symmetric(
                                              horizontal: 4),
                                          height: 6,
                                          width:
                                              controller.currentIndex.value ==
                                                      index
                                                  ? 40
                                                  : 20,
                                          decoration: BoxDecoration(
                                            color:
                                                controller.currentIndex.value ==
                                                        index
                                                    ? Colors.white
                                                    : Colors.white24,
                                            borderRadius:
                                                BorderRadius.circular(12),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),

                      widget.origin == "chat"
                          ? SizedBox.shrink()
                          : appStatus == true ? PopupMenuButton<String>(
                              key: _moreMenuKey,
                              icon: Container(
                                padding: EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: AppColors.black.withOpacity(0.4),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.more_vert,
                                  color: Colors.white,
                                ),
                              ),
                              color: AppColors.background,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                                side: BorderSide(
                                    color: AppColors.pink.withOpacity(0.3)),
                              ),
                              offset: Offset(0, 50),
                              itemBuilder: (BuildContext context) {
                                return [
                                  // block
                              PopupMenuItem<String>(
                                    value: 'block',
                                    child: Row(
                                      children: [
                                        Icon(
                                          Icons.block,
                                          color: AppColors.white,
                                          size: 20,
                                        ),
                                        SizedBox(width: 12),
                                        MySFText(
                                          text: 'Block',
                                          color: AppColors.white,
                                          fontSize: width * 0.04,
                                        ),
                                      ],
                                    ),
                                  ),

                                  // report
                                  PopupMenuItem<String>(
                                    value: 'report',
                                    child: Row(
                                      children: [
                                        Icon(
                                          Icons.report_outlined,
                                          color: AppColors.white,
                                          size: 20,
                                        ),
                                        SizedBox(width: 12),
                                        MySFText(
                                          text: 'Report User',
                                          color: AppColors.white,
                                          fontSize: width * 0.04,
                                        ),
                                      ],
                                    ),
                                  ),

                                  
                                ];
                              },
                              onSelected: (String value) {
                                if (value == 'report') {
                                  _showReportConfirmation(
                                      context, widget.userId);
                                } else {
                                  chatController.reportUser(context, widget.userId);
                                }
                              },
                            ): PopupMenuButton<String>(
                              key: _moreMenuKey,
                              icon: Container(
                                padding: EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: AppColors.black.withOpacity(0.4),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.more_vert,
                                  color: Colors.white,
                                ),
                              ),
                              color: AppColors.background,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                                side: BorderSide(
                                    color: AppColors.pink.withOpacity(0.3)),
                              ),
                              offset: Offset(0, 50),
                              itemBuilder: (BuildContext context) {
                                return [                          
                                  // report
                                  PopupMenuItem<String>(
                                    value: 'report',
                                    child: Row(
                                      children: [
                                        Icon(
                                          Icons.report_outlined,
                                          color: AppColors.white,
                                          size: 20,
                                        ),
                                        SizedBox(width: 12),
                                        MySFText(
                                          text: 'Report User',
                                          color: AppColors.white,
                                          fontSize: width * 0.04,
                                        ),
                                      ],
                                    ),
                                  ),
                                ];
                              },
                              onSelected: (String value) {
                                if (value == 'report') {
                                  _showReportConfirmation(
                                      context, widget.userId);
                                }
                              },
                            )
                    ],
                  ),
                ),
              ),
            ],
          );
        }),
      ),
    );
  }

  void _showReportConfirmation(BuildContext context, String userId) {
    Bottomsheet.showReportUser(context,
        controller: chatController.reportController, proceedTap: () {
      if (chatController.reportController.text.isNotEmpty) {
        chatController.reportUser(context, userId);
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

class TileWidget extends StatelessWidget {
  final String? iconImg;
  final String? text;
  final bool isZodiac;

  const TileWidget({
    super.key,
    this.iconImg,
    this.text,
    this.isZodiac = false,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.03,
        vertical: height * 0.0045,
      ),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white),
        borderRadius: BorderRadius.circular(50),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          isZodiac
              ? Utils.getZodiacIcon(iconImg ?? '')
              : SvgPicture.asset(
                  iconImg ?? '',
                  height: width * 0.045,
                ),
          SizedBox(width: width * 0.02),
          MySFText(
            text: text ?? '',
            color: Colors.white,
            fontWeight: FontWeight.w500,
            fontSize: width * 0.035,
          ),
        ],
      ),
    );
  }
}

class CommonSelectWidget extends StatelessWidget {
  final String text;
  final bool isStatic;
  // final String? iconImg;

  const CommonSelectWidget({
    super.key,
    required this.text,
    // this.iconImg,
    this.isStatic = false,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.035,
        vertical: width * 0.018,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFF2C2442),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: Colors.white24),
      ),
      child: MySFText(
        text: text,
        fontSize: width * 0.033,
        fontWeight: FontWeight.w400,
        color: Colors.white,
      ),

      // child: Row(
      //   mainAxisSize: MainAxisSize.min,
      //   children: [
      //     SvgPicture.asset(AppImages.ic_social_culture,
      //         height: width * 0.045), // optional per type
      //     SizedBox(width: width * 0.02),
      //     MySFText(
      //       text: text,
      //       fontSize: width * 0.033,
      //       fontWeight: FontWeight.w400,
      //       color: Colors.white,
      //     ),
      //   ],
      // ),
    );
  }
}
