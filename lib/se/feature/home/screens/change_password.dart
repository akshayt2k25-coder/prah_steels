import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:prabhusteels/Se/feature/home/controller/change_password_controller.dart';
import 'package:prabhusteels/core/widgets/new_input_card.dart';

class ChangePassword extends StatelessWidget {
  ChangePassword({super.key});
  static const routeName = "/Changepassword";
  final ChangePassowordController controller =
      Get.find<ChangePassowordController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          NewInputCard(
            title: "Current Password ",
            height: 80,
            label: "Enter your Current password ",
            validatorMessage: "Please Current Password ",
            controller: controller.CurrentPasswordController,
            validator: (value) {
              return null;
            },
          ),
           NewInputCard(
            title: "New Password ",
            height: 80,
            label: "Enter your New password ",
            validatorMessage: "Please New Password ",
            controller: controller.CurrentPasswordController,
            validator: (value) {
              return null;
            },
          ),   NewInputCard(
            title: "Confirm Password ",
            height: 80,
            label: "Enter your Confirm password ",
            validatorMessage: "Please Confirm Password ",
            controller: controller.CurrentPasswordController,
            validator: (value) {
              return null;
            },
          ),
        ],
      ),
    );
  }
}
