import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';

class SimpleAppbar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final Widget? leadingIcon;
  final Widget? profileIcon;
  final Widget? actionWidget1;
  final Widget? actionWidget2;
  final double? leadingWidth;
  final bool? centerTitle;
  final bool? automaticallyImplyLeading;
  final Function()? videoTap;
  final Function()? callTap;
  // final List<Widget>? actions;

  const SimpleAppbar({
    super.key,
    required this.title,
    this.leadingIcon,
    this.leadingWidth,
    this.centerTitle,
    this.automaticallyImplyLeading,
    this.actionWidget1,
    this.videoTap,
    this.actionWidget2,
    this.callTap,
    this.profileIcon,
    // this.actions,
  });

  @override
  Widget build(BuildContext context) {
    var mq = MediaQuery.of(context).size;

    return AppBar(
      backgroundColor: AppColors.background,
      leadingWidth: leadingWidth ?? mq.width * .03,
      toolbarHeight: mq.height * .09,
      automaticallyImplyLeading: automaticallyImplyLeading ?? false,
      centerTitle: centerTitle ?? false,
      // actionsPadding: EdgeInsets.only(right: mq.width * .05),
      title: Row(
        children: [
          leadingIcon != null
              ? InkWell(
                  onTap: () {
                    context.pop();
                  },
                  child: leadingIcon,
                )
              : SizedBox.shrink(),
          SizedBox(width: mq.width * .02),
          profileIcon != null
              ? ClipRRect(
                  borderRadius: BorderRadius.circular(mq.width * .09),
                  child: Container(
                    width: mq.width * .09,
                    height: mq.width * .09,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Colors.white, // Change to your desired color
                        width: 1, // Change to your desired border width
                      ),
                      borderRadius: BorderRadius.circular(mq.width * 0.1),
                    ),
                    child: profileIcon,
                  ),
                )
              : SizedBox.shrink(),
          SizedBox(width: mq.width * .02),
          Expanded(
            child: MySFText(
              text: title.toString(),
              color: AppColors.white,
              fontSize: mq.width * .046,
              fontWeight: FontWeight.w600,
              maxLines: 1,
            ),
          ),
        ],
      ),
      elevation: 1,
      // actions: actions
      actions: [
        actionWidget1 != null
            ? InkWell(onTap: videoTap, child: actionWidget1)
            : SizedBox.shrink(),
        actionWidget2 != null
            ? Padding(
                padding: EdgeInsets.all(mq.width * .05),
                child: InkWell(onTap: callTap, child: actionWidget2),
              )
            : SizedBox.shrink(),
      ],
    );
  }

  @override
  Size get preferredSize {
    final screenHeight = WidgetsBinding.instance.window.physicalSize.height /
        WidgetsBinding.instance.window.devicePixelRatio;
    return Size.fromHeight(screenHeight * 0.08);
  }
}
