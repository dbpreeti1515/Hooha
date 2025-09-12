import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hooha/services/gemini_services.dart';
import 'package:hooha/utils/common/custom_elevated_button.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import '../../controller/upload_photos_controller.dart';

class ImageEnhanceScreen extends StatefulWidget {
  final File initialImage;
  final int imageIndex;

  const ImageEnhanceScreen({
    super.key,
    required this.initialImage,
    required this.imageIndex,
  });

  @override
  State<ImageEnhanceScreen> createState() => _ImageEnhanceScreenState();
}

class _ImageEnhanceScreenState extends State<ImageEnhanceScreen> {
  late File _currentImage;
  File? _enhancedImage;
  bool _isLoading = false;
  final GeminiService _geminiService = GeminiService();
  final UploadPhotosController _uploadController = Get.find();

  @override
  void initState() {
    super.initState();
    _currentImage = widget.initialImage;
  }

  Future<void> _enhanceImage() async {
    setState(() {
      _isLoading = true;
    });

    const prompt = "Enhance this photo for a profile picture. Improve lighting, color, and sharpness. Keep it natural and realistic.";
    final result = await _geminiService.enhanceProfileImage(_currentImage, prompt);

    setState(() {
      if (result != null) {
        _enhancedImage = result;
        _currentImage = result; // Update the preview to show the enhanced image
      } else {
        // Show a snackbar or dialog on failure
        Get.snackbar(
          "Enhancement Failed",
          "Could not enhance the image. Please try again.",
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
      _isLoading = false;
    });
  }

  void _saveImage() {
    if (_enhancedImage != null) {
      _uploadController.updateImage(widget.imageIndex, _enhancedImage!);
      Get.back(); // Go back to the upload screen
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text("Enhance Photo"),
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: _isLoading
                  ? const CircularProgressIndicator()
                  : Image.file(_currentImage),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: CustomElevatedButton(
                    text: "AI Enhance",
                    onPressed: () {
                      _isLoading ? null : _enhanceImage;
                    },
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: CustomElevatedButton(
                    buttonColor: _enhancedImage == null ? Colors.transparent : AppColors.primary,
                    text: "Save",
                    onPressed: () {
                      _enhancedImage == null ? null : _saveImage;
                    },
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

// import 'dart:io';
// import 'dart:typed_data';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:hooha/services/gemini_services.dart';
//
// // Assuming your GeminiService class is in a file named gemini_service.dart
// // import 'gemini_service.dart';
//
// class ProfilePage extends StatefulWidget {
//   const ProfilePage({super.key});
//
//   @override
//   State<ProfilePage> createState() => _ProfilePageState();
// }
//
// class _ProfilePageState extends State<ProfilePage> {
//   final GeminiService _geminiService = GeminiService();
//   Uint8List? _enhancedImage;
//   bool _isLoading = false;
//
//   Future<void> _pickAndEnhanceImage() async {
//     final picker = ImagePicker();
//     final pickedFile = await picker.pickImage(source: ImageSource.gallery);
//
//     if (pickedFile != null) {
//       setState(() {
//         _isLoading = true;
//       });
//
//       final imageFile = File(pickedFile.path);
//
//       // You can customize the prompt for different enhancement styles
//       const prompt = "Make my profile picture look better";
//
//       final result = await _geminiService.enhanceProfileImage(imageFile, prompt);
//
//       setState(() {
//         _enhancedImage = result;
//         _isLoading = false;
//       });
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Enhance Profile Image'),
//       ),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             if (_isLoading)
//               const CircularProgressIndicator()
//             else if (_enhancedImage != null)
//               Image.memory(_enhancedImage!)
//             else
//               const Text('Pick an image to enhance.'),
//             const SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: _pickAndEnhanceImage,
//               child: const Text('Pick and Enhance Image'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }