import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/status_button.dart';
import 'package:prabhusteels/Se/feature/activity/model/activity_model.dart';

class ActivityCard extends StatelessWidget {
  final String status;
  final Function? onPress;
  final Activity? model;
  const ActivityCard(
      {super.key, required this.status, this.onPress, this.model});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (onPress != null) {
          onPress!();
        }
      },
      child: Container(
        color: Colors.transparent,
        child: Column(
          children: [
            Row(
              children: [
                AppTexts.heading("ACTVT000${model?.id.toString() ?? "No id"}",
                    fontSize: 14.sp, fontWeight: FontWeight.w600),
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
              height: 5.h,
            ),
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppTexts.heading(
                        model?.activityType?.name.toString() ?? "Nil",
                        fontSize: 16.sp,
                        color: AppColors.secondary),
                    SizedBox(
                      height: 5.h,
                    ),
                    SizedBox(
                      width: MediaQuery.of(context).size.width / 1.74,
                      child: AppTexts.heading(
                          model?.dealer?.dealerName.toString() ?? "Nil",
                          fontSize: 16.sp,
                          color: AppColors.secondary.withOpacity(.7)),
                    ),
                  ],
                ),
                Spacer(),
                Column(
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
                            ? model?.completedDate ?? ""
                            : model?.assignedDate ?? "",
                        fontSize: 14.sp,
                        color: AppColors.secondary.withOpacity(.7)),
                  ],
                )
              ],
            ),
          ],
        ),
      ),
    );
  }

  // String formattedDate(String date) {
  //   if (date.isEmpty) return "Nil";
  //   DateTime parsedDate = DateTime.parse(date);
  //   return DateFormat('dd/MM/yyyy').format(parsedDate);
  // }
}
