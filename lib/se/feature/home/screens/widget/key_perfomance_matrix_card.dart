import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';

class KeyPerfomanceMatrixCard extends StatelessWidget {
  final String name;
  final String value;
  final Color valueColor;
  final Color? backgroundClr;
  final bool isRupee;
  final Function onTap;
  final double height;
  const KeyPerfomanceMatrixCard(
      {super.key,
      required this.name,
      required this.value,
      this.height = 115,
      this.valueColor = AppColors.secondary,
      this.isRupee = false,
      required this.onTap,
      this.backgroundClr});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onTap();
      },
      child: Container(
        height: height.h,
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
            color: backgroundClr, borderRadius: BorderRadius.circular(8.r)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppTexts.fw4fz4(name),
            // if (value.isNotEmpty)
            Spacer(),
            Row(
              children: [
                // AppTexts.fw4fz4(value,
                //     fontWeight: FontWeight.w600, color: valueColor),
                 Spacer(),
                Icon(Icons.arrow_forward)
              ],
            )
          ],
        ),
      ),
    );
  }
}
