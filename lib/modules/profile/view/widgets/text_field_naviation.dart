import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/utils/constants/app_sizer.dart';

Widget customTextFieldWithNavigation(
    {required String title,
    required String subtitle,
    required BuildContext context,
    required String navigateToScreen,
    //ontap
    required VoidCallback onTap}) {
  return GestureDetector(
    onTap: () {
      context.push(navigateToScreen);
      // onTap;
      print("Print-------------------------");
      //
    },
    child: Container(
      padding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
      decoration: BoxDecoration(
        color: Colors.transparent,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: AppSizer.fontSize16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  subtitle,
                  maxLines: 1,
                  style: TextStyle(
                      fontSize: AppSizer.fontSize14,
                      color: Colors.grey.shade500,
                      overflow: TextOverflow.ellipsis),
                ),
              ),
              Icon(
                Icons.arrow_forward_ios,
                color: Colors.grey,
                size: AppSizer.width * 0.04,
              ),
            ],
          ),
          SizedBox(height: 4),
          Divider(
            color: Colors.grey,
          ),
          SizedBox(height: AppSizer.height * 0.01),
        ],
      ),
    ),
  );
}
