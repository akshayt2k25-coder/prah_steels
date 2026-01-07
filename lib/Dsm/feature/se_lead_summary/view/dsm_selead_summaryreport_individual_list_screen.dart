import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';

class DsmseleadsummarydetailedscreenListscreen extends StatelessWidget {
  final String name;
  final String type;
  final String date;
  final String location;

  final Function? onTap;
  const DsmseleadsummarydetailedscreenListscreen(
      {super.key,
      this.onTap,
      required this.name,
      required this.type,
      required this.date,
      required this.location});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (onTap != null) {
          onTap!();
        }
      },
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: AppTexts.fw4fz4(
                  name,
                  maxlines: 2,
                  overflow: true
                 
                ),
              ),
              SizedBox(width: 10,),
              AppTexts.fw4fz4(
                date,
              ),
            ],
          ),
          SizedBox(
            height: 10.h,
          ),
          Row(
            children: [
              AppTexts.Subheading(type,
                  color: AppColors.secondary.withOpacity(.7)),
              Spacer(),
              AppTexts.fw4fz4(location,
                  color: AppColors.secondary.withOpacity(.7)),
            ],
          ),
          Divider(
            thickness: 1,
          )
        ],
      ),
    );
  }
}
