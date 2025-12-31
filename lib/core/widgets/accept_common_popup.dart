import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/new_input_card.dart';

Accept_popupCommon({required Function onTap}) {
  return showDialog(
    barrierDismissible: false,
    context: Get.context!,
    builder: (context) => AlertDialog(
        contentPadding: EdgeInsets.only(top: 0),
        content: SizedBox(
          width: 340,
          height: 120,
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Center(
                  child: Text(
                    "Are you sure you want to Accept?",
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                gap2,
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Get.back();
                        },
                        child: Text(
                          "Cancel",
                          style: TextStyle(
                              color: AppColors.secondary, fontSize: 14.sp),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          onTap();
                        },
                        child: Text(
                          "Accept",
                          style: TextStyle(fontSize: 14.sp),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.secondaryThem,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        )),
  );
}

Reject_popupCommon({required Function onTap}) {
  // DealerOrderrequestdetailedscreenController controller = Get.find();
  TextEditingController reasonController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  return showDialog(
    barrierDismissible: false,
    context: Get.context!,
    builder: (context) => AlertDialog(
        contentPadding: EdgeInsets.only(top: 0),
        content: Container(
          width: 340,
          height: 280,
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  "Are you sure you want to Reject?",
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                gap2,
                Form(
                  key: formKey,
                  child: NewInputCard(
                    label: "Enter your reason",
                    showValidator: true,
                    validatorMessage: "Please enter reason",
                    controller: reasonController,
                    title: "Reason",
                    height: 90,
                    maxLines: 4,
                  ),
                ),
                gap2,
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Get.back();
                        },
                        child: Text(
                          "Cancel",
                          style: TextStyle(
                              color: AppColors.secondary, fontSize: 14.sp),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          if (formKey.currentState?.validate() == true) {
                            onTap(reasonController.text);
                          }
                        },
                        child: Text(
                          "Reject",
                          style: TextStyle(fontSize: 14.sp),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.secondaryThem,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        )),
  );
}
