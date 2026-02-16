import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/core/resources/repository.dart';
import 'package:prabhusteels/Se/feature/home/model/model_changepassword.dart';

class ChangePassowordController extends GetxController {
  final Repository _repository = Repository();

  /// Nullable Rx model
  Rxn<Modelchangepassword> modelchangepassword = Rxn<Modelchangepassword>();

  TextEditingController confirmPasswordController = TextEditingController();
  TextEditingController newPasswordController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
  }

  void resetPassword() async {
    try {
      /// Create model from text fields
      modelchangepassword.value = Modelchangepassword(
        newPassword: newPasswordController.text.trim(),
        newPasswordConfirmation: confirmPasswordController.text.trim(),
      );

      debugPrint("Calling reset password");

      final response = await _repository.changepassword(
        model: modelchangepassword.value!,
      );

      debugPrint("Reset password response: $response");

      modelchangepassword.value = response;
    } catch (e) {
      debugPrint("Reset password error: $e");
    }
  }

  @override
  void onClose() {
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
