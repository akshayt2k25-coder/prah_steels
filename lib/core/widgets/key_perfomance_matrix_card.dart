import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';

class KeyPerfomanceMatrixCard extends StatelessWidget {
  final String name;
  final String value;
  final Color valueColor;
  final bool isRupee;
  final Function onTap;
  const KeyPerfomanceMatrixCard(
      {super.key,
      required this.name,
      required this.value,
      this.valueColor = AppColors.secondary,
      this.isRupee = false,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onTap();
      },
      child: Container(
        height: 115.h,
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
            color: AppColors.white, borderRadius: BorderRadius.circular(8.r)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                AppTexts.fw4fz4(name),
                Spacer(),
                Icon(Icons.arrow_forward)
              ],
            ),
            Spacer(),
            AppTexts.fw4fz4(value,
                fontWeight: FontWeight.w600, color: valueColor)
          ],
        ),
      ),
    );
  }
}
