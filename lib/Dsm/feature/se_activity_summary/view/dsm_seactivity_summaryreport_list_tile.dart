import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/Dsm/feature/se_activity_summary/model/model_dsm_seactivity_summary.dart';

class DsmSeacticitysummaryListCard extends StatelessWidget {
  static const routeName = "/dsmseleadsummaryListscreen";
  final ActivityReport model;
  final VoidCallback? onTap;
  const DsmSeacticitysummaryListCard(
      {super.key, this.onTap, required this.model});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              AppTexts.fw4fz4("Employee Name/Code",
                  fontSize: 12.sp, color: AppColors.secondaryLightText),
              Spacer(),
              AppTexts.fw4fz4("Total Activities",
                  fontSize: 12.sp, color: AppColors.secondaryLightText),
            ],
          ),
          SizedBox(
            height: 5.h,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              AppTexts.fw4fz4(
                  "${model.employeeName.toString() ?? ""} - ${model.employeeCode.toString() ?? ""}",
                  fontWeight: FontWeight.bold),
              Spacer(),
              AppTexts.fw4fz4(model.totalActivities.toString() ?? "",
                  fontWeight: FontWeight.bold),
            ],
          ),
        ],
      ),
    );
  }
}
