import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/Dsm/feature/se_order_summary/model/model_dsm_seorder_summary.dart';

class RsmSeordersummaryListCard extends StatelessWidget {
  final OrderReport model;
  final VoidCallback? onTap;
  RsmSeordersummaryListCard({super.key, this.onTap, required this.model});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 12.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                AppTexts.Subtext(
                  "Employee Name/Code",
                ),
                Spacer(),
                AppTexts.Subtext(
                  "Total Orders",
                ),
              ],
            ),
            SizedBox(
              height: 5.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(
                  width: MediaQuery.of(context).size.width / 1.74,
                  child: AppTexts.fw4fz4(
                      "${model.employeeName.toString() ?? ""} - ${model.employeeCode.toString() ?? ""}",
                      fontWeight: FontWeight.bold),
                ),
                Spacer(),
                AppTexts.fw4fz4(model.totalOrders.toString() ?? "",
                    fontWeight: FontWeight.bold),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
