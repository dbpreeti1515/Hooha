import 'package:get/get.dart';  
import 'package:hooha/forDeployment/app_controller/app_status_model.dart';
import 'package:hooha/forDeployment/app_controller/app_status_repository.dart';

class AppStatusController extends GetxController {
  final AppStatusRepository appStatusRepository = AppStatusRepository();
  // var isFriendFinder = false.obs;

  var appStatus = Rxn<AppStatusModel>();

  @override
  
  void onInit() {
    super.onInit();
    appStatus.value = AppStatusModel(data: Data(appStatus: false));

    // ------- GAP ------------

    // getAppStatus();
  }

  Future<void> getAppStatus() async {
    try {
      final response = await appStatusRepository.getAppStatus();
      appStatus.value = AppStatusModel.fromJson(response);

      print("<<<<<---App Status---->>>>${appStatus.value?.data?.appStatus}");
    } catch (e) {
      print(e);
    }
  }
}