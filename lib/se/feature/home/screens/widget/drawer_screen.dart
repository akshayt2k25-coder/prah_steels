import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/core/widgets/tiles.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/Variables.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/popovermenu.dart';
import 'package:prabhusteels/core/widgets/roun_icon_widget.dart';
import 'package:prabhusteels/Se/feature/profile/view/profile_screen.dart';
import 'package:prabhusteels/Se/feature/se_routes/view/assignedroutes.dart';
import 'package:prabhusteels/Se/feature/profile/view/time_tracker_screen.dart';
import 'package:prabhusteels/Se/feature/activity/view/activity_screen_list.dart';
import 'package:prabhusteels/Se/feature/travel_claim/views/dayend_expense.dart';
import 'package:prabhusteels/Se/feature/activity/controller/actvitycontroller.dart';
import 'package:prabhusteels/common_features/splash/controller/profile_controller.dart';
import 'package:prabhusteels/Aso/features/stock_insight/view/stock_insight_list_screen.dart';

class SeDrawer extends StatelessWidget {
  SeDrawer({super.key});

  final _profileConroller = Get.put(ProfileController());

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(80),
          bottomRight: Radius.circular(40),
        ),
      ),
      child: SafeArea(
        bottom: true,
        child: Column(
          children: [
            Column(
              children: [
                gap2,
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppcustomRoundIconWidegt(
                        size: 40,
                        icon: Icons.arrow_back,
                        onTap: () => Get.back(),
                      ),
                      Obx(() {
                        return Padding(
                          padding: EdgeInsets.symmetric(vertical: 18.h),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade100,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Icon(
                                  Icons.person_outlined,
                                  color: AppColors.secondary,
                                  size: 24.sp,
                                ),
                              ),
                              SizedBox(width: 10.w),
                              Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width: MediaQuery.of(context)
                                            .size
                                            .width /
                                        2.5,
                                    child: Text(
                                      _profileConroller
                                              .user.value.name ??
                                          "",
                                      style: TextStyle(
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.secondary,
                                      ),
                                    ),
                                  ),
                                  gap,
                                  Text(
                                    "Employee ID: ${_profileConroller.user.value.employeeCode ?? ""}",
                                    style: TextStyle(
                                      fontSize: 14.sp,
                                      color: AppColors.secondary,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );
                      }),
                    ],
                  ),
                ),
                    
                /// =========================
                /// MENU ITEMS
                /// =========================
                menuLisTtile("My Profile", onTap: () {
                  Get.toNamed(ProfileScreen.routeName);
                }),
                menuLisTtile("Day End Expense", onTap: () {
                  Get.toNamed(DayendExpense.routeName);
                }),
                menuLisTtile("Attendance", onTap: () {
                  Get.toNamed(TimeTrackerScreen.routeName);
                }),
                if (Variables.chooseType == "SE" ||
                    Variables.chooseType == "ASO")
                  menuLisTtile("Assigned Routes", onTap: () {
                    Get.toNamed(AssignedRoutes.routeName);
                  }),
                menuLisTtile("Activities", onTap: () {
                  if (Get.isRegistered<ActivityController>()) {
                    Get.find<ActivityController>().getActivityList();
                  }
                  Get.toNamed(ActivityScreen.routeName);
                }),
                if (Variables.chooseType != "SE")
                  menuLisTtile("Stock Insights", onTap: () {
                    Get.toNamed(
                      StockInsightListScreen.routeName,
                    );
                  }),
                    
                SizedBox(height: 20.h), // breathing space
              ],
            ),
            Spacer(),
            GestureDetector(
              onTap: () => Logout_popup(),
              child: Container(
                width: double.infinity,
                color: AppColors.secondaryThem,
                padding: const EdgeInsets.all(15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.logout,
                      color: AppColors.white,
                      size: 16.sp,
                    ),
                    SizedBox(width: 10.w),
                    AppTexts.fw4fz4(
                      "Logout",
                      fontSize: 16,
                      color: AppColors.white,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


// class SeDrawer extends StatelessWidget {
//   SeDrawer({super.key});
//   late final _profileConroller = Get.put(ProfileController());
//   @override
//   Widget build(BuildContext context) {
//     return Drawer(
//       backgroundColor: AppColors.white,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.only(
//             topRight: Radius.circular(80), bottomRight: Radius.circular(40)),
//       ),
//       child: SafeArea(
//         bottom: true, // ✅ IMPORTANT
//         child: Column(
//           children: <Widget>[

//             Container(
//               padding: EdgeInsets.symmetric(horizontal: 16.w),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   AppcustomRoundIconWidegt(
//                     size: 40,
//                     icon: Icons.arrow_back,
//                     onTap: () {
//                       Get.back();
//                     },
//                   ),
//                   Obx(() {
//                     return Container(
//                       padding: EdgeInsets.symmetric(vertical: 18.h),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Row(
//                             children: [
//                               Container(
//                                 padding: EdgeInsets.all(8),
//                                 decoration: BoxDecoration(
//                                   color: Colors.grey.shade100,
//                                   borderRadius: BorderRadius.circular(20),
//                                 ),
//                                 child: Icon(
//                                   Icons.person_outlined,
//                                   color: AppColors.secondary,
//                                   size: 24.sp,
//                                 ),
//                               ),
//                               SizedBox(width: 10.w),
//                               Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   SizedBox(
//                                     width:
//                                         MediaQuery.of(context).size.width / 2.5,
//                                     child: Text(
//                                       _profileConroller.user.value.name ?? "",
//                                       style: TextStyle(
//                                         fontSize: 14.sp,
//                                         fontWeight: FontWeight.w500,
//                                         color: AppColors.secondary,
//                                       ),
//                                     ),
//                                   ),
//                                   gap,
//                                   Text(
//                                     "Employee ID: ${_profileConroller.user.value.employeeCode ?? ""}",
//                                     style: TextStyle(
//                                       fontSize: 14.sp,
//                                       color: AppColors.secondary,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                     );
//                   }),
//                   // Obx(() {
//                   //   return CusttomCommonAppBAr(
//                   //     appBArName: _profileConroller.user.value.name ?? "",
//                   //     fontsize: 18.sp,
//                   //     leadingIcon: Icons.person_outlined,
//                   //     subTitle:
//                   //         "Employee ID: ${_profileConroller.user.value.employeeCode ?? ""}",
//                   //     padding: EdgeInsets.symmetric(vertical: 18.h),
//                   //   );
//                   // })
//                 ],
//               ),
//             ),
//             menuLisTtile("My Profile", onTap: () {
//               Get.toNamed(ProfileScreen.routeName);
//             }),
//             menuLisTtile("Day End Expense", onTap: () {
//               Get.toNamed(DayendExpense.routeName);
//             }),
//             menuLisTtile("Attendance", onTap: () {
//               Get.toNamed(TimeTrackerScreen.routeName);
//               // Navigator.push(
//               //     context,
//               //     MaterialPageRoute(
//               //       builder: (context) => TimeTrackerScreen(),
//               //     ));
//             }),
//             if (Variables.chooseType == "SE" ||
//                 Variables.chooseType == "ASO") ...[
//               menuLisTtile("Assigned Routes", onTap: () {
//                 Get.toNamed(AssignedRoutes.routeName);
//               }),
//             ],
//             menuLisTtile(
//               "Activities",
//               onTap: () {
//                 if (Get.isRegistered<ActivityController>()) {
//                   Get.find<ActivityController>().getActivityList();
//                 }

//                 Get.toNamed(ActivityScreen.routeName);
//               },
//             ),
//             if (Variables.chooseType != "SE")
//               menuLisTtile(
//                 "Stock Insights",
//                 onTap: () {
//                   {
//                     Get.toNamed(StockInsightListScreen.routeName);
//                   }
//                 },
//               ),
//             GestureDetector(
//               onTap: () {
//                 Logout_popup();
//               },
//               child: Container(
//                 width: double.infinity,
//                 color: AppColors.secondaryThem,
//                 padding: EdgeInsets.all(15),
//                 child: Center(
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Icon(
//                         Icons.logout,
//                         color: AppColors.white,
//                         size: 16.sp,
//                       ),
//                       SizedBox(
//                         width: 10.w,
//                       ),
//                       AppTexts.fw4fz4("Logout",
//                           fontSize: 16, color: AppColors.white),
//                     ],
//                   ),
//                 ),
//               ),
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }
