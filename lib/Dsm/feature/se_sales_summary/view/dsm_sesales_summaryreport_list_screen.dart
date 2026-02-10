import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';

class DsmSeSalessummaryListCard extends StatelessWidget {
  final String employeeName;
  final String totalSales;
  final num totalQty;
  final Function onTAp;
  final String trailText;
  const DsmSeSalessummaryListCard(
      {super.key,
      required this.employeeName,
      required this.totalSales,
      required this.totalQty,
      required this.onTAp,
      this.trailText = "Total Sales Amount"});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onTAp();
      },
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
                  "Total Qty",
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
                    child: AppTexts.fw4fz4(employeeName,
                        fontWeight: FontWeight.bold)),
                Spacer(),
                AppTexts.fw4fz4("$totalQty", fontWeight: FontWeight.bold),
              ],
            ),
            SizedBox(
              height: 5.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    AppTexts.Subtext(
                      trailText,
                    ),
                    AppTexts.fw4fz4("$rupee $totalSales", fontWeight: FontWeight.w600,
                    color: Colors.red),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
