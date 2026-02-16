import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/core/resources/repository.dart';

class ChangePassowordController extends GetxController {
  final Repository _repository = Repository();

  TextEditingController CurrentPasswordController = TextEditingController();
  TextEditingController ConfirmPasswordController = TextEditingController();
  TextEditingController NewPasswordController = TextEditingController();

  void onInit() {
    super.onInit();
  }

  void Resetpassword() async {
    try {
      debugPrint("calling reset password");
      var response = await _repository.changepassword();
      debugPrint("resetpassword response ${response}");
      // notificationList.value.clear();
      // modelnotication.value = response;
      // notificationList.value = response.notifications ?? [];
    } catch (e) {
      print("The error is $e");
    } finally {}
  }
}
