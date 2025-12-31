import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/status_button.dart';

class AttendanceCards extends StatelessWidget {
  final String date;
  final String status;
  final String leaveType;
  final String leaveduration;

  final bool isDivider;
  const AttendanceCards(
      {super.key,
      required this.date,
      required this.status,
      required this.leaveType,
      required this.leaveduration,
      this.isDivider = true});
  String formatDate(String dateString) {
    try {
      DateTime dateTime =
          DateTime.parse(dateString); 
      return DateFormat('dd MMM yyyy')
          .format(dateTime); 
    } catch (e) {
      return "Invalid date";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        gap2,
        Row(
          children: [
          AppTexts.fw4fz4(formatDate(date)),
            Spacer(),
            StatusButoon(
                text: status,
                backgroundColor: status == "Pending"
                    ? AppColors.orange.withOpacity(.1)
                    : status == "Dispatched"
                        ? AppColors.blue.withOpacity(.1)
                        : AppColors.green.withOpacity(.1),
                textColor: status == "Pending"
                    ? AppColors.orange
                    : status == "Dispatched"
                        ? AppColors.blue
                        : AppColors.green)
          ],
        ),
        gap2,
        Row(
          children: [
            AppTexts.heading(leaveType,
                fontSize: 16.sp, color: AppColors.secondary.withOpacity(.7)),
            const Spacer(),
            AppTexts.fw4fz4(leaveduration,
                fontSize: 10.sp, color: AppColors.secondary.withOpacity(.7)),
          ],
        ),
        if (isDivider)
          Divider(
            thickness: 1,
            color: AppColors.secondary.withOpacity(.7),
          )
      ],
    );
  }
}
