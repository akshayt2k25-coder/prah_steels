import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';

class PerfomanceCard extends StatelessWidget {
  final String name;
  final String value;
  final Color valueColor;
  final double? nameSize;
  final double? valueSize;
  //final bool isRupee;

  const PerfomanceCard({
    super.key,
    required this.name,
    required this.value,
    this.valueColor = AppColors.secondary,
    this.nameSize,
    this.valueSize,
    // this.isRupee = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppTexts.fw4fz4(name,
            fontSize: nameSize ?? 14.sp, color: AppColors.hintTextGrey),
          gap, // Added some space between the row and value
        Text(
          value, // If isRupee is true, prepend ₹
          style: GoogleFonts.poppins(
            fontSize: valueSize ?? 36.sp, // Large font size for the number
            fontWeight: FontWeight.w500, // Bold text
            color: valueColor,
          ),
        ),
      ],
    );
  }
}
