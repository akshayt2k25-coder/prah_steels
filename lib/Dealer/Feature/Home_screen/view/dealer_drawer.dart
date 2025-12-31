import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/core/widgets/tiles.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/popovermenu.dart';
import 'package:prabhusteels/core/widgets/roun_icon_widget.dart';
import 'package:prabhusteels/Dealer/feature/Home_screen/view/dealer_support_screen.dart';
import 'package:prabhusteels/Dealer/feature/profile/view/dealer_profile_screen.dart';
import 'package:prabhusteels/Dealer/feature/profile/controller/dealer_profile_controller.dart';

class DealerDrawer extends StatelessWidget {
  DealerDrawer({super.key});
  late final _profileConroller = Get.put(DealerProfileController());
  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
            topRight: Radius.circular(80), bottomRight: Radius.circular(40)),
      ),
      child: Column(
        children: <Widget>[
          SizedBox(
            height: 40.h,
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppcustomRoundIconWidegt(
                  size: 40,
                  icon: Icons.arrow_back,
                  onTap: () {
                    Get.back();
                  },
                ),
                Obx(() {
                  return Container(
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 18.h),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: EdgeInsets.all(
                                    8), 
                                decoration: BoxDecoration(
                                  color:
                                      Colors.grey.shade100, 
                                  borderRadius: BorderRadius.circular(
                                      20), 
                                ),
                                child: Icon(
                                  Icons.person_outlined,
                                  color: AppColors.secondary,
                                  size: 24.sp,
                                ),
                              ),
                              SizedBox(width: 10.w),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width:
                                        MediaQuery.of(context).size.width / 1.9,
                                    child: Text(
                                      _profileConroller.user.value.name ?? "",
                                      style: TextStyle(
                                        fontSize: 18.sp,
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.secondary,
                                      ),
                                    ),
                                  ),
                                  gap,
                                  Text(
                                    "${_profileConroller.user.value.dealerCode ?? ""}",
                                    style: TextStyle(
                                      fontSize: 14.sp,
                                      color: AppColors.secondary,
                                    ),
                                  ),
                                ],
                              )
                            ],
                          )
                          // CusttomCommonAppBAr(
                          //   appBArName: _profileConroller.user.value.name ?? "",
                          //   leadingIcon: Icons.person_outlined,
                          //   subTitle:
                          //       "${_profileConroller.user.value.dealerCode ?? ""}",
                          //   padding: EdgeInsets.symmetric(vertical: 18.h),
                          // ),
                        ],
                      ),
                    ),
                  );
                })
              ],
            ),
          ),
          menuLisTtile("My Profile", onTap: () {
            Get.to(DealerProfileScreen());
          }),
          menuLisTtile("Support", onTap: () {
            Get.toNamed(DealerSupportScreen.routeName);
          }),
          Spacer(),
          GestureDetector(
            onTap: () {
              Logout_popup();
            },
            child: Container(
              width: MediaQuery.of(context).size.width * 0.8,
              color: AppColors.secondaryThem,
              padding: EdgeInsets.all(15),
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.logout,
                      color: AppColors.white,
                      size: 16.sp,
                    ),
                    SizedBox(
                      width: 10.w,
                    ),
                    AppTexts.fw4fz4("Logout",
                        fontSize: 16, color: AppColors.white),
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
