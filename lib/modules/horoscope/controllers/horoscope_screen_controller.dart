import 'package:get/get.dart';
import 'package:hooha/modules/horoscope/models/horo_scope_model.dart';
import 'package:hooha/modules/horoscope/repositories/horo_scope_repo.dart';

class HoroscopeScreenController extends GetxController {
  //--------------------------Variables--------------------------
  RxBool isLoading = false.obs;
  var horoScopeData = Rxn<HoroScopeModel>();

  //--------------------------Dependencies--------------------------

  final HoroScopeRepo horoScopeRepo = HoroScopeRepo();

  // -----------------------Api Functiond--------------------------
  Future<void> getHoroScope() async {
    try {
      isLoading.value = true;
      final response = await horoScopeRepo.getHoroScope();
      if (response['status'] == true && response['data'] != null) {
        horoScopeData.value = HoroScopeModel.fromJson(response);
        print('HoroScopeModel: ${horoScopeData.value}');
      } else {
        throw Exception('Failed to load horoScope data');
      }
    } catch (e) {
      print('Error fetching user data: $e');
      rethrow;
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onInit() {
    super.onInit();
    getHoroScope();
  }
}
