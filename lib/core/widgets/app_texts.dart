import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Text greyContentText(String text, {double? fontSize}) {
  return Text(
    text,
    style: GoogleFonts.poppins(
      color: AppColors.secondary.withOpacity(.75),
        fontSize: fontSize ?? 14.sp,
      fontWeight: FontWeight.w400,
    
    ),
  );
}
