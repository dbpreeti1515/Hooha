// ignore_for_file: must_be_immutable

import 'dart:ui';

import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../customTexts/my_sf_text.dart';

class CustomDropdownModel {
  final IconData? icon;
  final String text;

  CustomDropdownModel({
    this.icon,
    required this.text,
  });
}

class CustomeDropDownWidget extends StatefulWidget {
  final List<CustomDropdownModel> list;
  final Function(String, IconData?) onSelected;
  final String hint;
  final IconData? downIcon;
  bool isGrey;

  CustomeDropDownWidget(
      {super.key,
      this.downIcon,
      required this.list,
      required this.onSelected,
      this.isGrey = false,
      required this.hint});

  @override
  State<CustomeDropDownWidget> createState() => _CustomeDropDownWidgetState();
}

class _CustomeDropDownWidgetState extends State<CustomeDropDownWidget> {
  String selectedOption = 'Select';
  IconData? selectedIcon;
  bool isDropDownOpen = false;
  bool isGrey = false;

  @override
  void initState() {
    super.initState();
    initData();
  }

  void initData() {
    selectedOption = widget.hint;
    isGrey = widget.isGrey;
    if (selectedOption == 'Gender' ||
        selectedOption == 'Pronouns' ||
        selectedOption == 'Religion' ||
        selectedOption == 'Smoking...' ||
        selectedOption == 'Alcohol...' ||
        selectedOption == 'Exercise...' ||
        selectedOption == 'Select your disability type' ||
        selectedOption == 'Connect with...' ||
        selectedOption == 'Disability...') {
      isGrey = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    print('))))))');
    print(widget.hint);
// initData();

    var width = MediaQuery.sizeOf(context).width;
    var height = MediaQuery.sizeOf(context).height;
    return Column(
      children: [
        InkWell(
          focusColor: Colors.transparent,
          highlightColor: Colors.transparent,
          splashColor: Colors.transparent,
          hoverColor: Colors.transparent,
          onTap: () {
            print('+++');
            setState(() {
              isDropDownOpen = !isDropDownOpen;
            });
          },
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: width * 0.02),
            width: width,
            height: 50,
            decoration: BoxDecoration(
                color: widget.hint == selectedOption
                    ? AppColors.background
                    : Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.5),
                    spreadRadius: 0,
                    blurRadius: 1,
                    offset: const Offset(0, 3), // changes position of shadow
                  ),
                ],
                borderRadius: BorderRadius.circular(width * 0.03),
                border: Border.all(
                  width: 1,
                  color: widget.hint == selectedOption
                      ? Colors.white
                      : Colors.transparent,
                )),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    if (selectedIcon != null)
                      Padding(
                        padding: EdgeInsets.only(right: width * 0.025),
                        child: Icon(
                          selectedIcon,
                          size: width * 0.055,
                        ),
                      ),
                    MySFText(
                      text: selectedOption,
                      color: widget.hint == selectedOption
                          ? Colors.white
                          : Colors.black,
                      fontSize: width * 0.035,
                    ),
                  ],
                ),
                Icon(
                  widget.downIcon == null
                      ? Icons.keyboard_arrow_down_outlined
                      : widget.downIcon!,
                  color: widget.hint == selectedOption
                      ? Colors.white
                      : Colors.black,
                  size: width * 0.06,
                ),
              ],
            ),
          ),
        ),
        // SizedBox(height: height * 0.005),
        if (isDropDownOpen)
          ClipRRect(
            borderRadius: BorderRadius.circular(width * 0.032),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: width * 0.02),
                height: widget.list.length > 4 ? height * 0.4 : null,
                decoration: BoxDecoration(
                  color: Colors.white
                      .withOpacity(0.1), // semi-transparent background
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListView.separated(
                  padding: EdgeInsets.only(top: 6),
                  itemCount: widget.list.length,
                  separatorBuilder: (context, index) => Divider(
                    color: Colors.white,
                    height: 0.5,
                  ),
                  shrinkWrap: true,
                  physics: ClampingScrollPhysics(),
                  itemBuilder: (context, index) {
                    final e = widget.list[index];
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedOption = e.text;
                          selectedIcon = e.icon;
                          isDropDownOpen = false;
                          isGrey = true;
                        });
                        widget.onSelected(e.text, e.icon);
                      },
                      child: Container(
                        color: Colors.transparent,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 6.0),
                          child: Row(
                            children: [
                              if (e.icon != null)
                                Padding(
                                  padding:
                                      EdgeInsets.only(right: width * 0.025),
                                  child: Icon(
                                    e.icon!,
                                    size: width * 0.055,
                                    color: Colors.white,
                                  ),
                                ),
                              MySFText(
                                text: e.text,
                                color: Colors.white,
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          )
      ],
    );
  }
}

//
//
// class CustomeDropDownForMatchPrefWidget extends StatefulWidget {
//   final List<CustomDropdownModel> list;
//   final Function(String, IconData?) onSelected;
//   final String hint;
//   final IconData? downIcon;
//   bool isGrey;
//
//   CustomeDropDownForMatchPrefWidget(
//       {super.key,
//         this.downIcon,
//         required this.list,
//         required this.onSelected,
//         this.isGrey = false,
//         required this.hint});
//
//   @override
//   State<CustomeDropDownForMatchPrefWidget> createState() => _CustomeDropDownForMatchPrefWidgetState();
// }
//
// class _CustomeDropDownForMatchPrefWidgetState extends State<CustomeDropDownForMatchPrefWidget> {
//   String selectedOption = 'Select';
//   IconData? selectedIcon;
//   bool isDropDownOpen = false;
//   bool isGrey = false;
//
//   @override
//   void initState() {
//     super.initState();
//     initData();
//   }
//
//   void initData(){
//     selectedOption = widget.hint;
//     isGrey = widget.isGrey;
//     if (selectedOption == 'Gender' ||
//         selectedOption == 'Pronouns' ||
//         selectedOption == 'Religion' ||
//         selectedOption == 'Smoking...' ||
//         selectedOption == 'Alcohol...' ||
//         selectedOption == 'Exercise...' ||
//         selectedOption == 'Select your disability type' ||
//         selectedOption == 'Connect with...' || selectedOption == 'Disability...') {
//       isGrey = false;
//     }
//   }
//
//
//   @override
//   Widget build(BuildContext context) {
//     print('))))))');
//     print(widget.hint);
//     initData();
//
//     var width = MediaQuery.sizeOf(context).width;
//     var height = MediaQuery.sizeOf(context).height;
//     return Column(
//       children: [
//         InkWell(
//           onTap: () {
//             print('+++');
//             setState(() {
//               isDropDownOpen = !isDropDownOpen;
//             });
//           },
//           child: Container(
//             padding: EdgeInsets.symmetric(horizontal: width * 0.02),
//             width: width,
//             height: 50,
//             decoration: BoxDecoration(
//               color: Colors.white,
//               border: const Border(
//                 bottom: BorderSide(
//                   color: AppColors.primary,
//                   width: 1.1,
//                 ),
//               ),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.grey.withOpacity(0.2),
//                   spreadRadius: 0,
//                   blurRadius: 1,
//                   offset: const Offset(0, 3), // changes position of shadow
//                 ),
//               ],
//             ),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Row(
//                   children: [
//                     if (selectedIcon != null)
//                       Padding(
//                         padding: EdgeInsets.only(right: width * 0.025),
//                         child: Icon(
//                           selectedIcon,
//                           size: width * 0.055,
//                         ),
//                       ),
//                     MySFText(
//                       text: selectedOption,
//                       color: isGrey ? Colors.black : Colors.grey,
//                       fontSize: width * 0.035,
//                     ),
//                   ],
//                 ),
//                 Icon(
//                   widget.downIcon == null
//                       ? Icons.keyboard_arrow_down_outlined
//                       : widget.downIcon!,
//                   color: Colors.black,
//                   size: width * 0.06,
//                 ),
//               ],
//             ),
//           ),
//         ),
//         SizedBox(height: height * 0.005),
//         if (isDropDownOpen)
//           Container(
//             padding: EdgeInsets.symmetric(horizontal: width * 0.02),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.grey.withOpacity(0.2),
//                   spreadRadius: 1,
//                   blurRadius: 1,
//                   offset: const Offset(0, 6), // changes position of shadow
//                 ),
//               ],
//             ),
//             child: ListView(
//                 primary: true,
//                 shrinkWrap: true,
//                 children: widget.list
//                     .map((e) => InkWell(
//                   onTap: () {
//                     setState(() {
//                       selectedOption = e.text;
//                       selectedIcon = e.icon;
//                       isDropDownOpen = false;
//                       isGrey = true;
//                     });
//                     widget.onSelected(e.text, e.icon);
//                   },
//                   child: Align(
//                       alignment: Alignment.centerLeft,
//                       child: Padding(
//                         padding: EdgeInsets.symmetric(
//                             vertical: width * 0.03),
//                         child: Row(
//                           children: [
//                             e.icon != null
//                                 ? Padding(
//                               padding: EdgeInsets.only(
//                                   right: width * 0.025),
//                               child: Icon(
//                                 e.icon!,
//                                 size: width * 0.055,
//                               ),
//                             )
//                                 : Container(),
//                             MySFText(
//                               text: e.text,
//                               color: Colors.black,
//                             ),
//                           ],
//                         ),
//                       )),
//                 ))
//                     .toList()),
//           )
//       ],
//     );
//   }
// }
//
//
// class CustomeDropDownForHeightWidget extends StatefulWidget {
//   final List<CustomDropdownModel> list;
//   final Function(String, IconData?) onSelected;
//   final String hint;
//   final IconData? downIcon;
//
//   const CustomeDropDownForHeightWidget(
//       {super.key,
//         this.downIcon,
//         required this.list,
//         required this.onSelected,
//         required this.hint});
//
//   @override
//   State<CustomeDropDownForHeightWidget> createState() =>
//       _CustomeDropDownForHeightWidgetState();
// }
//
// class _CustomeDropDownForHeightWidgetState
//     extends State<CustomeDropDownForHeightWidget> {
//   String selectedOption = 'Select';
//   IconData? selectedIcon;
//   bool isGrey = false;
//
//   @override
//   void initState() {
//     super.initState();
//     selectedOption = widget.hint;
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     var width = MediaQuery.sizeOf(context).width;
//
//     return PopupMenuButton<CustomDropdownModel>(
//       onSelected: (CustomDropdownModel selectedItem) {
//         setState(() {
//           selectedOption = selectedItem.text;
//           selectedIcon = selectedItem.icon;
//           isGrey = true;
//         });
//         widget.onSelected(
//             selectedItem.text, selectedItem.icon); // Pass the selection back
//       },
//       itemBuilder: (BuildContext context) {
//         return widget.list
//             .map((CustomDropdownModel e) => PopupMenuItem<CustomDropdownModel>(
//           value: e,
//           child: Row(
//             children: [
//               if (e.icon != null)
//                 Padding(
//                   padding: EdgeInsets.only(right: width * 0.025),
//                   child: Icon(
//                     e.icon!,
//                     size: width * 0.055,
//                   ),
//                 ),
//               MySFText(
//                 text: e.text,
//                 color: Colors.black,
//               ),
//               // Text(e.text),
//             ],
//           ),
//         ))
//             .toList();
//       },
//       child: Container(
//         padding: EdgeInsets.symmetric(horizontal: width * 0.03),
//         width: width,
//         decoration: BoxDecoration(
//           // Add additional decoration or styling as needed
//         ),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.end,
//           children: [
//             Row(
//               children: [
//                 if (selectedIcon != null)
//                   Padding(
//                     padding: EdgeInsets.only(right: width * 0.025),
//                     child: Icon(
//                       selectedIcon,
//                       size: width * 0.055,
//                     ),
//                   ),
//                 Padding(
//                   padding: EdgeInsets.only(bottom: AppRes.height * 0.005),
//                   child: MySFText(
//                     text: selectedOption,
//                     color: isGrey ? Colors.black : Colors.black,
//                     fontSize: width * 0.038,
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//               ],
//             ),
//             SizedBox(
//               width: width * 0.01,
//             ),
//
//             Icon(
//               widget.downIcon == null
//                   ? Icons.keyboard_arrow_down_outlined
//                   : widget.downIcon!,
//               color: Colors.black,
//               size: width * 0.06,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
