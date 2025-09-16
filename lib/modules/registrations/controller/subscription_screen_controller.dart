import 'dart:developer';

import 'package:get/get.dart';
import 'package:hooha/modules/registrations/auth/registration_repo.dart';
import 'package:hooha/modules/registrations/models/subscription_model.dart';

class SubscriptionScreenController extends GetxController {
  //-----------------------------Variables-----------------------------------------
    var subscriptionplan = Rxn<SubscriptionPlanModel>();

  RxBool isLoading = false.obs;
  RxString errorMessage = ''.obs;
  List<SubscriptionData> get plans => subscriptionplan.value?.data ?? [];

  // ----------------------------Dependency Injection-------------------------------
  final RegistrationRepo repo = RegistrationRepo();

  Future<void> subscriptionPlan() async {
    try {
      final response = await repo.getSubscriptionPlans();

      if (response['status'] == true && response['data'] != null) {
        subscriptionplan.value = SubscriptionPlanModel.fromJson(response);
        log("******************************Response : $response");
      }
    } catch (error) {
      log("*************Error: $error");
    }
  }

  @override
  void onInit() {
    super.onInit();
    subscriptionPlan();
  }
}
