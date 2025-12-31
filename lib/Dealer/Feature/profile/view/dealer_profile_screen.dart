import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/widgets/roun_icon_widget.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/Dealer/feature/profile/controller/dealer_profile_controller.dart';

class DealerProfileScreen extends StatelessWidget {
  DealerProfileScreen({super.key});
  static const routeame = "/dealerProfileScreens";
  late final _controller = Get.find<DealerProfileController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Obx(() {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const CusttomCommonAppBAr(
                appBArName: "My Profile",
              ),
              // Spacer(
              //   flex: 1,
              // ),
              Expanded(
                  child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AppcustomRoundIconWidegt(
                    backgroundColor: AppColors.primary,
                    size: 80,
                    icon: Icons.person_2_outlined,
                    iconColor: AppColors.secondaryThem,
                    onTap: () {},
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  AppTexts.heading(_controller.user.value.name ?? ""),
                  SizedBox(
                    height: 20.h,
                  ),
                ],
              )),

              Padding(
                padding: const EdgeInsets.all(12.0),
                child: Container(
                  // height: 300,
                  width: MediaQuery.of(context).size.width,
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 20.h),
                  decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(8.r)),
                  child: Column(
                    children: [
                      rowTexts("Code", _controller.user.value.dealerCode ?? ""),
                      rowTexts("Phone", _controller.user.value.phone ?? ""),
                      rowTexts("Email", _controller.user.value.email ?? ""),
                      rowTexts(
                        "Address",
                        _controller.user.value.address ?? "",
                      ),
                    ],
                  ),
                ),
              ),
              Spacer(
                flex: 1,
              ),
            ],
          );
        }),
      ),
    );
  }

  Widget rowTexts(String leftText, String rightText) {
    return Padding(
      padding: EdgeInsets.only(bottom: 20.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                leftText,
                style: GoogleFonts.poppins(
                    fontSize: 12.sp,
                    color: AppColors.secondary.withOpacity(.7)),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          Expanded(
            child: Align(
              alignment: Alignment.centerRight,
              child: AppTexts.fw4fz4(rightText, fontSize: 12.sp),
            ),
          ),
        ],
      ),
    );
  }
}
