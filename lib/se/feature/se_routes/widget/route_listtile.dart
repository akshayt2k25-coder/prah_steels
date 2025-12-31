import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';

class RouteListTile extends StatelessWidget {
  final String name;
  final String subname;
  final String status;
  final bool? isChecked;
  final bool isCheckedBox;
  final bool isTrailing;
  final Function? leadingIconPress;
  final ValueChanged<bool?>? onChecked;

  const RouteListTile({
    Key? key,
    required this.name,
    required this.subname,
    this.isCheckedBox = false,
    required this.status,
    this.isTrailing = true,
    this.isChecked,
    required this.onChecked,
    this.leadingIconPress,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: isCheckedBox
          ? Container(
              width: 24.w, // Set a minimal width to remove extra padding
              child: Checkbox(
                activeColor: AppColors.secondaryThem,
                value: isChecked,
                onChanged: onChecked,
              ),
            )
          : null,
      title: AppTexts.fw4fz4(name),
      subtitle: AppTexts.fw4fz4(subname,
          fontSize: 12.sp, color: AppColors.secondaryLightText),
      trailing: isTrailing
          ? SizedBox(
              width: 125.w,
              height: 40.h,
              child: ElevatedButton(
                onPressed: () {
                  if (leadingIconPress != null) {
                    leadingIconPress!();
                  }
                  ;
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      status == "Completed" ? Colors.green : Colors.white,
                  side: status == "Completed"
                      ? BorderSide.none
                      : BorderSide(color: Colors.grey),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
                child: AppTexts.fw4fz4(
                  status,
                  color: status == "Completed" ? Colors.white : Colors.black,
                ),
              ),
            )
          : null,
    );
  }
}
