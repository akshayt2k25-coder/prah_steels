import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/Variables.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/core/widgets/roun_icon_widget.dart';
import 'package:prabhusteels/common_features/splash/controller/profile_controller.dart';

class ProfileScreen extends StatelessWidget {
  ProfileScreen({super.key});
  static const routeName = "/profileScreen";
  final _controller = Get.find<ProfileController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        //   bottom: true,
        child: Obx(() {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const CusttomCommonAppBAr(appBArName: "My Profile"),
              gap2,
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AppcustomRoundIconWidegt(
                    backgroundColor: AppColors.primary,
                    size: 80,
                    icon: Icons.person_2_outlined,
                    onTap: () {},
                  ),
                  gap2,
                  AppTexts.heading(_controller.user.value.name ?? ""),
                  gap2,
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 15.h),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Column(
                    children: [
                      if (hasValue(_controller.user.value.employeeCode))
                        rowTexts("Employee ID",
                            _controller.user.value.employeeCode!),
                      if (hasValue(_controller.user.value.email))
                        rowTexts("Email", _controller.user.value.email ?? ""),
                      if (hasValue(_controller.user.value.phone))
                        rowTexts("Phone", _controller.user.value.phone ?? ""),
                      if (hasValue(_controller.user.value.area))
                        rowTexts("Area", _controller.user.value.area ?? ""),
                      if (hasValue(_controller.user.value.designation))
                        rowTexts("Designation",
                            _controller.user.value.designation ?? ""),
                      if (Variables.chooseType != "SM" &&
                          hasValue(_controller.user.value.reportingManagername))
                        rowTexts(
                          "Reporting Manager",
                          _controller.user.value.reportingManagername!,
                        ),
                    ],
                  ),
                ),
              ),
              Spacer(),
            ],
          );
        }),
      ),
    );
  }

  bool hasValue(String? value) {
    return value != null &&
        value.isNotEmpty &&
        value.toLowerCase() != "no data" &&
        value.trim() != "";
  }

  Widget rowTexts(String leftText, String rightText) {
    return Padding(
      padding: EdgeInsets.only(bottom: 20.h),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                leftText,
                style: GoogleFonts.poppins(
                  fontSize: 12.sp,
                  color: AppColors.secondary.withOpacity(.7),
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Align(
              alignment: Alignment.centerRight,
              child: Tooltip(
                message: rightText,
                child: Text(
                  rightText,
                  style: GoogleFonts.poppins(
                    fontSize: 12.sp,
                    color: AppColors.secondary,
                    fontWeight: FontWeight.w500,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.end,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
