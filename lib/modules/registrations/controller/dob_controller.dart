import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:loader_overlay/loader_overlay.dart';

import '../../../data/datasources/local/user_prefrence.dart';
import '../../../routes/app_pages.dart';
import '../../../utils/handler/error_handler.dart';
import '../../auth/model/user_model.dart';
import '../auth/registration_repo.dart';

class DobController extends GetxController {
  var date = "".obs;
  var month = "".obs;
  var year = "".obs;

  var showZodiac = false.obs;
  var zodiacImage = "";
  var zodiacSign = "";

  var regRepo = RegistrationRepo();
  final prefs = UserPreferences();
  final _user = User.empty().obs;
  User get user => _user.value;

  Future<void> addDob(BuildContext context) async {
    if (!(month.value != '' && date.value != '' && year.value != '')) {
      Fluttertoast.showToast(msg: 'Please select your date of birth.');
      return;
    }

    context.loaderOverlay.show();
    try {
      log("***********getMonthNumber     ${"${getMonthNumber(month.value)}-${date.value}-${year.value}"}");
      context.loaderOverlay.show();
      final body = {
        "dob": "${getMonthNumber(month.value)}-${date.value}-${year.value}",
      };

      final response = await regRepo.dobApi(body);
      // print("***********    $response");
      if (response['status'] == true) {
        if (context.mounted) {
          context.push(AppRoutes.PERSONAL_DETAIL_SCREEN);
          // context.push(AppRoutes.UPLOAD_PHOTOS_SCREEN);
        }
      }
    } catch (error, stackTrace) {
      if (context.mounted) {
        log(".....error: ${error.toString()}");
        Fluttertoast.showToast(msg: error.toString());
      }
      ErrorHandler().onErrorHandler(error, stackTrace);
    } finally {
      if (context.mounted) context.loaderOverlay.hide();
    }
  }

  // Future<void> zodaicCheck(BuildContext context) async {
  //   if( !(month.value != '') ) {
  //      return ;
  //   }
  //   showZodiac.value = false;
  //   context.loaderOverlay.show();
  //   try {
  //     log("***********     ${ "${getMonthNumber(month.value)}-${date.value}-${year.value}"}");
  //     log("******~~~~ ${getMonthNumber(month.value)}-01-2000");
  //     context.loaderOverlay.show();
  //     final body = {
  //       "dob": "${getMonthNumber(month.value)}-${date.value}-${year.value}",
  //     };

  //     final response = await regRepo.dobApi(body);
  //     // print("***********    $response");
  //     if(response['status']==true){

  //       print("***********response ${response}");

  //       zodiacImage = response['data']['zodiacImageUrl'];
  //       zodiacSign = response['data']['zodiacSign'];
  //       showZodiac.value = true;
  //       if (context.mounted) {
  //         // context.push(AppRoutes.PERSONAL_DETAIL_SCREEN);
  //       }
  //     }
  //   } catch (error, stackTrace) {
  //     if (context.mounted) {
  //       log(".....error: ${error.toString()}");
  //       Fluttertoast.showToast(msg: error.toString());
  //     }
  //     ErrorHandler().onErrorHandler(error, stackTrace);
  //   } finally {
  //     if (context.mounted) context.loaderOverlay.hide();
  //   }
  // }

  Future<void> zodaicCheck(BuildContext context) async {
    if (month.value.isEmpty || date.value.isEmpty || year.value.isEmpty) {
      return; // wait until all 3 are selected
    }

    showZodiac.value = false;
    context.loaderOverlay.show();
    try {
      final body = {
        "dob": "${getMonthNumber(month.value)}-${date.value}-${year.value}",
      };

      final response = await regRepo.dobApi(body);

      if (response['status'] == true) {
        zodiacImage = response['data']['zodiacImageUrl'];
        zodiacSign = response['data']['zodiacSign'];
        showZodiac.value = true;
      }
    } catch (error, stackTrace) {
      if (context.mounted) {
        Fluttertoast.showToast(msg: error.toString());
      }
      ErrorHandler().onErrorHandler(error, stackTrace);
    } finally {
      if (context.mounted) context.loaderOverlay.hide();
    }
  }

  // i want a method that return number 1-12 , i will pass the month name to this method
  int getMonthNumber(String monthName) {
    switch (monthName) {
      case "Jan":
        return 01;
      case "Feb":
        return 02;
      case "Mar":
        return 03;
      case "Apr":
        return 04;
      case "May":
        return 05;
      case "Jun":
        return 06;
      case "Jul":
        return 07;
      case "Aug":
        return 08;
      case "Sep":
        return 09;
      case "Oct":
        return 10;
      case "Nov":
        return 11;
      case "Dec":
        return 12;
      default:
        return 01;
    }
  }
}
