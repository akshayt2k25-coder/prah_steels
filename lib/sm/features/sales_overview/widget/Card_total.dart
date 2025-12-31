import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:prabhusteels/Sm/features/sales_overview/controller/sales_overview_controller.dart';
import 'package:prabhusteels/Sm/features/sales_overview/widget/Round_checkbox_four_option.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/app_button.dart';

Widget CardTotal({
  required String Title,
  required BuildContext context,
  bool? icon,
  required String TotalAmount,
  Color? TotalAmountColor,
  Color? BorderColor,
  String? Middletext,
  String? Ordercount,
  required String ImagePath,
  bool? Ton,
  bool? rupeesign,
  String? TextCount,
  VoidCallback? onTap,
}) {
  return Stack(
    children: [
      Positioned.fill(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(10.0),
          child: Image.asset(
            ImagePath,
            fit: BoxFit.fill,
          ),
        ),
      ),
      Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(
            horizontal: AppSpacings.marginWidth,
            vertical: AppSpacings.marginHeight),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    SizedBox(
                      width: MediaQuery.of(context).size.width / 1.7,
                      child:
                          AppTexts.fw4fz4(Title, fontWeight: FontWeight.w500),
                    ),
                    Spacer(),
                    if (icon == true) ...[
                      GestureDetector(
                        onTap: () {
                          AllroundcheckboxbottomSheet();
                        },
                        child: Container(
                          padding: EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Color(0xFFFFBB84),
                              width: 1,
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(Icons.sort, size: 24.sp),
                        ),
                      ),
                      SizedBox(width: 5.h),
                    ],
                    GestureDetector(
                      onTap: onTap, // <-- Call onTap when tapped
                      child: Container(
                        padding: EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          border: Border.all(
                              color: BorderColor ?? AppColors.secondary,
                              width: 1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(Icons.file_download_outlined,
                            size: 24.sp, color: Colors.black),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            gap1,
            Row(
              children: [
                AppTexts.Subtext(Middletext ?? ""),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                AppTexts.Subtext(TextCount ?? ""),
                Row(
                  children: [
                    Row(
                      children: [
                        Ton == true
                            ? RichText(
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text: "TON ",
                                      style: TextStyle(
                                        fontSize: 18.sp,
                                        color: AppColors.secondary,
                                      ),
                                    ),
                                    TextSpan(
                                      text: TotalAmount,
                                      style: TextStyle(
                                        fontSize: 28.sp,
                                        fontWeight: FontWeight.w600,
                                        color: TotalAmountColor ??
                                            AppColors.secondary,
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            : rupeesign == true
                                ? RichText(
                                    text: TextSpan(
                                      children: [
                                        TextSpan(
                                          text: "$rupee",
                                          style: TextStyle(
                                            fontSize: 20.sp,
                                            color: AppColors.secondaryLightText,
                                          ),
                                        ),
                                        TextSpan(
                                          text: TotalAmount,
                                          style: TextStyle(
                                            fontSize: 28.sp,
                                            fontWeight: FontWeight.w600,
                                            color: TotalAmountColor ??
                                                AppColors.secondary,
                                          ),
                                        ),
                                      ],
                                    ),
                                  )
                                : AppTexts.heading(
                                    TotalAmount,
                                    fontSize: 28.sp,
                                    fontWeight: FontWeight.w600,
                                    color:
                                        TotalAmountColor ?? AppColors.secondary,
                                  ),
                      ],
                    ),
                    Spacer(),
                    AppTexts.heading(
                      Ordercount ?? "",
                      fontSize: 28.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ],
                ),
              ],
            )
          ],
        ),
      ),
    ],
  );
}

void AllroundcheckboxbottomSheet() {
  final controller = Get.find<SalesOverviewController>();
  Get.bottomSheet(
    SingleChildScrollView(
      child: Container(
        height: 421.h,
        padding: EdgeInsets.symmetric(
            horizontal: AppSpacings.marginWidth, vertical: 20.h),
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(12.r),
            topRight: Radius.circular(12.r),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Obx(() {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppTexts.Subheading(
                  "Lead Type",
                  color: AppColors.secondary,
                ),
                gap1,
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: controller.leadTypes.map((type) {
                    return Column(
                      children: [
                        RoundCheckbox(
                          text: type,
                          isSelected: controller.leadType.value == type,
                          onChanged: () {
                            controller.leadType.value = type;
                          },
                        ),
                        gap1,
                      ],
                    );
                  }).toList(),
                ),
                // RoundCheckbox(
                //   text: "All",
                //   isSelected: controller.leadType.value == "All",
                //   onChanged: () {
                //     controller.leadType.value = "All";
                //   },
                // ),
                // SizedBox(
                //   height: 10,
                // ),
                // RoundCheckbox(
                //   text: "Open",
                //   isSelected: controller.leadType.value == "Open",
                //   onChanged: () {
                //     controller.leadType.value = "Open";
                //   },
                // ),
                // SizedBox(
                //   height: 10,
                // ),
                // RoundCheckbox(
                //   text: "Won",
                //   isSelected: controller.leadType.value == "Won",
                //   onChanged: () {
                //     controller.leadType.value = "Won";
                //   },
                // ),
                // SizedBox(
                //   height: 10,
                // ),
                // RoundCheckbox(
                //   text: "Lost",
                //   isSelected: controller.leadType.value == "Lost",
                //   onChanged: () {
                //     controller.leadType.value = "Lost";
                //   },
                // ),
                Obx(() => Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppTexts.Subheading(
                          "Customer Type",
                          color: AppColors.secondary,
                        ),
                        gap1,
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: List.generate(
                            controller.customerTypeList.value.length,
                            (i) => Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                RoundCheckbox(
                                  text: controller.customerTypeList.value[i]
                                          .customerTypeName ??
                                      "",
                                  isSelected: controller.customerType.value
                                          ?.customerTypeName ==
                                      controller.customerTypeList.value[i]
                                          .customerTypeName,
                                  onChanged: () {
                                    controller.customerType.value =
                                        controller.customerTypeList.value[i];
                                  },
                                ),
                                gap1,
                              ],
                            ),
                          ),
                        ),
                      ],
                    )),
                AppButton(
                  text: "Submit",
                  backgroundColor: AppColors.secondaryThem,
                  onPressed: () {
                    controller.Salesoverview_fiter_saleandleadsummary();
                    Get.back();
                  },
                ),
                gap1,
              ],
            );
          }),
        ),
      ),
    ),
  );
}
