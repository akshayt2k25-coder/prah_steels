import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';

class CustomArrowTextbutton extends StatelessWidget {
  final String buttonName;
  final String? toptitle;
  final VoidCallback onTap;
  final IconData? icon;
  const CustomArrowTextbutton(
      {super.key,
      required this.buttonName,
      this.toptitle,
      required this.onTap,
      this.icon});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // if (toptitle != null) ...[
        //   greyBoldText(toptitle!),
        //   SizedBox(
        //     height: 10.h,
        //   )
        // ],
        InkWell(
          onTap: onTap,
          child: Container(
              padding: EdgeInsets.all(15.w),
              decoration: BoxDecoration(
                  color: AppColors.primary,
                  border: Border.all(color: AppColors.hintTextGrey),
                  borderRadius: BorderRadius.circular(10)),
              child: Row(
                children: [
                AppTexts.fw4fz4(buttonName,fontSize: 16.sp),
                  const Spacer(),
                  Icon(
                    Icons.arrow_forward,
                    color: AppColors.secondary,
                    size: 25.sp,
                  )
                ],
              )),
        ),
      ],
    );
  }
}
