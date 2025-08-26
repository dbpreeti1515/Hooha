import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hooha/modules/chat/controller/chat_detail_controller.dart';
import 'package:hooha/modules/chat/widgets/gift_card.dart';
import 'package:hooha/utils/common/custom_elevated_button.dart';
import 'package:hooha/utils/components/tab_bar/custom_tab_bar.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';

void showGiftBottomSheet(BuildContext context) {
  final ChatDetailController controller = Get.put(ChatDetailController());
  final TabBarController tabBarController = Get.put(TabBarController());

  var normalGifts = controller.normalGifts;
  final gradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    stops: const [0.0, 0.29, 0.63, 1.0],
    colors: const [
      Color(0xFF5F3AFF),
      Color(0xFFFC5E9B),
      Color(0xFF5F3AFF),
      Color(0xFFFC5E9B),
    ],
  );

  final mq = MediaQuery.of(context).size;
  List<String> tabs = ['Gifts', 'Surprise Gift'];

  List<Widget> tabViews = [
    GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        childAspectRatio: 0.75,
        crossAxisSpacing: mq.width * 0.02,
        mainAxisSpacing: mq.width * 0.02,
        crossAxisCount: 3,
      ),
      itemCount: normalGifts.length,
      itemBuilder: (context, index) {
        var normalGift = normalGifts[index];
        return Obx(() {
          bool isSelected = controller.selectedGifts.contains(normalGift.id);
          return Column(
            children: [
              GestureDetector(
                onTap: () {
                  controller.togglePreference(normalGift.id.toString());
                },
                child: Container(
                  decoration: BoxDecoration(
                    gradient: isSelected ? gradient : null,
                    borderRadius: BorderRadius.circular(mq.width * .035),
                  ),
                  padding: EdgeInsets.all(mq.width * .005),
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.chatBlueGrey,
                      borderRadius: BorderRadius.circular(mq.width * .03),
                    ),
                    child: GiftCard(
                      imageUrl: normalGift.giftImage,
                      giftName: normalGift.giftTitle,
                      giftPrice: normalGift.price.toString(),
                      width: mq.width * 0.25,
                      height: mq.width * 0.30,
                    ),
                  ),
                ),
              ),
            ],
          );
        });
      },
    ),

    // Surprise Gift Ui
    Column(crossAxisAlignment: CrossAxisAlignment.center, children: [
      Align(
        alignment: Alignment.topRight,
        child: Container(
          width: mq.width * .35,
          padding: EdgeInsets.all(mq.width * .01),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.chatBlueGrey,
            borderRadius: BorderRadius.circular(mq.width * .015),
          ),
          child: MySFText(
            text: "Boxes Left : 00",
            color: AppColors.white,
          ),
        ),
      ),
      SizedBox(height: mq.height * .04),
      Obx(() {
        final isGiftBuy = controller.isBuyGift.value;
        return isGiftBuy
            ? MySFText(
                text: 'Buy a gift',
                color: AppColors.offWhite,
              )
            : Column(
                children: [
                  Container(
                    width: mq.width * .27,
                    height: mq.width * .28,
                    padding: EdgeInsets.all(mq.width * .025),
                    decoration: BoxDecoration(
                      color: AppColors.chatBlueGrey,
                      borderRadius: BorderRadius.circular(mq.width * .035),
                    ),
                    child: Image.network(
                      'https://hooha-dating-app-x93ea.ondigitalocean.app/uploads/gift/gifticon.png',
                      width: (mq.width * .3) * 0.5,
                      fit: BoxFit.contain,
                    ),
                  ),
                  SizedBox(height: mq.height * .03),
                  CustomElevatedButton(
                    text: 'Buy Gift',
                    onPressed: () {
                      controller.isBuyGift.value = true;
                    },
                    buttonColor: AppColors.primary,
                    borderRadius: mq.width * .04,
                    textColor: AppColors.white,
                    buttonWidth: mq.width * .8,
                  )
                ],
              );
      })
    ])
  ];

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.background,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(mq.width * .075),
      ),
    ),
    builder: (context) {
      return Container(
        height: mq.height * .45,
        padding: EdgeInsets.all(mq.width * .04),
        child: Column(
          children: [
            Container(
              width: mq.width * .15,
              height: mq.height * .005,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(mq.width * .04),
                color: AppColors.lightgrey,
              ),
            ),
            SizedBox(height: mq.height * .02),

            // Tab bar
            Expanded(
              child: CustomTabBar(
                tabs: tabs,
                tabViews: tabViews,
              ),
            ),

            Obx(() {
              bool isSelected = controller.selectedGifts.isNotEmpty;
              return isSelected && tabBarController.selectedIndex.value == 0
                  ? CustomElevatedButton(
                      onPressed: () {
                        // print(
                        //     '88888888888888888888888888 ${controller.selectedGifts}');
                      },
                      text: 'Select Gift',
                      buttonColor: AppColors.primary,
                      textColor: AppColors.white,
                      buttonWidth: mq.width * .9,
                    )
                  : SizedBox.shrink();
            })
          ],
        ),
      );
    },
  );
}
