import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/status_button.dart';

class AllLeadsCardWidget extends StatelessWidget {
  final String id;
  final String status;
  final String name;
  final String? date;
  final Function? onTap;

  const AllLeadsCardWidget({
    super.key,
    required this.id,
    required this.status,
    required this.name,
    required this.date,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (onTap != null) {
          onTap!();
        }
      },
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 15.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                AppTexts.heading("Leads iD $id", fontSize: 18.sp),
                const Spacer(),
                StatusButoon(
                    text: status,
                    backgroundColor: status == "Opened"
                        ? AppColors.orange.withOpacity(.1)
                        : status == "Deal Dropped"
                            ? AppColors.red.withOpacity(.1)
                            : status == "Follow Up"
                                ? AppColors.blue.withOpacity(.1)
                                : AppColors.green.withOpacity(.1),
                    textColor: status == "Opened"
                        ? AppColors.orange
                        : status == "Deal Dropped"
                            ? AppColors.red
                            : status == "Follow Up"
                                ? AppColors.blue
                                : AppColors.green)
              ],
            ),
            SizedBox(
              height: 10.h,
            ),
            Row(
              children: [
                AppTexts.fw4fz4(name,
                    fontSize: 18.sp,
                    color: AppColors.secondary.withOpacity(.7)),
                const Spacer(),
                AppTexts.heading1(
                  DateFormat('dd-MM-yyyy')
                      .format(DateTime.parse(date.toString())),
                  fontSize: 15.sp,
                  color: AppColors.secondaryLightText.withOpacity(.7),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
