import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/Dealer/feature/Home_screen/view/home_screen.dart';
import 'package:prabhusteels/common_features/auth/view/login_screen.dart';
import 'package:prabhusteels/core/constants/Variables.dart';
import 'package:prabhusteels/core/resources/firebase.dart';
import 'package:prabhusteels/core/resources/repository.dart';
import 'package:prabhusteels/core/utils/app_dialogue.dart';
import 'package:prabhusteels/core/utils/app_exceptions.dart';
import 'package:prabhusteels/core/utils/shared_preferences_data_provider.dart';
import 'package:prabhusteels/common_features/auth/model/login_response_model.dart';
import 'package:prabhusteels/common_features/auth/view/reset_password.dart';
import 'package:prabhusteels/common_features/splash/user_type_choosing.dart';
import 'package:prabhusteels/Se/feature/home/screens/home_screen.dart';

class LoginController extends GetxController {
  late var busy = false.obs;
  TextEditingController employeeCodeContoller = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmpasswordController = TextEditingController();
  TextEditingController newpasswordController = TextEditingController();
  TextEditingController oldpasswordController = TextEditingController();
  late final _preferences = SharedPreferencesDataProvider();
  final Map<String, int> userTypeIds = {
    "SE": 1,
    "ASO": 2,
    "DSM": 3,
    "RSM": 4,
    "SM": 5, // Assuming a second SM type
  };
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    clear();
  }

  final formKey = GlobalKey<FormState>();
  late final _logiRepository = Repository();
  // late final _profileConroller = Get.find<ProfileController>();

  void login() async {
    busy(true);
    try {
      if (formKey.currentState!.validate()) {
        final response = await _logiRepository.login(employeeCodeContoller.text,
            passwordController.text,
            userTypeIds[Variables.chooseType] ?? 0);
        if (response.data1) {
          busy(false);
          EmployeeResponse data = response.data2;
          await _preferences.saveAccessToken(response.data2.token);
          if (data.employee?.passwordResetFlag == false ||
              data.dealer?.passwordResetFlag == false) {
            Get.offNamed(ResetPasswordScreen.routName);
          } else {
            final EmployeeResponse data = response.data2;
            final String role = data.role ?? "";

            if (role == "Dealer") {
              Variables.chooseType = "Dealer";
              await _preferences.saveUserType("Dealer");
              await saveUser(response.data2!);
              await _logiRepository.upDateFcmToken(
                  fcmken: FirebaseApi.fcmToken ?? "", type: "dealer");
              gotoLandingPage();
            } else if (role == "Employee") {
              final String? designation = data.employee?.designation;

              if (designation == null || designation.isEmpty) {
                AppDialog.showToast("Designation missing. Cannot login.",
                    isError: true);
                return;
              }
              const Map<String, String> designationMap = {
                "Sales Executive": "SE",
                "Area Sales Officer": "ASO",
                "District Sales Manager": "DSM",
                "Regional Sales Manager": "RSM",
                "Sales Manager": "SM",
              };
              final String? mappedCode = designationMap[designation];

              if (mappedCode == null) {
                AppDialog.showToast("You are not allowed to login.",
                    isError: true);
                return;
              }

              Variables.chooseType = mappedCode;
              await _preferences.saveUserType(mappedCode);

              await saveUser(response.data2!);
              await _logiRepository.upDateFcmToken(
                  fcmken: FirebaseApi.fcmToken ?? "", type: "employee");
              //  await _authRepository.saveRefreshToken(response.refreshToken);
              gotoLandingPage();
            }
          }
        } else {
          busy(false);
          AppDialog.showToast(response.data2, isError: true);
        }
      } else {
        busy(false);
        AppDialog.showToast('Something went wrong! Try again.', isError: true);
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

  Future<void> saveUser(EmployeeResponse user) async {
    await _preferences.saveUserId(user.employee?.id ?? 0);
    await _preferences.saveUserName(user.employee?.name ?? "");
    await _preferences.saveUserMobile(user.employee?.phone ?? "");
    await _preferences.saveUserImage(user.employee?.photo ?? "");
    await _preferences.saveUserMail(user.employee?.email ?? "");
  }

  gotoLandingPage() {
    Variables.chooseType != "Dealer"
        ? Get.toNamed(HomeScreen.routeName)
        : Get.toNamed(DashboardDealer.routeName);
  }

  void logout() {
    _preferences.clear();
    Variables.chooseType = "";
    clear();
    Get.offAllNamed(LoginScreen.routeName);
  }

  clear() {
    employeeCodeContoller.clear();
    passwordController.clear();
  }
}
