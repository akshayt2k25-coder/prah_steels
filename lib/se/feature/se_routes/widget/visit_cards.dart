import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/status_button.dart';

class VisitCardsWidget extends StatelessWidget {
  final String Dealername;
  final String status;
  final String place;
  const VisitCardsWidget(
      {super.key,
      required this.Dealername,
      required this.status,
      required this.place});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 5.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AppTexts.heading(Dealername, fontSize: 16.sp),
              Spacer(),
              StatusButoon(
                text: status,
                backgroundColor: status == "Pending"
                    ? AppColors.orange.withOpacity(.1)
                    : AppColors.green.withOpacity(.1),
                textColor:
                    status == "Pending" ? AppColors.orange : AppColors.green,
              )
            ],
          ),
          gap2,
          AppTexts.heading(place,
              fontSize: 16.sp, color: AppColors.secondary.withOpacity(.7)),
        ],
      ),
    );
  }
}
