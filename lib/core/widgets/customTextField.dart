import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';

TextFormField textField({
  String? hintText,
  Function? onTAp,
  ValueChanged<String>? onChanged,
}) {
  return TextFormField(
    onChanged: onChanged,
    onTap: () {
      if (onTAp != null) {
        onTAp();
      }
    },
    decoration: InputDecoration(
      prefixIcon: Icon(
        Icons.search,
        color: AppColors.hintTextGrey,
      ),
      hintText: hintText ?? "Search by order ID, Dealer Code...",
      hintStyle: AppTextStyles.inputHintText,
      contentPadding:
          EdgeInsets.symmetric(vertical: 2, horizontal: AppSpacings.small10.w),
      enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: AppColors.hintTextGrey,
            width: 1.0,
          ),
          borderRadius: BorderRadius.circular(12.r)),
      border: OutlineInputBorder(
          borderSide: BorderSide(
            color: AppColors.hintTextGrey,
            width: 1.0,
          ),
          borderRadius: BorderRadius.circular(12.r)),
    ),
  );
}
