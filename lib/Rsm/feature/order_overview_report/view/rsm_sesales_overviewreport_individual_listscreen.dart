import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/utils/app_formatter.dart';
import 'package:prabhusteels/Dsm/feature/se_order_summary/model/model_dsm_seorder_summary_for_individual.dart';

class RsmseordersummaryListscreen extends StatelessWidget {
  final Order model;
  final VoidCallback? onTap;
  const RsmseordersummaryListscreen({
    super.key,
    this.onTap,
    required this.model,
  });
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        color: Colors.transparent,
        child: Column(
          children: [
            Row(
              children: [
                AppTexts.fw4fz4(
                  "OD00${model.orderId.toString() ?? ""}",
                ),
                Spacer(),
                AppTexts.fw4fz4(
                  model.createdAt.toString() ?? "",
                ),
              ],
            ),
            SizedBox(
              height: 10.h,
            ),
            Row(
              children: [
                SizedBox(
                  width: MediaQuery.of(context).size.width / 2,
                  child: AppTexts.Subheading(model.dealerName.toString() ?? "",
                      color: AppColors.secondary.withOpacity(.7)),
                ),
                Spacer(),
                AppTexts.fw4fz4(
                    "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(model.amount.toString() ?? "")}",
                    color: AppColors.secondary),
              ],
            ),
            // Divider(
            //   thickness: 1,
            // )
          ],
        ),
      ),
    );
  }
}
