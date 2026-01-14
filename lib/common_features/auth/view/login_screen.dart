import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/Variables.dart';
import 'package:prabhusteels/core/widgets/app_button.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/new_input_card.dart';
import 'package:prabhusteels/common_features/auth/controller/login_controller.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});
  static const routeName = "/login";
  final _loginController = Get.put(LoginController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      backgroundColor: AppColors.primary,
      body: Form(
        key: _loginController.formKey,
        child: Stack(
          fit: StackFit.expand,
          children: [
            SizedBox(
              height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.width,
              child: Image.asset(
                "lib/Se/asset/splash.png",
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Spacer(flex: 9),
                  SizedBox(
                      width: MediaQuery.of(context).size.width * 0.45,
                      child: Image.asset('lib/Se/asset/prabhusteels.png')),
                  const Spacer(flex: 8),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      if (Variables.chooseType == "Dealer") ...[
                        AppTexts.fw4fz4("Get Started with Prabhu Steels",
                            fontSize: 18.sp),
                      ],
                      AppTexts.heading1("Log In to Your Account",
                          fontWeight: FontWeight.w600),
                      gap2,
                      NewInputCard(
                          isManatoriIcon: false,
                          label: Variables.chooseType == "Dealer"
                              ? "Enter your Dealer code"
                              : "Enter your Employee code",
                          controller: _loginController.employeeCodeContoller,
                          validatorMessage: Variables.chooseType == "Dealer"
                              ? "Please enter Dealer code"
                              : "Please enter Employee code",
                          showValidator: true,
                          textCapitalization: TextCapitalization.characters,
                          title: Variables.chooseType == "Dealer"
                              ? "Dealer Code"
                              : "Employee Code"),
                      gap2,
                      NewInputCard(
                        label: "Enter the Password",
                        isManatoriIcon: false,
                        controller: _loginController.passwordController,
                        title: "Password",
                        password: true,
                        textCapitalization: TextCapitalization.characters,
                        validatorMessage: "Please enter password",
                        showValidator: true,
                      ),
                      gap2,
                      Obx(() {
                        return AppButton(
                            backgroundColor: AppColors.secondaryThem,
                            busy: _loginController.busy.value,
                            text: "Login",
                            onPressed: () {
                              _loginController.login();
                              // Navigator.push(
                              //     context,
                              //     MaterialPageRoute(
                              //       builder: (context) => const HomeScreen(),
                              //     ));
                            });
                      }),
                    ],
                  ),
                  gap2,
                  Spacer(
                    flex: 2,
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
