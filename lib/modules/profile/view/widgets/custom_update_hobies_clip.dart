import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hooha/modules/profile/controller/update_profile_controller.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_sizer.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';

Widget customWrapClipHobbies({
  required List<String> items,
  required UpdateProfileController controller,
}) {
  return Obx(() {
    return Wrap(
      spacing: AppSizer.horizontal10, // Horizontal space between items
      runSpacing: AppSizer.vertical10, // Vertical space between items
      children: items.map((item) {
        bool isSelected = controller.selectedHobbies.contains(item);
        return GestureDetector(
          onTap: () => controller.toggleHobby(item), // Toggle selection
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: AppSizer.width * 0.04,
              vertical: AppSizer.height * 0.01,
            ),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.white : Colors.transparent,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(
                color: isSelected ? AppColors.white : Colors.white,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                MySFText(
                  text: item,
                  color: isSelected ? AppColors.black : AppColors.white,
                  fontSize: AppSizer.fontSize14,
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  });
}

// import 'package:flutter/material.dart';
// import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
// import 'package:hooha/modules/profile/controller/update_profile_controller.dart';

// import '../../../../utils/constants/app_colors.dart';
// import '../../../../utils/constants/app_sizer.dart';
// import '../../../../utils/customTexts/my_sf_text.dart';

// Widget customUpdateHobiesClip({
//   required Map<String, List<String>> items,
//   required UpdateProfileController controller,
// }) {
//   return Wrap(
//     spacing: 0, // Horizontal space between items
//     runSpacing: AppSizer.vertical5, // Vertical space between items
//     children: items['title']!.map((item) {
//       int index = items['title']!.indexOf(item);
//       return Obx(() {
//         bool isSelected = controller.selectedHobbies
//             .contains(item); // Check if the hobby is selected
//         return GestureDetector(
//           onTap: () => controller.toggleHobby(item), // Toggle the selection
//           child: Padding(
//             padding: EdgeInsets.symmetric(
//                 horizontal: AppSizer.width * 0.021,
//                 vertical: AppSizer.height * 0.0091),
//             child: CustomPaint(
//               painter: BorderPainter(isSelected: isSelected),
//               child: Container(
//                 padding: EdgeInsets.symmetric(
//                     horizontal: AppSizer.width * 0.04,
//                     vertical: AppSizer.height * 0.01),
//                 decoration: BoxDecoration(
//                     color: isSelected ? Color(0xff231B41) : Colors.transparent,
//                     borderRadius: BorderRadius.circular(15),
//                     border: Border.all(width: 1)),
//                 child: Row(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     Row(
//                       children: [
//                         Image.asset(
//                           items['icon']![index], // Use the corresponding icon
//                           width: 18,
//                         ),
//                         SizedBox(width: AppSizer.width * 0.02),
//                         MySFText(
//                           text: item,
//                           color: AppColors.white,
//                           fontSize: AppSizer
//                               .fontSize14, // Dynamically adjusting font size
//                         ),
//                         SizedBox(width: AppSizer.width * 0.02),
//                         Icon(
//                           isSelected
//                               ? Icons.dangerous_outlined
//                               : Icons.add, // The plus icon
//                           color: AppColors.white,
//                           size: 18, // Adjusting icon size based on font size
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         );
//       });
//     }).toList(),
//   );
// }

// // CustomPainter to draw the gradient border
// class BorderPainter extends CustomPainter {
//   final bool isSelected;

//   BorderPainter({required this.isSelected});

//   @override
//   void paint(Canvas canvas, Size size) {
//     final Paint paint = Paint()
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = 2.0;

//     if (isSelected) {
//       // Create gradient effect for selected state
//       final Rect rect = Rect.fromLTWH(0, 0, size.width, size.height);
//       final Gradient gradient = LinearGradient(
//         colors: [Colors.pink, Colors.blue],
//         begin: Alignment.topLeft,
//         end: Alignment.bottomRight,
//       );
//       paint.shader = gradient.createShader(rect);
//     } else {
//       // Default white border
//       paint.color = Colors.white;
//     }

//     // Draw the border
//     canvas.drawRRect(
//       RRect.fromRectAndRadius(
//           Rect.fromLTWH(0, 0, size.width, size.height), Radius.circular(15)),
//       paint,
//     );
//   }

//   @override
//   bool shouldRepaint(covariant CustomPainter oldDelegate) {
//     return false; // No need to repaint unless selected state changes
//   }
// }
