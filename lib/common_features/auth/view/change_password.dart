import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/Se/feature/home/screens/home_screen.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/app_button.dart';
import 'package:prabhusteels/core/widgets/new_input_card.dart';
import 'package:prabhusteels/core/widgets/round_icon_widget.dart';
import 'package:prabhusteels/common_features/auth/controller/change_password_controller.dart';

class ChangePassword extends StatelessWidget {
  ChangePassword({super.key});

  static const routeName = "/Changepassword";

  final ChangePassowordController controller =
      Get.find<ChangePassowordController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      resizeToAvoidBottomInset: true,
      backgroundColor: AppColors.primary,
      body: Stack(
        children: [
          SizedBox(
            height: double.infinity,
            width: double.infinity,
            child: Image.asset(
              "lib/Se/asset/splash.png",
              fit: BoxFit.cover,
            ),
          ),
          Positioned(
            top: 50,
            left: 20,
            child: AppcustomRoundIconWidegt(
              size: 40,
              icon: Icons.arrow_back,
              onTap: () {
                Get.back();
                //Get.toNamed(HomeScreen.routeName);
              },
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SingleChildScrollView(
                child: Form(
                  key: controller.formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                          SizedBox(height: 50.h),
                  //    const Spacer(flex: 2),
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.45,
                        child: Image.asset('asset/Reset.png'),
                      ),
                          SizedBox(height: 50.h),
                    // const Spacer(flex: 3),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Align(
                            alignment: Alignment.centerLeft,
                            child: AppTexts.heading1(
                              "Reset Your Password",
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          gap,
                          NewInputCard(
                            label: "Enter the New Password",
                            isManatoriIcon: false,
                            controller: controller.newPasswordController,
                            title: "New Password",
                            password: true,
                            textCapitalization: TextCapitalization.characters,
                            validatorMessage: "Please enter the new password",
                            showValidator: true,
                            validator: controller.passwordValidator,
                          ),
                          NewInputCard(
                            label: "Enter the Confirm Password",
                            isManatoriIcon: false,
                            controller: controller.confirmPasswordController,
                            title: "Confirm Password",
                            password: true,
                            textCapitalization: TextCapitalization.characters,
                            validatorMessage:
                                "Please enter the confirm password",
                            showValidator: true,
                            validator: controller.confirmPasswordValidator,
                          ),
                          SizedBox(height: 30.h),
                          Obx(() {
                            return AppButton(
                              backgroundColor: AppColors.secondaryThem,
                              busy: controller.busy.value,
                              text: "Submit",
                              onPressed: () {
                                controller.resetPassword();
                              },
                            );
                          }),
                        ],
                      ),
                      SizedBox(height: 20.h),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
