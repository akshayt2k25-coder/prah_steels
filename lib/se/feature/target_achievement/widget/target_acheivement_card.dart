import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';

class TargetAchievementCard extends StatelessWidget {
  final String title;
  final String month;
  final String year;
  final String targetValue;
  final String achievedValue;
  final bool showTon;

  const TargetAchievementCard({
    super.key,
    required this.title,
    required this.month,
    required this.year,
    required this.targetValue,
    required this.achievedValue,
    this.showTon = false,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16.0),
            child: Image.asset(
              "asset/card.png",
              fit: BoxFit.cover,
            ),
          ),
        ),
        Container(
          width: MediaQuery.of(context).size.width,
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacings.marginWidth,
            vertical: AppSpacings.marginHeight,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15.r),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: Colors.black, width: 1),
                ),
                height: 22,
                width: 90,
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(4.0),
                    child: Text(
                      "$month, $year",
                      style: TextStyle(
                        fontSize: 10.0,
                        color: AppColors.secondary,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              AppTexts.fw4fz4(
                title,
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: AppColors.secondary,
              ),
              const SizedBox(height: 10),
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
                          const SizedBox(width: 5),
                          Image.asset(
                            "asset/Plus.png",
                            width: 10,
                            height: 10,
                          ),
                        ],
                      ),
                      SizedBox(height: 7.h),
                      Row(
                        children: [
                          AppTexts.fw4fz4(
                            targetValue,
                            fontSize: showTon ? 24 : 26,
                            fontWeight: FontWeight.w600,
                          ),
                          if (showTon)
                            AppTexts.fw4fz4(
                              ' TON',
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                        ],
                      ),
                    ],
                  ),
                  const Spacer(),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          AppTexts.fw4fz4(
                            "Achieved",
                            color: AppColors.secondary.withOpacity(.7),
                          ),
                          const SizedBox(width: 5),
                          Image.asset(
                            "asset/Achieved.png",
                            width: 10,
                            height: 10,
                          ),
                        ],
                      ),
                      SizedBox(height: 7.h),
                      Row(
                        children: [
                          AppTexts.fw4fz4(
                            achievedValue,
                            color: AppColors.green,
                            fontSize: showTon ? 24 : 26,
                            fontWeight: FontWeight.w600,
                          ),
                          if (showTon)
                            AppTexts.fw4fz4(
                              ' TON',
                              color: AppColors.green,
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
