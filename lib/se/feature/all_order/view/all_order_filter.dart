import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/app_button.dart';
import 'package:prabhusteels/core/widgets/new_input_card.dart';
import 'package:prabhusteels/core/widgets/filter_section.dart';

void AllorderbottomSheet({Function(String value)? onTap}) {
  String selectedStatus = "All";
  String selectedDate = "Today";
  TextEditingController dateController = TextEditingController();
  Get.bottomSheet(
    StatefulBuilder(
      builder: (context, setState) {
        return SingleChildScrollView(
          child: Container(
            height: 450.h,
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacings.marginWidth,
              vertical: AppSpacings.marginHeight,
            ),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(12.r),
                topRight: Radius.circular(12.r),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Text(
                    "Filters",
                    style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.secondary,
                    ),
                  ),
                ),
                gap,
                FilterSection(
                  title: "By Status",
                  buttons: [
                    for (final status in [
                      "All",
                      "Pending",
                      "Accepted",
                      "Accounts Approved",
                      "Rejected",
                      "Accounts Rejected",
                    ])
                      Padding(
                        padding: EdgeInsets.only(right: 7.w),
                        child: FilterButton(
                          text: status,
                          onTap: () => setState(() => selectedStatus = status),
                          backgroundColor: selectedStatus == status
                              ? AppColors.secondaryThem
                              : AppColors.primary,
                          textStyle: TextStyle(
                            color: selectedStatus == status
                                ? AppColors.white
                                : AppColors.secondary,
                          ),
                        ),
                      ),
                  ],
                ),
                FilterSection(
                  title: "By Date",
                  buttons: [
                    Row(
                      children: [
                        _dateFilterButton("Today", selectedDate, setState,
                            (v) => selectedDate = v),
                        _dateFilterButton("Weekly", selectedDate, setState,
                            (v) => selectedDate = v),
                        _dateFilterButton("Monthly", selectedDate, setState,
                            (v) => selectedDate = v),
                      ],
                    ),
                    gap1,
                    Row(
                      children: [
                        _dateFilterButton("By Financial year", selectedDate,
                            setState, (v) => selectedDate = v),
                        Expanded(
                          child: SizedBox(
                            child: PopUpDateFormField(
                              format: DateFormat('dd-MM-yyyy'),
                              controller: dateController,
                              onSaved: (newValue) {
                                if (newValue != null) {
                                  setState(() {
                                    selectedDate = DateFormat('dd-MM-yyyy')
                                        .format(newValue);
                                    dateController.text = selectedDate;
                                  });
                                }
                              },
                              enable: true,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      child: AppButton(
                        height: 35.h,
                        text: "Cancel",
                        onPressed: () => Get.back(),
                        backgroundColor: AppColors.primary,
                        textStyle: const TextStyle(color: AppColors.secondary),
                      ),
                    ),
                    SizedBox(width: 16.w),
                    Expanded(
                      child: AppButton(
                        height: 35.h,
                        text: "Apply",
                        onPressed: () {
                          if (onTap != null) {
                            onTap("$selectedStatus|$selectedDate");
                          }
                          Get.back();
                        },
                        backgroundColor: AppColors.secondary,
                        textStyle: const TextStyle(color: AppColors.primary),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    ),
  );
}

/// Helper widget for date filters
Widget _dateFilterButton(
  String label,
  String selectedKey,
  StateSetter setState,
  Function(String) updateSelectedDate,
) {
  return Padding(
    padding: EdgeInsets.only(right: 10.w, bottom: 8.h),
    child: FilterButton(
      text: label,
      onTap: () {
        setState(() {
          updateSelectedDate(label); // update actual variable
        });
        print("the label is here $label");
      },
      backgroundColor:
          selectedKey == label ? AppColors.secondaryThem : AppColors.primary,
      textStyle: TextStyle(
        color: selectedKey == label ? AppColors.white : AppColors.secondary,
      ),
    ),
  );
}
