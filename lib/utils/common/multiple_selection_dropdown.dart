import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:hooha/utils/common/custom_dropdown.dart';
import 'package:hooha/utils/components/snackbar/app_snackbar.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';

class MultiSelectDropDownWidget extends StatefulWidget {
  final List<CustomDropdownModel> list;
  final Function(List<String>, List<IconData?>) onSelected;
  final String hint;
  final IconData? downIcon;

  /// 🔹 New: allow pre-selected options
  final List<String>? initialSelected;

  const MultiSelectDropDownWidget({
    super.key,
    required this.list,
    required this.onSelected,
    required this.hint,
    this.downIcon,
    this.initialSelected, // new param
  });

  @override
  State<MultiSelectDropDownWidget> createState() =>
      _MultiSelectDropDownWidgetState();
}

class _MultiSelectDropDownWidgetState extends State<MultiSelectDropDownWidget> {
  List<String> selectedOptions = [];
  List<IconData?> selectedIcons = [];
  bool isDropDownOpen = false;

  @override
  void initState() {
    super.initState();

    // 🔹 Pre-fill from initialSelected
    if (widget.initialSelected != null) {
      selectedOptions = List.from(widget.initialSelected!);

      // Try to also restore icons (if matching in list)
      for (var option in selectedOptions) {
        final match = widget.list.firstWhere(
          (e) => e.text == option,
          orElse: () => CustomDropdownModel(text: option),
        );
        selectedIcons.add(match.icon);
      }

      // Notify parent about initial state
      WidgetsBinding.instance.addPostFrameCallback((_) {
        widget.onSelected(selectedOptions, selectedIcons);
      });
    }
  }

  bool _toastShown = false;

  void toggleSelection(String option, IconData? icon) {
    if (selectedOptions.contains(option)) {
      selectedOptions.remove(option);
      selectedIcons.remove(icon);
      _toastShown = false; // reset when user deselects
    } else {
      if (selectedOptions.length < 3) {
        selectedOptions.add(option);
        selectedIcons.add(icon);
        _toastShown = false; // reset when valid selection
      } else {
        if (!_toastShown) {
          Fluttertoast.showToast(msg: "You can select up to 3 options");
          _toastShown = true; // prevent showing again
        }
      }
    }

    widget.onSelected(selectedOptions, selectedIcons);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.sizeOf(context).width;
    var height = MediaQuery.sizeOf(context).height;

    return Column(
      children: [
        InkWell(
          onTap: () {
            setState(() {
              isDropDownOpen = !isDropDownOpen;
            });
          },
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: width * 0.02),
            height: 50,
            decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(width * 0.03),
                border:
                    Border.all(width: width * 0.002, color: AppColors.white)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Text(
                      selectedOptions.isEmpty
                          ? widget.hint
                          : selectedOptions.join(', '),
                      style: TextStyle(
                          fontSize: width * 0.035, color: AppColors.white),
                    ),
                  ],
                ),
                Icon(
                  widget.downIcon ?? Icons.keyboard_arrow_down_outlined,
                  size: width * 0.06,
                  color: AppColors.white,
                ),
              ],
            ),
          ),
        ),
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
                  itemCount: widget.list.length,
                  separatorBuilder: (context, index) => Divider(
                    color: Colors.white,
                    height: 0.5,
                  ),
                  itemBuilder: (context, index) {
                    final e = widget.list[index];
                    return GestureDetector(
                      onTap: () => toggleSelection(e.text, e.icon),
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
                              if (selectedOptions.contains(e.text))
                                Icon(
                                  Icons.check,
                                  size: width * 0.05,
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
          ),
      ],
    );
  }
}
