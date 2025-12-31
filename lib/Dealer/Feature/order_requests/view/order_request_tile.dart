import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/utils/app_formatter.dart';
import 'package:prabhusteels/core/widgets/status_button.dart';
import 'package:prabhusteels/Aso/features/dealer_order_request/model/model_dealer_order_request.dart';

class DealerappOrderRequestListScreen extends StatelessWidget {
  final String status;
  final Function? onTap;
  final ModelAsodealerorderlist? model;
  const DealerappOrderRequestListScreen(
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
        color: Colors.transparent,
        child: Column(
          children: [
            Row(
              children: [
                AppTexts.heading("OD00${model?.id.toString() ?? "0"}",
                    color: AppColors.secondary,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500),
                const Spacer(),
                StatusButoon(
                    text: status,
                    backgroundColor: status == "Order Received"
                        ? AppColors.orange.withOpacity(.1)
                        : status == "Order Rejected"
                            ? AppColors.red.withOpacity(.1)
                            : AppColors.green.withOpacity(.1),
                    textColor: status == "Order Received"
                        ? AppColors.orange
                        : status == "Order Rejected"
                            ? AppColors.red
                            : AppColors.green)
              ],
            ),
            SizedBox(
              height: 4.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppTexts.heading(model?.createdAt ?? "",
                    color: AppColors.secondary.withOpacity(.7),
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400),
                Spacer(),
                AppTexts.heading(
                    "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(model?.totalAmount.toString() ?? "0.00")}  ",
                    color: AppColors.secondary,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
