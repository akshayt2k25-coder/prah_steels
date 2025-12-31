import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';

class StatusButoon extends StatelessWidget {
  final String text;
  final Color? backgroundColor;
  final Color? textColor;
  final double? fontSize;
  final bool isBorder;
  final Function? onTAp;
  const StatusButoon({
    required this.text,
    this.backgroundColor,
    this.isBorder = false,
    this.fontSize,
    this.onTAp,
    super.key,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        if (onTAp != null) {
          onTAp!();
        }
      },
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 3, horizontal: 13.w),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.r),
            color: backgroundColor ??
                (text == "Pending"
                    ? AppColors.orange
                    : text == "Rejected"
                        ? AppColors.red
                        : AppColors.green),
            border: isBorder
                ? Border.all(color: AppColors.secondaryLightText)
                : null),
        child: Center(
          child: AppTexts.fw4fz4(text,
              color: textColor ?? AppColors.white, fontSize: fontSize ?? 14.sp),
        ),
      ),
    );
  }
}
