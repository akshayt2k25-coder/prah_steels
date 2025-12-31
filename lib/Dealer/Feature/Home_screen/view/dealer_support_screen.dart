import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/curvedbox_greycolor.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/core/widgets/rowTexts_common.dart';
import 'package:prabhusteels/Dealer/feature/Home_screen/controler/dealer_home_controller.dart';

class DealerSupportScreen extends StatelessWidget {
  static const routeName = "/dealerSupport_screen";
  final _profileConroller = Get.put(DealerHomemaincontroller());
  DealerSupportScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            CusttomCommonAppBAr(appBArName: "Support"),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                      vertical: AppSpacings.marginHeight,
                      horizontal: AppSpacings.marginWidth),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Image(
                              image: AssetImage("lib/Se/asset/support.png"),
                              height: 57.h,
                            ),
                            gap2,
                            AppTexts.heading(
                              "Hello, How can we Help You?",
                              fontSize: 16,
                            ),
                            gap2,
                            CommonCurvedContentContainer(
                              backgroundColor: AppColors.primary,
                              children: [
                                rowTextsCommon(
                                  "Area Sales Officer",
                                  _profileConroller.modelSupport.value.name ??
                                      "",
                                  rightTextStyle: GoogleFonts.poppins(
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.secondary,
                                  ),
                                ),
                                rowTextsCommon(
                                  "Phone",
                                  _profileConroller.modelSupport.value.phone ??
                                      "",
                                  rightTextStyle: GoogleFonts.poppins(
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.secondary,
                                  ),
                                  padding: EdgeInsets.zero,
                                ),
                              ],
                            ),
                            gap2,
                            CommonCurvedContentContainer(
                              backgroundColor: AppColors.primary,
                              children: [
                                AppTexts.fw4fz4("Address", fontSize: 12.sp),
                                gap,
                                AppTexts.fw4fz4(
                                  _profileConroller
                                          .modelSupport.value.address ??
                                      "",
                                  fontSize: 12.sp,
                                ),
                                gap2,
                                AppTexts.fw4fz4("Contact", fontSize: 12.sp),
                                AppTexts.fw4fz4(
                                  _profileConroller.modelSupport.value.phone ??
                                      "",
                                  fontSize: 12.sp,
                                  color: Colors.black,
                                ),
                              ],
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
