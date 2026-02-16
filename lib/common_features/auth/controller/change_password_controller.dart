import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/common_features/auth/view/login_screen.dart';
import 'package:prabhusteels/core/resources/repository.dart';
import 'package:prabhusteels/Se/feature/home/model/model_changepassword.dart';
import 'package:prabhusteels/core/utils/app_dialogue.dart';

class ChangePassowordController extends GetxController {
  final Repository _repository = Repository();
  late var busy = false.obs;

  /// Nullable Rx model
  Rxn<Modelchangepassword> modelchangepassword = Rxn<Modelchangepassword>();
  TextEditingController confirmPasswordController = TextEditingController();
  TextEditingController newPasswordController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  
  @override
  void onInit() {
    super.onInit();
  }

  void resetPassword() async {
    // If already busy, do nothing
    if (busy.value) return;

    try {
      if (formKey.currentState!.validate()) {
        busy(true);

        modelchangepassword.value = Modelchangepassword(
          newPassword: newPasswordController.text.trim(),
          newPasswordConfirmation: confirmPasswordController.text.trim(),
        );

        debugPrint("Calling reset password");

        final response = await _repository.changepassword(
          model: modelchangepassword.value!,
        );
        if (response.data1) {
          Get.toNamed(LoginScreen.routeName);
        } else {
          AppDialog.showToast(response.data2, isError: true);
        }
      }
    } catch (e) {
      debugPrint("Reset password error: $e");
    } finally {
      busy(false);
    }
  }

  String? confirmPasswordValidator(String? value) {
    if (value == null || value.isEmpty) return 'Confirm password is required';
    if (value != newPasswordController.text) return 'Passwords do not match';
    return null;
  }

  String? passwordValidator(String? value) {
    final specialCharRegex = RegExp(r'[!@#\$%^&*(),.?":{}|<>]');
    final uppercaseRegex = RegExp(r'[A-Z]');
    final lowercaseRegex = RegExp(r'[a-z]');

    if (value == null || value.isEmpty) {
      return 'Password is required';
    }

    if (value.length < 6 || value.length > 12) {
      return '6–12 characters allowed';
    }

    if (!uppercaseRegex.hasMatch(value)) {
      return 'Add at least one uppercase letter';
    }

    if (!lowercaseRegex.hasMatch(value)) {
      return 'Add at least one lowercase letter';
    }

    if (!specialCharRegex.hasMatch(value)) {
      return 'Add at least one special character';
    }

    return null;
  }

  @override
  void onClose() {
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
