import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:prabhusteels/common_features/auth/model/login_response_model.dart';
import 'package:prabhusteels/core/resources/repository.dart';

class ProfileController extends GetxController {
  var isBusy = false.obs;
  var user = User().obs;
  late final _repository = Repository();

  @override
  void onInit() {
    getUser();
    // saveFcm();
    // getPackageInfo();
    super.onInit();
  }

  void getUser() async {
    try {
      debugPrint("calling");
      isBusy(true);
      var response = await _repository.getUser();
      debugPrint("User updated: ${user.value}");
      if (response.data1) {
        user(response.data2);
        debugPrint("User updated: ${user.value}");
      }
    } catch (_) {
    } finally {
      isBusy(false);
    }
  }
}
