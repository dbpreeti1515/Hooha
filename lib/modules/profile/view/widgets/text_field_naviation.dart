
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hooha/utils/constants/app_sizer.dart';

Widget CustomTextFieldWithNavigation({
  required String title,
  required String subtitle,
  required BuildContext context,
  required String navigateToScreen,
}) {
  return InkWell(
    onTap: () {
      // Navigate to the desired screen when tapped
      Navigator.pushNamed(context, navigateToScreen);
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
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: AppSizer.fontSize14,
                  color: Colors.grey.shade500,
                ),
              ),
              Icon(
                Icons.arrow_forward_ios,
                color: Colors.grey,
                size: AppSizer.width*0.04,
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
