import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';

class Creditnotecard extends StatelessWidget {
  final String Title;
  final String TotalAmount;
  final Color? TotalAmountColor;
  final Color? BorderColor;
  final String? Middletext;
  final String ImagePath;
  final String? TextCount;
  VoidCallback? onTap;

  Creditnotecard({
    required this.Title,
    required this.TotalAmount,
    this.BorderColor,
    this.Middletext,
    this.TotalAmountColor,
    required this.ImagePath,
    this.TextCount,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20.0),
            child: Image.asset(
              ImagePath,
              fit: BoxFit.fill,
            ),
          ),
        ),
        Container(
          width: MediaQuery.of(context).size.width,
          padding: EdgeInsets.symmetric(
              horizontal: AppSpacings.marginWidth,
              vertical: AppSpacings.marginHeight),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15.r),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: "$rupee ",
                              style: TextStyle(
                                  fontSize: 20.sp,
                                  color: AppColors.secondaryLightText),
                            ),
                            TextSpan(
                              text: TotalAmount,
                              style: TextStyle(
                                fontSize: 28.sp,
                                fontWeight: FontWeight.w500,
                                color: TotalAmountColor ?? AppColors.secondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Spacer(),
                      GestureDetector(
                        onTap: onTap, // <-- Call onTap when tapped
                        child: Container(
                          padding: EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            border: Border.all(
                                color: BorderColor ?? AppColors.secondary,
                                width: 1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(Icons.file_download_outlined,
                              size: 24.sp, color: Colors.black),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              gap1,
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  AppTexts.Subtext(
                    TextCount ?? "",
                  ),
                  gap,
                  Row(
                    children: [
                      AppTexts.heading(
                        Title,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        color: TotalAmountColor ?? AppColors.secondary,
                      ),
                      Spacer(),
                    ],
                  ),
                ],
              )
            ],
          ),
        ),
      ],
    );
  }
}
