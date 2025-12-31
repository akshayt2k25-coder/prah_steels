import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';


class RoundCheckbox extends StatelessWidget {
  final String text;
  final bool isSelected;
  final VoidCallback onChanged;

  const RoundCheckbox({
    super.key,
    required this.text,
    required this.isSelected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onChanged,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 22.w,
            height: 22.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color:
                    isSelected ? AppColors.secondaryThem : AppColors.secondary,
                width: 1.w,
              ),
            ),
            child: isSelected
                ? Container(
                    margin: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.secondaryThem,
                    ),
                  )
                : const SizedBox(),
          ),
          SizedBox(width: AppSpacings.small14.w),
          AppTexts.fw4fz4(
            text,
          ),
        ],
      ),
    );
  }
}
