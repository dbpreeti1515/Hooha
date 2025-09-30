import 'dart:developer';
import 'package:get/get.dart';
import 'package:hooha/modules/profile/models/privacy_policy_model.dart';
import 'package:hooha/modules/profile/repositories/profile_repo.dart'; 

class CmsController extends GetxController {
  // ------------------------- Rx Variables ------------------------
  RxBool isLoading = false.obs;
  RxList<PrivacyPolicyData> cmsPages = <PrivacyPolicyData>[].obs;

  final ProfileRepo profileRepo = ProfileRepo();

// ***************************** Get CMS Pages (Privacy Policy, Terms & Conditions, etc.) *****************************
  Future<void> fetchCmsPages() async {
    try {
      isLoading.value = true;
      final response = await profileRepo.getPrivacyPolicy();
      final value = PrivacyPolicyModel.fromJson(response);

      if (value.success == true && value.data != null) {
        cmsPages.value = value.data!;

        print("********************************CMS Pages Loaded");
        for (var page in cmsPages) {
          print("Title: ${page.title}");
        }
      }
    } catch (e, stackTrace) {
      log(e.toString() + stackTrace.toString());
    } finally {
      isLoading.value = false;
    }
  }

  // Get content for a specific page type
  String getCmsContent(String pageType) {
    try {
      final page = cmsPages.firstWhere(
        (element) => element.title == pageType,
        orElse: () => PrivacyPolicyData(
          title: pageType,
          description: '<p>Content not available</p>',
        ),
      );
      return page.description ?? '<p>Content not available</p>';
    } catch (e) {
      return '<p>Content not available</p>';
    }
  }

  @override
  void onInit() {
    super.onInit();
    fetchCmsPages();
  }
}
