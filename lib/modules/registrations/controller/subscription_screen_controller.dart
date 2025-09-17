import 'dart:developer';
import 'package:get/get.dart';
import 'package:hooha/modules/registrations/auth/registration_repo.dart';
import 'package:hooha/modules/registrations/models/subscription_model.dart';

class SubscriptionScreenController extends GetxController {
  //-----------------------------Variables-----------------------------------------
  var subscriptionplan = Rxn<SubscriptionPlanModel>();
  RxInt selectedPlanIndex = 0.obs;  // ✅ track which plan is selected

  RxBool isLoading = false.obs;
  RxString errorMessage = ''.obs;

  // Selected duration index for each plan (planIndex -> durationIndex)
  var selectedDurations = <int, int>{}.obs;

  List<SubscriptionData> get plans => subscriptionplan.value?.data ?? [];

  // ----------------------------Dependency Injection-------------------------------
  final RegistrationRepo repo = RegistrationRepo();

  Future<void> subscriptionPlan() async {
    try {
      isLoading.value = true;
      final response = await repo.getSubscriptionPlans();

      if (response['status'] == true && response['data'] != null) {
        final parsed = SubscriptionPlanModel.fromJson(response);
        subscriptionplan.value = parsed;

        // Initialize selectedDurations map (default = first duration of each plan)
        for (int i = 0; i < parsed.data!.length; i++) {
          selectedDurations[i] = 1;
        }

        log("✅ Subscription Plans Loaded: $response");
      } else {
        errorMessage.value = response['message'] ?? 'Failed to load plans';
      }
    } catch (error) {
      errorMessage.value = error.toString();
      log("❌ Error: $error");
    } finally {
      isLoading.value = false;
    }
  }

  // Change selected duration for a plan
  void changeDuration(int planIndex, int durationIndex) {
    selectedDurations[planIndex] = durationIndex;
  }

  // Get currently selected price for a plan
  String getSelectedPrice(int planIndex) {
    final plan = plans[planIndex];
    final durationIndex = selectedDurations[planIndex] ?? 0;

    if (plan.planDurations == null || plan.planDurations!.isEmpty) {
      return "";
    }

    final duration = plan.planDurations![durationIndex];
    return "${duration.currency ?? ''}${duration.price}";
  }

  @override
  void onInit() {
    super.onInit();
    subscriptionPlan();
  }
}
