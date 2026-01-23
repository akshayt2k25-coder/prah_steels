import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';

class ChooseCard extends StatelessWidget {
  final String name;
  final Function onTap;
  final Color? clr;
  final bool isSelected;

  const ChooseCard({
    super.key,
    required this.name,
    required this.onTap,
    this.clr,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onTap();
      },
      child: Container(
        height: 55.h,
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
        decoration: BoxDecoration(
          color: AppColors.secondaryThem,
          borderRadius: BorderRadius.circular(12.r),
          border: Border(
            top: BorderSide.none,
            bottom: BorderSide.none,
            left: BorderSide.none,
            right: BorderSide(
              color: isSelected
                  ? clr ?? AppColors.secondaryThem
                  : Colors.transparent,
              width: 5.w,
            ),
          ),
        ),
        child: Align(
          alignment: Alignment.centerLeft,
          child: AppTexts.fw4fz4(
            name,
            fontWeight: FontWeight.w500,
            color: clr ?? AppColors.secondary,
          ),
        ),
      ),
    );
  }
}
