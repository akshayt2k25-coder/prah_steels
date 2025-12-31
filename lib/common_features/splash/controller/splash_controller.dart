import 'package:get/get.dart';
import 'package:prabhusteels/Dealer/feature/Home_screen/view/home_screen.dart';
import 'package:prabhusteels/common_features/auth/view/login_screen.dart';
import 'package:prabhusteels/common_features/splash/controller/profile_controller.dart';
import 'package:prabhusteels/common_features/splash/user_type_choosing.dart';
import 'package:prabhusteels/core/constants/Variables.dart';
import 'package:prabhusteels/core/resources/repository.dart';
import 'package:prabhusteels/core/utils/shared_preferences_data_provider.dart';
import 'package:prabhusteels/Se/feature/home/screens/home_screen.dart';

class SplashController extends GetxController {
  var isBusy = false.obs;
  late final _preferences = SharedPreferencesDataProvider();
  late final repository = Repository();

  @override
  void onInit() {
    gotoHomePage();
    super.onInit();
  }

  void gotoHomePage() async {
    isBusy(true);
    await Future.delayed(const Duration(seconds: 1)).then((value) {
      gotoLandingPage();
    });
    isBusy(false);
  }

  void gotoLandingPage() async {
    try {
      isBusy(true);
      Variables.chooseType = await _preferences.getUserType();
      String token = await _preferences.getAccessToken();
      if (token.isNotEmpty && Variables.chooseType.isNotEmpty) {
        _gotoDashBoard();
      } else {
        gotoLoginPage();
      }
      isBusy(false);
    } catch (_) {
      gotoLoginPage();
    }
  }

  void  _gotoDashBoard() async {
    late final controller = Get.find<ProfileController>();
    Variables.chooseType != "Dealer"
        ? Get.toNamed(HomeScreen.routeName)
        : Get.toNamed(DashboardDealer.routeName);
  }

  void gotoLoginPage() {
    Get.toNamed(LoginScreen.routeName);
  }
}
