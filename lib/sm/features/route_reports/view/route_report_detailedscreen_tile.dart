import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/status_button.dart';
import 'package:prabhusteels/Sm/features/route_reports/model/model_route_reports_detailedscreen.dart';

class RoutereportdetailedListCard extends StatelessWidget {
  final String status;
  final Function? onPress;
  final RouteSummary? model;
  const RoutereportdetailedListCard(
      {super.key, required this.status, this.onPress, this.model});
      
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (onPress != null) {
          onPress!();
        }
      },
      child: Column(
        children: [
          Row(
            children: [
              AppTexts.fw4fz4(model?.customerName.toString() ?? "",
                  fontWeight: FontWeight.w500),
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
              AppTexts.Subtext(
                model?.customerType.toString() ?? "",
              ),
              Spacer(),
              if (model?.status == "Completed")
                AppTexts.heading(
                  model?.completedAt != null
                      ? "Completed Time: ${formatCompletedTime(model!.completedAt.toString())}"
                      : "",
                  fontSize: 10.sp,
                  color: AppColors.secondary.withOpacity(.7),
                ),
            ],
          ),
        ],
      ),
    );
  }

  String formatCompletedTime(String completedAtString) {
    // Step 1: Define the format of the input string
    DateFormat inputFormat = DateFormat("dd/MM/yyyy HH:mm:ss");

    // Parse the string into a DateTime object
    DateTime completedAtDateTime = inputFormat.parse(completedAtString);

    // Step 2: Define the desired output format (HH:mm)
    DateFormat outputFormat = DateFormat("HH:mm");

    // Format the DateTime object into the desired format
    String formattedTime = outputFormat.format(completedAtDateTime);

    return formattedTime;
  }
}
