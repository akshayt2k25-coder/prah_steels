import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';

class TargetCard extends StatelessWidget {
  final String title;
  final bool? targetsign;
  final String targetValue;
  final bool? acheivedign;
  final String achievedValue;
  final Color? BorderColor;
  final String imagePath;
  VoidCallback? onTap;

  TargetCard({
    required this.title,
    this.targetsign,
    required this.targetValue,
    this.acheivedign,
    required this.achievedValue,
    this.BorderColor,
    required this.imagePath,
    this.onTap, // ✅ Moved from comma to here
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10.0),
            child: Image.asset(
              imagePath,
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
                      AppTexts.fw4fz4(
                        title,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: AppColors.secondary,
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
                              size: 24.sp, color: AppColors.black),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              gap1,
              Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          AppTexts.fw4fz4(
                            "Target",
                            color: AppColors.secondary.withOpacity(.7),
                          ),
                          SizedBox(width: 5),
                          Image.asset(
                            "asset/Plus.png",
                            width: 10,
                            height: 10,
                          ),
                        ],
                      ),
                      gap,
                      targetsign == true
                          ? RichText(
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: targetValue,
                                    style: TextStyle(
                                      fontSize: 22.sp,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.secondary,
                                    ),
                                  ),
                                  TextSpan(
                                    text: "TON",
                                    style: TextStyle(
                                      fontSize: 15.sp,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.secondary,
                                    ),
                                  ),
                                ],
                              ),
                            )
                          : AppTexts.fw4fz4(
                              targetValue,
                              fontSize: 22.sp,
                              fontWeight: FontWeight.w600,
                            ),
                    ],
                  ),
                  Spacer(),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Row(
                        children: [
                          AppTexts.fw4fz4(
                            "Achieved",
                            color: AppColors.secondary.withOpacity(.7),
                          ),
                          SizedBox(width: 5),
                          Image.asset(
                            "asset/Achieved.png",
                            color: AppColors.secondary,
                            width: 10,
                            height: 10,
                          ),
                        ],
                      ),
                     gap1,
                      acheivedign == true
                          ? RichText(
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: targetValue,
                                    style: TextStyle(
                                      fontSize: 22.sp,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.secondary,
                                    ),
                                  ),
                                  TextSpan(
                                    text: "TON",
                                    style: TextStyle(
                                      fontSize: 15.sp,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.secondary,
                                    ),
                                  ),
                                ],
                              ),
                            )
                          : AppTexts.fw4fz4(
                              achievedValue,
                              color: AppColors.secondary,
                              fontSize: 22,
                              fontWeight: FontWeight.w600,
                            ),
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
