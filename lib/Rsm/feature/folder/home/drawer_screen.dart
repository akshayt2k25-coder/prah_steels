// import 'package:flutter/material.dart';
// import 'package:get/get_core/src/get_main.dart';
// import 'package:get/get_navigation/get_navigation.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:prabhusteels/Rsm/feature/unwanted_file/leave_entry/view/leave_entry_main_screen.dart';
// import 'package:prabhusteels/core/constants/app_styles.dart';
// import 'package:prabhusteels/core/widgets/custom_appBar.dart';
// import 'package:prabhusteels/Dsm/feature/unwanted_file/target_achievement/view/target_achievemnt.dart';

// class RsmDrawer extends StatelessWidget {
//   const RsmDrawer({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return Drawer(
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.only(
//             topRight: Radius.circular(80), bottomRight: Radius.circular(40)),
//       ),
//       child: Column(
//         // padding: EdgeInsets.symmetric(vertical: 36),
//         children: <Widget>[
//           SizedBox(
//             height: 40.h,
//           ),
//           Container(
//             color: AppColors.primary,
//             padding: EdgeInsets.symmetric(horizontal: 16.w),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // AppcustomRoundIconWidegt(
//                 //   size: 40,
//                 //   icon: Icons.arrow_back,
//                 //   onTap: () {
//                 //     Get.back();
//                 //   },
//                 // ),
//                 CusttomCommonAppBAr(
//                   appBArName: "Leo",
//                   leadingIcon: Icons.person_outlined,
//                   subTitle: "Employee ID: PR12345",
//                   padding: EdgeInsets.symmetric(vertical: 18.h),
//                 )
//               ],
//             ),
//           ),
//           menuLisTtile("Leave Requests", onTap: () {
//             Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (context) => const RsmLeaveEntryMainScreen(),
//                 ));
//           }),
//           menuLisTtile("Target & Achievement", onTap: () {
//             Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (context) => const DsmTargetAchievementScreen(),
//                 ));
//           }),
//           menuLisTtile("Stock overview", onTap: () {
//             // Get.toNamed(DsmTargetAchievementScreen.routeName);
//           }),
//           Spacer(),
//           Container(
//             width: MediaQuery.of(context).size.width * 0.8,
//             color: AppColors.secondary,
//             padding: EdgeInsets.all(15),
//             child: Center(
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Icon(
//                     Icons.logout,
//                     color: AppColors.white,
//                     size: 16.sp,
//                   ),
//                   SizedBox(
//                     width: 10.w,
//                   ),
//                   AppTexts.fw4fz4("Logout",
//                       fontSize: 16, color: AppColors.white),
//                 ],
//               ),
//             ),
//           )
//         ],
//       ),
//     );
//   }

//   Widget menuLisTtile(String name, {required Function onTap}) {
//     return ListTile(
//       onTap: () {
//         onTap();
//       },
//       title: AppTexts.fw4fz4(name, fontSize: 16),
//     );
//   }
// }
