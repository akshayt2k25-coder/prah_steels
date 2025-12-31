import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/new_input_card.dart';
import 'package:prabhusteels/Aso/features/dealer_order_request/controller/dealer_order_request_view_controller.dart';

Accept_popup(String id) {
  DealerOrderRequestDetailedController controller = Get.find();
  return showDialog(
    barrierDismissible: false,
    context: Get.context!,
    builder: (context) => AlertDialog(
        contentPadding: EdgeInsets.only(top: 0),
        content: Container(
          width: 340.w,
          height: 110.h,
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
                          controller.updateOrderStatus(
                            id: id,
                            status: "Accepted",
                          );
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

Reject_popup(String id) {
  DealerOrderRequestDetailedController controller = Get.find();
  controller.reasonController.text = "";
  return showDialog(
    barrierDismissible: false,
    context: Get.context!,
    builder: (context) => AlertDialog(
        contentPadding: EdgeInsets.only(top: 0),
        content: Container(
          width: 340.w,
          height: 280.h,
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
                  key: controller.formKey,
                  child: NewInputCard(
                    label: "Enter your reason",
                    showValidator: true,
                    validatorMessage: "Please enter reason",
                    controller: controller.reasonController,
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
                          controller.updateOrderStatus(
                            id: id,
                            status: "Rejected",
                          );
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
