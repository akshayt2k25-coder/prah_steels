import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/common_features/auth/controller/login_controller.dart';

Logout_popup() {
  late final _controller = Get.put(LoginController());
  return showDialog(
    barrierDismissible: false,
    context: Get.context!,
    builder: (context) => AlertDialog(
        contentPadding: EdgeInsets.only(top: 0),
        content: Container(
          width: 200,
          height: 200,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'asset/logouticon.png',
                    width: 40,
                    height: 40,
                  ),
                ],
              ),
              gap2,
              Text(
                "Are you sure you want to log out?",
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
              gap2,
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      Get.back();
                    },
                    child: Text(
                      "Cancel",
                      style: TextStyle(color: AppColors.secondary),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                    ),
                  ),
                  SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: () {
                      _controller.logout();
                    },
                    child: Text("Log Out"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.secondaryThem,
                    ),
                  ),
                ],
              ),
            ],
          ),
        )),
  );
}
