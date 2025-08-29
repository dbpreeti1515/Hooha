// import 'package:flutter/material.dart';
// import 'package:hooha/utils/constants/app_colors.dart';
// import 'package:hooha/utils/customTexts/my_sf_text.dart';
// import 'package:hooha/utils/common/custom_dropdown.dart'; // Custom dropdown widget
// import 'package:hooha/utils/constants/app_sizer.dart';
// import '../../../../utils/common/custom_elevated_button.dart'; // Import AppSizer

// class UpdateDobScreen extends StatefulWidget {
//   const UpdateDobScreen({super.key});

//   @override
//   _UpdateDobScreenState createState() => _UpdateDobScreenState();
// }

// class _UpdateDobScreenState extends State<UpdateDobScreen> {
//   String selectedMonth = "Jan";
//   String selectedDate = "01";
//   String selectedYear = "1990";

//   // Data for months, dates, and years
//   List<String> months = [
//     "Jan",
//     "Feb",
//     "Mar",
//     "Apr",
//     "May",
//     "Jun",
//     "Jul",
//     "Aug",
//     "Sep",
//     "Oct",
//     "Nov",
//     "Dec"
//   ];
//   List<String> dates = [
//     "01",
//     "02",
//     "03",
//     "04",
//     "05",
//     "06",
//     "07",
//     "08",
//     "09",
//     "10",
//     "11",
//     "12"
//   ];
//   List<String> years = List.generate(
//       30, (index) => (1990 + index).toString()); // Years from 1990 to 2020

//   @override
//   Widget build(BuildContext context) {
//     var height = AppSizer.height;
//     var width = AppSizer.width;

//     return Scaffold(
//       backgroundColor: Color(0xFF0B022C), // Set background color
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: EdgeInsets.only(
//               left: width * 0.05, right: width * 0.05, top: height * 0.06),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             mainAxisAlignment: MainAxisAlignment.start,
//             children: [
//               SizedBox(height: AppSizer.vertical20),

//               MySFText(
//                 text: "Date of Birth",
//                 fontSize: AppSizer.fontSize22,
//                 color: AppColors.white,
//                 fontWeight: FontWeight.bold,
//               ),
//               SizedBox(height: AppSizer.vertical5),
//               MySFText(
//                 text: "Enter your Date of Birth",
//                 fontSize: AppSizer.fontSize14,
//                 color: AppColors.white,
//               ),
//               SizedBox(height: AppSizer.vertical10),

//               SizedBox(height: AppSizer.vertical10),
//               MySFText(
//                 text: "Date of Birth",
//                 fontSize: AppSizer.fontSize14,
//                 color: AppColors.white,
//               ),
//               SizedBox(height: AppSizer.vertical5),
//               // Date of Birth Dropdowns inside a horizontally scrollable Row
//               SingleChildScrollView(
//                 scrollDirection: Axis.horizontal, // Allow horizontal scrolling
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.start,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     // Month Dropdown
//                     Container(
//                       width: width *
//                           0.25, // Ensure the dropdown has a finite width
//                       child: CustomeDropDownWidget(
//                         list: months
//                             .map((month) => CustomDropdownModel(text: month))
//                             .toList(),
//                         hint: "Month",
//                         onSelected: (value, icon) {
//                           setState(() {
//                             selectedMonth = value;
//                           });
//                         },
//                       ),
//                     ),
//                     SizedBox(width: width * 0.03), // Spacing between dropdowns

//                     // Date Dropdown
//                     Container(
//                       width: width *
//                           0.25, // Ensure the dropdown has a finite width
//                       child: CustomeDropDownWidget(
//                         list: dates
//                             .map((date) => CustomDropdownModel(text: date))
//                             .toList(),
//                         hint: "Date",
//                         onSelected: (value, icon) {
//                           setState(() {
//                             selectedDate = value;
//                           });
//                         },
//                       ),
//                     ),
//                     SizedBox(width: width * 0.03), // Spacing between dropdowns

//                     // Year Dropdown
//                     Container(
//                       width: width *
//                           0.25, // Ensure the dropdown has a finite width
//                       child: CustomeDropDownWidget(
//                         list: years
//                             .map((year) => CustomDropdownModel(text: year))
//                             .toList(),
//                         hint: "Year",
//                         onSelected: (value, icon) {
//                           setState(() {
//                             selectedYear = value;
//                           });
//                         },
//                       ),
//                     ),
//                   ],
//                 ),
//               ),

//               SizedBox(height: height * 0.5),
//               CustomElevatedButton(
//                   text: "Submit",
//                   onPressed: () {
//                     Navigator.pop(context);
//                   }),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
