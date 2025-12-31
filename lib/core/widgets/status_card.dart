import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';

class StatusCard extends StatelessWidget {
  final Color clr;

  final String status;
  const StatusCard({super.key, required this.clr, required this.status});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.r),
          color: clr.withOpacity(.1)),
      child: Row(
        children: [
          AppTexts.fw4fz4("Status", 
          color: AppColors.secondaryLightText),
          Spacer(),
          AppTexts.fw4fz4(status, color:clr),
        ],
      ),
    );
  }
}
