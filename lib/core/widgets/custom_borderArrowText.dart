import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';

class BorderedTextArrowButton extends StatelessWidget {
  final String heading;
  final Function? onTAp;
  final Color? color;
  final Color? bordercolor;
  final Color? textcolor;
  final Color? arrowcolor;
  const BorderedTextArrowButton(
      {super.key,
      required this.heading,
      this.color,
      this.textcolor,
      this.bordercolor,
      this.arrowcolor,
      this.onTAp});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (onTAp != null) {
          onTAp!();
        }
      },
      child: Container(
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
            color: color ?? AppColors.primary,
            border:
                Border.all(color: bordercolor ?? Color(0xffaaaaaab2), width: 1),
            borderRadius: BorderRadius.circular(8.r)),
        child: Row(
          children: [
            AppTexts.fw4fz4(heading, color: textcolor ?? AppColors.secondary),
            Spacer(),
            Icon(
              Icons.arrow_forward_ios,
              color: arrowcolor ?? AppColors.secondary,
              size: 16.sp,
            )
          ],
        ),
      ),
    );
  }
}
