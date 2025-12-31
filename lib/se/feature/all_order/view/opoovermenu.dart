import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';

void showDeleteOrderDialog({
  required BuildContext context,
  required VoidCallback onConfirm,
}) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
        title: AppTexts.heading(
          "Delete Order",
          fontSize: 16.sp,
        ),
        content: AppTexts.Subtext(
          "Are you sure you want to delete this order? This action cannot be undone.",
          color: AppColors.secondary,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: AppTexts.Subtext(
              "Cancel",
              color: AppColors.secondary,
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.red,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.r),
              ),
            ),
            onPressed: () {
              Navigator.pop(context);
              onConfirm();
            },
            child: AppTexts.Subtext(
              "Delete",
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      );
    },
  );
}
