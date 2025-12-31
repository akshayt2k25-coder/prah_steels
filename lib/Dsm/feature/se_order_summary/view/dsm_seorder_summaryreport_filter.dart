// import 'package:get/get.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:prabhusteels/core/constants/app_styles.dart';
// import 'package:prabhusteels/core/widgets/app_button.dart';

// void OrderoverviwbottomSheet() {
//   Get.bottomSheet(
//     SingleChildScrollView(
//       child: Container(
//         height: 650.h,
//         padding: EdgeInsets.symmetric(
//             horizontal: AppSpacings.marginWidth, vertical: 20.h),
//         decoration: BoxDecoration(
//           color: AppColors.primary,
//           borderRadius: BorderRadius.only(
//             topLeft: Radius.circular(12.r),
//             topRight: Radius.circular(12.r),
//           ),
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Center(
//               child: Text(
//                 "Filters",
//                 style: TextStyle(
//                   fontSize: 20.sp,
//                   fontWeight: FontWeight.bold,
//                   color: AppColors.secondary,
//                 ),
//               ),
//             ),
//             SizedBox(
//               height: 5,
//             ),
//             FilterSection(
//               title: "By Status",
//               buttons: [
//                 FilterButton(
//                   text: "All",
//                   backgroundColor: AppColors.primary,
//                   textStyle: TextStyle(color: AppColors.secondary),
//                 ),
//                 SizedBox(
//                   width: 12,
//                 ),
//                 FilterButton(
//                   text: "Dispatched",
//                   backgroundColor: AppColors.primary,
//                   textStyle: TextStyle(color: AppColors.secondary),
//                 ),
//                 SizedBox(
//                   width: 12,
//                 ),
//                 FilterButton(
//                   text: "Delivered",
//                   backgroundColor: AppColors.primary,
//                   textStyle: TextStyle(color: AppColors.secondary),
//                 ),
//               ],
//             ),
//             FilterSection(
//               title: "By Date",
//               buttons: [
//                 FilterButton(
//                     text: "Today",
//                     backgroundColor: AppColors.primary,
//                     textStyle: TextStyle(color: AppColors.secondary)),
//                 SizedBox(
//                   width: 12,
//                 ),
//                 FilterButton(
//                     text: "Weekly",
//                     backgroundColor: AppColors.primary,
//                     textStyle: TextStyle(color: AppColors.secondary)),
//                 SizedBox(
//                   width: 12,
//                 ),
//                 FilterButton(
//                     text: "Monthy",
//                     backgroundColor: AppColors.primary,
//                     textStyle: TextStyle(color: AppColors.secondary)),
//                 Padding(
//                   padding: const EdgeInsets.fromLTRB(5, 0, 0, 0),
//                   child: Row(children: [
//                     FilterButton(
//                         text: "By Finanncial Year",
//                         backgroundColor: AppColors.primary,
//                         textStyle: TextStyle(color: AppColors.secondary)),
//                     SizedBox(
//                       width: 10,
//                     ),
//                     FilterButtonWithIcon(
//                         text: "Choose Date",
//                         backgroundColor: AppColors.primary,
//                         textStyle: TextStyle(color: AppColors.secondary)),
//                   ]),
//                 ),
//               ],
//             ),
//             FilterSection(
//               title: "By Categories",
//               buttons: [
//                 Expanded(
//                   child: FilterButton(
//                       text: "All",
//                       backgroundColor: AppColors.primary,
//                       textStyle: TextStyle(color: AppColors.secondary)),
//                 ),
//                 SizedBox(
//                   width: 12,
//                 ),
//                 Expanded(
//                   child: FilterButton(
//                       text: "Area Sales Officer",
//                       backgroundColor: AppColors.primary,
//                       textStyle: TextStyle(color: AppColors.secondary)),
//                 ),
//                 SizedBox(
//                   width: 12,
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.all(8.0),
//                   child: FilterButton(
//                       text: "Sales Executive",
//                       backgroundColor: AppColors.primary,
//                       textStyle: TextStyle(color: AppColors.secondary)),
//                 ),
//               ],
//             ),
//             Row(
//               children: [
//                 Expanded(
//                   child: AppButton(
//                     text: "Cancel",
//                     backgroundColor: AppColors.primary,
//                     textStyle: TextStyle(color: AppColors.secondary),
//                   ),
//                 ),
//                 SizedBox(width: 16.w),
//                 Expanded(
//                   child: AppButton(
//                     text: "Apply",
//                     backgroundColor: AppColors.secondary,
//                     textStyle: TextStyle(color: AppColors.primary),
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     ),
//   );
// }
