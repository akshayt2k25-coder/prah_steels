import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';

Widget rowTextsCommon(
  String leftText,
  String rightText, {
  TextStyle? leftTextStyle,
  TextStyle? rightTextStyle,
  EdgeInsetsGeometry? padding,
}) {
  return Padding(
    padding: padding ?? EdgeInsets.only(bottom: 20.h),
    child: Row(
      children: [
        Expanded(
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              leftText,
              style: leftTextStyle ?? AppTextStyles.leftRowTextCommon,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
        Expanded(
          child: Align(
            alignment: Alignment.centerRight,
            child: Text(
              rightText,
              style: rightTextStyle ?? AppTextStyles.rightRowTextCommon,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.right,
            ),
          ),
        ),
      ],
    ),
  );
}

Widget rowthreeline(
  String leftText,
  String centerText,
  String rightText, {
  TextStyle? leftTextStyle,
  TextStyle? centerTextStyle,
  TextStyle? rightTextStyle,
  EdgeInsetsGeometry? padding,
}) {
  return Padding(
    padding: padding ?? EdgeInsets.only(bottom: 20.h),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Left Text
        Flexible(
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              // "sda",
              leftText,
              style: leftTextStyle ?? AppTextStyles.leftRowTextCommon,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.left,
            ),
          ),
        ),
        // Center Text
        Flexible(
          child: Align(
            alignment: Alignment.center,
            child: Text(
              centerText,
              style: centerTextStyle ?? AppTextStyles.centerRowTextCommon,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
          ),
        ),
        // Right Text
        Flexible(
          //    flex: 2,
          child: Align(
            alignment: Alignment.centerRight,
            child: Text(
              rightText,
              style: rightTextStyle ?? AppTextStyles.rightRowTextCommon,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.right,
            ),
          ),
        ),
      ],
    ),
  );
}
