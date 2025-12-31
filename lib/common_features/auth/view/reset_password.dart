import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/core/widgets/app_button.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/new_input_card.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/common_features/auth/controller/reset_controller.dart';

class ResetPasswordScreen extends StatelessWidget {
  ResetPasswordScreen({super.key});
  static const routName = "/resetPasswordScreen";
  final _resetController = Get.put(ResetPassWordController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      resizeToAvoidBottomInset: true,
      backgroundColor: AppColors.primary,
      body: Form(
        key: _resetController.formKey,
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
                    // const Spacer(flex: 9),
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
                          label: "Enter your old Password",
                          isManatoriIcon: false,
                          controller: _resetController.oldpasswordController,
                          title: "Old Password",
                          password: false,
                          textCapitalization: TextCapitalization.characters,
                          validatorMessage: "Please enter the old password",
                          showValidator: true,
                        ),
                        gap,
                        NewInputCard(
                          label: "Enter the New Password",
                          isManatoriIcon: false,
                          controller: _resetController.newpasswordController,
                          title: "New Password",
                          password: true,
                          textCapitalization: TextCapitalization.characters,
                          validatorMessage: "Please enter the new password",
                          showValidator: true,
                          validator: _resetController.passwordValidator,
                        ),
                        gap,
                        NewInputCard(
                          label: "Enter the Confirm Password",
                          isManatoriIcon: false,
                          controller:
                              _resetController.confirmpasswordController,
                          title: "Confirm Password",
                          password: true,
                          textCapitalization: TextCapitalization.characters,
                          validatorMessage: "Please enter the Confirm password",
                          showValidator: true,
                          validator: _resetController.confirmPasswordValidator,
                        ),
                        gap,
                        gap,
                        Obx(() {
                          return AppButton(
                              backgroundColor: AppColors.secondaryThem,
                              busy: _resetController.busy.value,
                              text: "Submit",
                              onPressed: () {
                                _resetController.reSetPassword();
                              });
                        }),
                        gap,
                      ],
                    ),
                    // Spacer(
                    //   flex: 1,
                    // )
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