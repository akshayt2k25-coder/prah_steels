import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:prabhusteels/common_features/auth/controller/change_password_controller.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/app_button.dart';
import 'package:prabhusteels/core/widgets/new_input_card.dart';

class ChangePassword extends StatelessWidget {
  ChangePassword({super.key});
  static const routeName = "/Changepassword";
  final ChangePassowordController controller =
      Get.find<ChangePassowordController>();
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      extendBody: true,
      resizeToAvoidBottomInset: true,
      backgroundColor: AppColors.primary,
      body: Form(
        key: controller.formKey,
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
              child: SingleChildScrollView(
                child: Column(
                  // mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: 100.h,
                    ),
                    SizedBox(
                        width: MediaQuery.of(context).size.width * 0.45,
                        child: Image.asset('asset/Reset.png')),
                    // const Spacer(flex: 8),
                    SizedBox(
                      height: 100.h,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        AppTexts.heading1("Reset Your Password",
                            fontWeight: FontWeight.w600),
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
                        gap,
                        NewInputCard(
                          label: "Enter the Confirm Password",
                          isManatoriIcon: false,
                          controller:
                              controller.confirmPasswordController,
                          title: "Confirm Password",
                          password: true,
                          textCapitalization: TextCapitalization.characters,
                          validatorMessage: "Please enter the Confirm password",
                          showValidator: true,
                          validator: controller.confirmPasswordValidator,
                        ),
                        gap,
                        gap,
                        Obx(() {
                          return AppButton(
                              backgroundColor: AppColors.secondaryThem,
                              busy: controller.busy.value,
                              text: "Submit",
                              onPressed: () {
                                controller.resetPassword();
                              });
                        }),
                        gap,
                        gap,
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
