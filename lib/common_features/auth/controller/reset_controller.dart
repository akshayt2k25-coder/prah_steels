import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/core/resources/repository.dart';
import 'package:prabhusteels/core/utils/app_dialogue.dart';
import 'package:prabhusteels/core/utils/app_exceptions.dart';
import 'package:prabhusteels/common_features/auth/view/login_screen.dart';
import 'package:prabhusteels/core/utils/shared_preferences_data_provider.dart';

class ResetPassWordController extends GetxController {
  late var busy = false.obs;
  TextEditingController confirmpasswordController = TextEditingController();
  TextEditingController newpasswordController = TextEditingController();
  TextEditingController oldpasswordController = TextEditingController();
  late final _preferences = SharedPreferencesDataProvider();
  late final _logiRepository = Repository();
  @override
  void onInit() {
    super.onInit();
  }
  final formKey = GlobalKey<FormState>();
  void reSetPassword() async {
    busy(true);
    try {
      if (formKey.currentState!.validate()) {
        final response = await _logiRepository.reSetPassword(
            oldpasswordController.text, newpasswordController.text);
        if (response.data1) {
          busy(false);
          Get.toNamed(LoginScreen.routeName);
        } else {
          busy(false);
          AppDialog.showToast(response.data2, isError: true);
        }
      } else {
        busy(false);
        // AppDialog.showToast('Something went wrong! Try again.', isError: true);
      }
    } on UnauthorisedException {
      busy(false);
      AppDialog.showToast('Invalid credentials', isError: true);
    } catch (_) {
      debugPrint(_.toString());
      busy(false);
      AppDialog.showToast(
          _ is FetchDataTimeOutException
              ? 'Request timeout! Try again.'
              : 'Something went wrong! Try again.',
          isError: true);
    } finally {}
  }

  String? confirmPasswordValidator(String? value) {
    if (value == null || value.isEmpty) return 'Confirm password is required';
    if (value != newpasswordController.text) return 'Passwords do not match';
    return null;
  }

  String? passwordValidator(String? value) {
    final specialCharRegex = RegExp(r'[!@#\$%^&*(),.?":{}|<>]');
    if (value == null || value.isEmpty) return 'Password is required';
    if (value.length < 6 || value.length > 12) return '6–12 characters allowed';
    if (!specialCharRegex.hasMatch(value))
      return 'Add at least one special character';
    return null;
  }
}
