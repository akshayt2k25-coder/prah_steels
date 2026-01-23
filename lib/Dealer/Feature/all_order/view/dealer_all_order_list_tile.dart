import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/utils/app_formatter.dart';
import 'package:prabhusteels/core/widgets/status_button.dart';
import 'package:prabhusteels/Dealer/feature/all_order/model/model_dealer_all_order_list.dart';

class DealerAllorderListScreen extends StatelessWidget {
  final String status;
  final Function? onTap;
  final Modeldealerallorderlist? model;
  const DealerAllorderListScreen(
      {super.key, required this.status, this.onTap, this.model});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (onTap != null) {
          onTap!();
        }
      },
      child: Container(
        color: Colors.white,
        child: Column(
          children: [
            Row(
              children: [
                AppTexts.heading(
                  "OD00${model?.id.toString() ?? ""}",
                  fontSize: 14.sp,
                ),
                const Spacer(),
                StatusButoon(
                    text: status,
                    backgroundColor: status == "Pending"
                        ? AppColors.orange.withOpacity(.1)
                        : status == "Accounts Rejected" || status == "Rejected"
                            ? AppColors.red.withOpacity(.1)
                            : AppColors.green.withOpacity(.1),
                    textColor: status == "Pending"
                        ? AppColors.orange
                        : status == "Accounts Rejected" || status == "Rejected"
                            ? AppColors.red
                            : AppColors.green)
              ],
            ),
            SizedBox(
              height: 3.h,
            ),
            Row(
              children: [
                AppTexts.heading(
                  model?.createdAt.toString() ?? "",
                  fontSize: 14.sp,
                ),
              ],
            ),
            SizedBox(
              height: 3.h,
            ),
            Row(
              children: [
                Column(
                  children: [
                    AppTexts.heading2(
                        "${model?.totalQuantity.toString() ?? ""} TON",
                        fontSize: 16.sp,
                        maxlines: 2,
                        color: AppColors.secondary),
                  ],
                ),
                const Spacer(),
                AppTexts.fw4fz4(
                    "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas((model?.totalAmount?.toStringAsFixed(2) ?? ""))}" ??
                        "",
                    fontSize: 15.sp,
                    color: AppColors.secondary.withOpacity(.7)),
              ],
            ),
            SizedBox(
              height: 4.h,
            ),
          ],
        ),
      ),
    );
  }
}
