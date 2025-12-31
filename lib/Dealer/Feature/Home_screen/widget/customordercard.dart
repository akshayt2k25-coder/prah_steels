
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';

class CustomOrdersCard extends StatelessWidget {
  final String orderName;
  final String imagePath;
  final Color color;
  final VoidCallback? onTap;
  final double height;
  final bool isShadow;
  // final IconData? leadingIcon;

  const CustomOrdersCard({
    super.key,
    required this.orderName,
    required this.imagePath,
    required this.color,
    this.height = 111,
    this.isShadow = true,
    //this.leadingIcon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    double imageHeight = height * 0.3; // 30% of total height
    double gap2Height = height * 0.1; // 10% of total height for spacing

    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: height.h,
        width: MediaQuery.of(context).size.width,
        padding: EdgeInsets.symmetric(vertical: 15, horizontal: 16.w),
        decoration: BoxDecoration(
          color: isShadow ? null : color,
          boxShadow: isShadow
              ? [
                  BoxShadow(
                    color: color.withOpacity(0.1),
                    spreadRadius: 0,
                    blurRadius: 1,
                  )
                ]
              : [],
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(
              imagePath,
              height: imageHeight, // Dynamically adjust image height
            ),
            SizedBox(height: gap2Height.h), // Dynamic gap2
            SizedBox(
              width: MediaQuery.of(context).size.width / 2.7,
              child: AppTexts.fw4fz4(orderName, overflow: true),
            ),
          ],
        ),
      ),
    );
  }
}