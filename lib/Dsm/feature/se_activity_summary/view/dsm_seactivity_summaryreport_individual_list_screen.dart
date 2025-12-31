import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/status_button.dart';
import 'package:prabhusteels/Dsm/feature/se_activity_summary/model/model_dsm_seactivity_for_individual.dart';

class DsmseactivitysummarydetailedscreenListscreen extends StatelessWidget {
  final String status;
  final Activity model;
  final VoidCallback? onTap;
  const DsmseactivitysummarydetailedscreenListscreen({
    super.key,
    this.onTap,
    required this.status,
    required this.model,
  });
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Row(
            children: [
              AppTexts.fw4fz4(
                "ACTVT000${model.activityId.toString()}",
                fontWeight: FontWeight.w500,
                fontSize: 14.sp,
              ),
              Spacer(),
              StatusButoon(
                  text: status,
                  backgroundColor: status == "Pending"
                      ? AppColors.orange.withOpacity(.1)
                      : status == "Rejected"
                          ? AppColors.red.withOpacity(.1)
                          : AppColors.green.withOpacity(.1),
                  textColor: status == "Pending"
                      ? AppColors.orange
                      : status == "Rejected"
                          ? AppColors.red
                          : AppColors.green)
            ],
          ),
          SizedBox(
            height: 10.h,
          ),
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: MediaQuery.of(context).size.width / 1.5,
                    child: AppTexts.fw4fz4(model.activityType.toString() ?? "",
                        color: AppColors.secondary),
                  ),
                  SizedBox(
                    height: 5.h,
                  ),
                  SizedBox(
                    width: MediaQuery.of(context).size.width / 1.5,
                    child: AppTexts.fw4fz4(model.dealerName?.toString() ?? "",
                        color: AppColors.secondary.withOpacity(.7)),
                  ),
                ],
              ),
              Spacer(),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  AppTexts.fw4fz4(
                      status == "Completed"
                          ? "Completed Date"
                          : "Assigned Date",
                      fontSize: 10.sp,
                      color: AppColors.secondary.withOpacity(.7)),
                  gap,
                  AppTexts.fw4fz4(
                      status == "Completed"
                          ? model.completedDate ?? ""
                          : model.assignedDate ?? "",
                      fontSize: 14.sp,
                      color: AppColors.secondary.withOpacity(.7)),
                ],
              )
            ],
          ),
        ],
      ),
    );
  }
}
