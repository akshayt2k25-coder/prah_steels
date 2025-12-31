import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/utils/app_formatter.dart';
import 'package:prabhusteels/Dealer/feature/outstanding_payment/model/model_dealer_outstanding_payment.dart';

class DealeroutstandingPaymentListScreen extends StatelessWidget {
  final Function? onTap;
  final Modeldealeroutstandingpayment? model;
  const DealeroutstandingPaymentListScreen({super.key, this.onTap, this.model});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (onTap != null) {
          onTap!();
        }
      },
      child: Column(
        children: [
          Row(
            children: [
              AppTexts.heading("OD00${model?.orderId.toString() ?? "No id"}",
                  fontSize: 14.sp, fontWeight: FontWeight.w500),
              const Spacer(),
              AppTexts.heading(
                "Outstanding Payment",
                fontSize: 10.sp,
                fontWeight: FontWeight.w400,
                color: AppColors.secondaryThem.withOpacity(.7),
              ),
            ],
          ),
          SizedBox(
            height: 4.h,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppTexts.heading(model?.dueDate.toString() ?? "No date",
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                  color: AppColors.secondary.withOpacity(.7)),
              const Spacer(),
              AppTexts.heading(
                  "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(model?.outstandingAmount?.toString() ?? "0.00")}",
                  color: AppColors.secondaryThem,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500),
            ],
          ),
        ],
      ),
    );
  }
}
