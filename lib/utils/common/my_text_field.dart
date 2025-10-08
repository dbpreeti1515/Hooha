import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import '../constants/app_colors.dart';
import '../constants/app_sizer.dart'; // Import AppSizer
import '../constants/app_svg.dart';
import '../customTexts/my_sf_text.dart'; // Import MySFText

class MyTextFiled extends StatefulWidget {
  final String? prefixIconImg;
  final IconData? suffixIconImg;
  final String? title; // Non-required parameter for title
  final String? hintText; // For the placeholder text
  final String? Function(String?)? validator;
  final bool isPassword;
  final void Function()? onTap;
  final TextEditingController? controller;
  final bool readOnly;
  final Function(String)? onChanged;
  // input formatters
  final List<TextInputFormatter>? inputFormatters;

  const MyTextFiled({
    super.key,
    this.prefixIconImg,
    this.title,
    this.hintText,
    this.validator,
    this.isPassword = false,
    this.onTap,
    this.controller,
    this.suffixIconImg,
    this.readOnly = false,
    this.onChanged,
    this.inputFormatters,
  });

  @override
  State<MyTextFiled> createState() => _MyTextFiledState();
}

class _MyTextFiledState extends State<MyTextFiled> {
  RxBool obscure = true.obs;

  @override
  Widget build(BuildContext context) {
    // Get height and width from AppSizer
    // var height = AppSizer.height;
    var width = AppSizer.width;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // If title is provided, display it above the text field
        if (widget.title != null)
          Padding(
            padding: EdgeInsets.only(
                left: AppSizer.horizontal10, bottom: AppSizer.vertical5),
            child: MySFText(
              text: widget.title!,
              fontSize: AppSizer.fontSize14, // Use AppSizer for font size
              color: AppColors.white,
            ),
          ),

        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(width * 0.04),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            children: [
              widget.prefixIconImg != null
                  ? Row(
                      children: [
                        Container(
                          padding: EdgeInsets.all(6),
                          child: SvgPicture.asset(widget.prefixIconImg ?? ''),
                        ),
                        Container(
                          width: 1, // Divider width
                          height: 40, // Divider height matches TextFormField
                          color: AppColors.border,
                        ),
                      ],
                    )
                  : SizedBox(),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6.0),
                  child: TextFormField(
                    readOnly: widget.readOnly,
                    onTap: widget.onTap,
                    keyboardType: TextInputType.text,
                    controller: widget.controller,
                    obscureText: widget.isPassword ? obscure.value : false,
                    onChanged: widget.onChanged,
                    inputFormatters: widget.inputFormatters,
                    decoration: InputDecoration(
                      isDense: true,
                      hintText: widget
                          .hintText, // Set the hint text instead of labelText
                      hintStyle: TextStyle(
                        color: AppColors.white,
                        fontSize:
                            AppSizer.fontSize14, // Use AppSizer for font size
                      ),
                      border: OutlineInputBorder(borderSide: BorderSide.none),

                      contentPadding: EdgeInsets.only(top: 14, left: 12),
                    ),
                    validator: widget.validator,
                    style: TextStyle(
                        fontSize: AppSizer.fontSize14,
                        color: Colors.white), // Use AppSizer for font size
                  ),
                ),
              ),
              widget.suffixIconImg != null
                  ? Row(
                      children: [
                        // Container(
                        //   width: 1, // Divider width
                        //   height: 40, // Divider height matches TextFormField
                        //   color: AppColors.border,
                        // ),
                        Container(
                          padding: EdgeInsets.all(6),
                          child: Icon(
                            widget.suffixIconImg,
                            color: AppColors.white,
                          ),
                        ),
                      ],
                    )
                  : SizedBox(),
              widget.isPassword
                  ? GestureDetector(
                      onTap: () {
                        setState(() {
                          obscure.value = !obscure.value;
                        });
                      },
                      child: Container(
                        padding: EdgeInsets.all(12),
                        child: SvgPicture.asset(
                          obscure.value
                              ? AppSvg.ic_eye_closed
                              : AppSvg.ic_eye_opened,
                        ),
                      ),
                    )
                  : SizedBox(),
            ],
          ),
        ),
      ],
    );
  }
}

/** WORKING BUT dont have mysftext */
// class MyTextFiled extends StatefulWidget {
//   final String? prefixIconImg;
//   final String? title; // Non-required parameter for title
//   final String? hintText; // For the placeholder text
//   final String? Function(String?)? validator;
//   final bool isPassword;
//   final void Function()? onTap;
//   final TextEditingController? controller;
//
//   MyTextFiled({
//     super.key,
//     this.prefixIconImg,
//     this.title,
//     this.hintText,
//     this.validator,
//     this.isPassword = false,
//     this.onTap,
//     this.controller,
//   });
//
//   @override
//   State<MyTextFiled> createState() => _MyTextFiledState();
// }
//
// class _MyTextFiledState extends State<MyTextFiled> {
//   bool obscure = true;
//
//   @override
//   Widget build(BuildContext context) {
//     var height = MediaQuery.sizeOf(context).height;
//     var width = MediaQuery.sizeOf(context).width;
//
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         // If title is provided, display it above the text field
//         if (widget.title != null)
//           Padding(
//             padding: EdgeInsets.only(left: width * 0.02, bottom: height * 0.01),
//             child: Text(
//               widget.title!,
//               style: TextStyle(
//                 color: AppColors.white,
//                 fontSize: 16,
//               ),
//             ),
//           ),
//
//         Container(
//           decoration: BoxDecoration(
//             borderRadius: BorderRadius.circular(width * 0.03),
//             border: Border.all(color: AppColors.border),
//           ),
//           child: Row(
//             children: [
//               widget.prefixIconImg != null
//                   ? Row(
//                 children: [
//                   Container(
//                     padding: EdgeInsets.all(12),
//                     child: SvgPicture.asset(widget.prefixIconImg ?? ''),
//                   ),
//                   Container(
//                     width: 1, // Divider width
//                     height: 40, // Divider height matches TextFormField
//                     color: AppColors.border,
//                   ),
//                 ],
//               )
//                   : SizedBox(),
//               Expanded(
//                 child: Padding(
//                   padding: const EdgeInsets.symmetric(vertical: 12.0),
//                   child: TextFormField(
//                     onTap: widget.onTap,
//                     keyboardType: TextInputType.text,
//                     controller: widget.controller,
//                     obscureText: widget.isPassword ? obscure : false,
//                     decoration: InputDecoration(
//                       isDense: true,
//                       hintText: widget.hintText, // Set the hint text instead of labelText
//                       hintStyle: TextStyle(color: AppColors.white, fontSize: 14),
//                       border: OutlineInputBorder(borderSide: BorderSide.none),
//                       contentPadding: EdgeInsets.only(top: 14, left: 12),
//                     ),
//                     validator: widget.validator,
//                     style: TextStyle(fontSize: 14),
//                   ),
//                 ),
//               ),
//               widget.isPassword
//                   ? InkWell(
//                 onTap: () {
//                   setState(() {
//                     obscure = !obscure;
//                   });
//                 },
//                 child: Container(
//                   padding: EdgeInsets.all(12),
//                   child: SvgPicture.asset(
//                     obscure
//                         ? AppImages.eyeToggle2Icon
//                         : AppImages.eyeToggleIcon,
//                   ),
//                 ),
//               )
//                   : SizedBox(),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }
//
