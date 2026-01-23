import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';

class RectangularCentericon extends StatelessWidget {
  final String? text;
  final IconData? icon;
  final bool isIcon;
  final Color? backgroundColor;
  final double? width;
  final double? height;
  final double? iconSize;
  final Color? iconColor;
  const RectangularCentericon(
      {super.key,
      this.text,
      this.icon,
      this.isIcon = false,
      this.backgroundColor,
      this.width,
      this.iconColor,
      this.height,
      this.iconSize});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(6),
      padding: EdgeInsets.all(10),
      width: width ?? 40,
      height: height ?? 40,
      decoration: BoxDecoration(
          color: backgroundColor ?? AppColors.white,
          borderRadius: BorderRadius.circular(8.r)),
      child: Center(
        child: isIcon
            ? Icon(
                icon,
                size: iconSize ?? 22.sp,
                color: iconColor ?? AppColors.secondary,
              )
            : AppTexts.fw4fz4(text ?? "", fontSize: iconSize ?? 13.sp),
      ),
    );
  }
}
