import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';

class FinancialApprovalCard extends StatelessWidget {
  final String name;
  final String value;
  final Color valueColor;
  final Color? backgroundColor;

  const FinancialApprovalCard({
    super.key,
    required this.name,
    required this.value,
    this.valueColor = AppColors.secondary,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 115.h,
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
          color: backgroundColor ?? AppColors.white,
          borderRadius: BorderRadius.circular(8.r)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppTexts.fw4fz4(name),
          Spacer(),
          Row(
            children: [
              AppTexts.fw4fz4(value,
                  fontWeight: FontWeight.w600, color: valueColor),
              Spacer(),
              Icon(Icons.arrow_forward),
            ],
          )
        ],
      ),
    );
  }
}
