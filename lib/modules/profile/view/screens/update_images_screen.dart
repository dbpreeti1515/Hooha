import 'package:flutter/material.dart';
import 'package:hooha/utils/common/custom_app_bar.dart';

class UpdateImagesScreen extends StatelessWidget {
  const UpdateImagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
          title: 'Update Media', context: context, isBackIcon: true),
    );
  }
}
