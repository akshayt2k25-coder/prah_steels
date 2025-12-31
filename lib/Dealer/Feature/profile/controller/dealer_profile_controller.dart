import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/Dealer/repositorydealer.dart';
import 'package:prabhusteels/Dealer/feature/profile/model/dealer_profile_model.dart';

class DealerProfileController extends GetxController {
  var isBusy = false.obs;
  var user = DealerUserModel().obs;
  late final _repository = DealerRepository();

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
      var response = await _repository.getDealerUser();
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
