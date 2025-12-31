import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';

class OspaymentCard extends StatelessWidget {
  final String paymentId;
  final String invoiceId;
  final String name;
  final String date;
  final String prize;
  final Function? onPress;
  const OspaymentCard(
      {super.key,
      this.onPress,
      required this.paymentId,
      required this.invoiceId,
      required this.name,
      required this.date,
      required this.prize});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (onPress != null) {
          onPress!();
        }
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          gap2,
          Row(
            children: [
              AppTexts.semiboldMediumHeading(paymentId, fontSize: 14.sp),
              Spacer(),
              Column(
                children: [
                  AppTexts.fw4fz4(name,
                      color: AppColors.secondary.withOpacity(.7)),
                ],
              ),
            ],
          ),
          SizedBox(
            height: 5.h,
          ),
          Row(
            children: [
              Column(
                 crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  AppTexts.fw4fz4("Due Date      ",
                      color: AppColors.secondary.withOpacity(.7)),
                  SizedBox(
                    height: 2.h,
                  ),
                  AppTexts.fw4fz4(date,
                      color: AppColors.secondary.withOpacity(.7)),
                ],
              ),

              // AppTexts.semiboldMediumHeading(invoiceId,
              //     color: AppColors.secondary.withOpacity(.7)),
              Spacer(),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  AppTexts.fw4fz4("Outstanding Payment",
                      fontSize: 12.sp, color: AppColors.secondaryThem),
                  SizedBox(
                    height: 2.h,
                  ),
                  AppTexts.boldMediumHeading(prize,
                      fontSize: 16.sp, color: AppColors.secondaryThem),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
