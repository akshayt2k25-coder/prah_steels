import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/app_button.dart';

class ButtonViewCard extends StatelessWidget {
  final String buttonName;
  final String toptitle;
  final String? subtitle;
  final VoidCallback onTap;
  final IconData? icon;
  const ButtonViewCard(
      {super.key,
      required this.buttonName,
     required this.toptitle,
      required this.onTap,
      this.icon, this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
    
        InkWell(
          onTap: onTap,
          child: Container(
              padding: EdgeInsets.all(15.w),
              decoration: BoxDecoration(
                  color: AppColors.white,
                 
                  borderRadius: BorderRadius.circular(12.r)),
              child: Row(
                children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppTexts.fw4fz4(toptitle,fontSize: 12.sp,color: AppColors.secondaryLightText),
                    AppTexts.fw4fz4(subtitle??"",fontSize: 14.sp,),
                  ],
                ),
                  const Spacer(),
                 AppButton(text: buttonName,height: 25.h,padding:10.w,borderRadius: BorderRadius.circular(AppRadii.small),textStyle:AppTextStyles.appButton.copyWith(fontSize: 14.sp),)
                ],
              )),
        ),
      ],
    );
  }
}
