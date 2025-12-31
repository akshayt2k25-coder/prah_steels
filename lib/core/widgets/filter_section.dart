import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';

class FilterSection extends StatelessWidget {
  final String title;
  final List<Widget> buttons;
  const FilterSection({
    super.key,
    required this.title,
    required this.buttons,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.secondary,
          ),
        ),
        gap1,
        Wrap(
          //  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: buttons,
        ),
        gap1,
      ],
    );
  }
}

class FilterButton extends StatelessWidget {
  final String text;
  final Color? backgroundColor;
  final TextStyle textStyle;
  final Function? onTap;

  const FilterButton({
    super.key,
    required this.text,
    this.onTap,
    this.backgroundColor,
    required this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        if (onTap != null) {
          onTap!();
        }
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor ?? AppColors.primary,
        //side: const BorderSide(
        //   color: Colors.white,
        //   width: 1.0,
        // ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15.0),
        ),
        padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 20.w),
      ),
      child: Text(
        text,
        style: textStyle,
      ),
    );
  }
}

class FilterButtonWithIcon extends StatelessWidget {
  final String text;
  final Color backgroundColor;
  final TextStyle textStyle;
  final Function? onTap;
  const FilterButtonWithIcon({
    super.key,
    required this.text,
    required this.backgroundColor,
    required this.textStyle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 170.w,
      child: ElevatedButton(
        onPressed: () {
          if (onTap != null) {
            onTap!();
          }
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          side: const BorderSide(
            color: Colors.black,
            width: 1.0,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.0),
          ),
          padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 20.w),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              text,
              style: textStyle.copyWith(color: AppColors.secondary),
            ),
            SizedBox(width: 8.w),
            Icon(
              Icons.calendar_today,
              color: AppColors.secondary,
              size: 20.sp,
            ),
          ],
        ),
      ),
    );
  }
}
