import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/Sm/features/route_reports/model/model_route_reports.dart';
import 'package:prabhusteels/core/widgets/status_button.dart';

class RoutereportListCard extends StatelessWidget {
  final String status;
  final Function? onPress;
  final Modelsmroutereport? model;
  const RoutereportListCard(
      {super.key, required this.status, this.onPress, this.model});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (onPress != null) {
          onPress!();
        }
      },
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 12.h),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppTexts.Subtext2(model?.assignDate.toString() ?? "",
                      color: AppColors.secondaryLightText),
                  SizedBox(
                    height: 5.h,
                  ),
                  AppTexts.fw4fz4(
                    "${model?.routeName ?? ""} - ${model?.locations?.join(', ') ?? ""}",
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.secondary,
                    overflow: true,
                    maxlines: 2
                  )
                ],
              ),
            ),
            SizedBox(width: 10,),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                AppTexts.fw4fz4(
                  model?.day.toString() ?? "",
                  fontSize: 10.sp,
                ),
                SizedBox(
                  height: 5.h,
                ),
                StatusButoon(
                    text: status,
                    backgroundColor: status == "Pending"
                        ? AppColors.orange.withOpacity(.1)
                        : status == "Completed"
                            ? AppColors.green.withOpacity(.1)
                            : AppColors.orange.withOpacity(.1),
                    textColor: status == "Pending"
                        ? AppColors.orange
                        : status == "Completed"
                            ? AppColors.green
                            : AppColors.orange)
                // AppTexts.fw4fz4(model?.status.toString() ?? "",
                //     fontWeight: FontWeight.bold),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String formattedDate(String date) {
    if (date.isEmpty) return "";
    DateTime parsedDate = DateTime.parse(date);
    return DateFormat('dd/MM/yyyy').format(parsedDate);
  }
}
