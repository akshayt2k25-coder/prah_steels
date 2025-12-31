// import 'package:get/get.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:prabhusteels/core/constants/app_styles.dart';
// import 'package:prabhusteels/core/widgets/app_button.dart';

// void StockinsightbottomSheet() {
//   Get.bottomSheet(
//     SingleChildScrollView(
//       child: Container(
//         height: 450.h,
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
//                     text: "All",
//                     backgroundColor: AppColors.primary,
//                     textStyle: TextStyle(color: AppColors.secondary)),
//                 SizedBox(
//                   width: 12,
//                 ),
//                 FilterButton(
//                     text: "In Stock",
//                     backgroundColor: AppColors.primary,
//                     textStyle: TextStyle(color: AppColors.secondary)),
//                 SizedBox(
//                   width: 12,
//                 ),
//                 FilterButton(
//                     text: "Low Stock",
//                     backgroundColor: AppColors.primary,
//                     textStyle: TextStyle(color: AppColors.secondary)),
//                 Padding(
//                   padding: const EdgeInsets.fromLTRB(0, 8, 0, 0),
//                   child: Row(children: [
//                     FilterButton(
//                         text: "Out of Stock",
//                         backgroundColor: AppColors.primary,
//                         textStyle: TextStyle(color: AppColors.secondary)),
//                   ]),
//                 ),
//               ],
//             ),
//             Spacer(),
//             FilterSection(
//               title: "Products",
//               buttons: [
//                 FilterButton(
//                     text: "All",
//                     backgroundColor: AppColors.primary,
//                     textStyle: TextStyle(color: AppColors.secondary)),
//                 SizedBox(
//                   width: 12,
//                 ),
//                 FilterButton(
//                     text: "TATA Tiscon",
//                     backgroundColor: AppColors.primary,
//                     textStyle: TextStyle(color: AppColors.secondary)),
//               ],
//             ),
//             Spacer(),
//             FilterSection(
//               title: "By Type",
//               buttons: [
//                 FilterButton(
//                     text: "All",
//                     backgroundColor: AppColors.primary,
//                     textStyle: TextStyle(color: AppColors.secondary)),
//                 SizedBox(
//                   width: 5,
//                 ),
//                 FilterButton(
//                     text: "6 mm",
//                     backgroundColor: AppColors.primary,
//                     textStyle: TextStyle(color: AppColors.secondary)),
//                 SizedBox(
//                   width: 5,
//                 ),
//                 FilterButton(
//                     text: "8 mm",
//                     backgroundColor: AppColors.primary,
//                     textStyle: TextStyle(color: AppColors.secondary)),
//                 SizedBox(
//                   width: 5,
//                 ),
//                 FilterButton(
//                     text: "12 mm",
//                     backgroundColor: AppColors.primary,
//                     textStyle: TextStyle(color: AppColors.secondary)),

//                 Padding(
//                   padding: const EdgeInsets.fromLTRB(0, 8, 0, 0),
//                   child: Row(children: [
//                     FilterButton(
//                         text: "16 mm",
//                         backgroundColor: AppColors.primary,
//                         textStyle: TextStyle(color: AppColors.secondary)),
//                   ]),
//                 ),
//               ],
//             ),
//             Spacer(),
//             Row(
//               children: [
//                 Expanded(
//                   child: AppButton(
//                     height: 45.h,
//                     text: "Cancel",
//                     backgroundColor: AppColors.primary,
//                     textStyle: TextStyle(color: AppColors.secondary),
//                   ),
//                 ),
//                 SizedBox(width: 16.w),
//                 Expanded(
//                   child: AppButton(
//                     height: 45.h,
//                     text: "Apply",
//                     backgroundColor: AppColors.secondaryThem,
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

// class FilterSection extends StatelessWidget {
//   final String title;
//   final List<Widget> buttons;
//   const FilterSection({
//     super.key,
//     required this.title,
//     required this.buttons,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           title,
//           style: TextStyle(
//             fontSize: 16.sp,
//             fontWeight: FontWeight.w700,
//             color: AppColors.secondary,
//           ),
//         ),
//        gap1,
//         Wrap(
//           //  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//           children: buttons,
//         ),
//      gap1,
//       ],
//     );
//   }
// }

// class FilterButton extends StatelessWidget {
//   final String text;
//   final Color backgroundColor;
//   final TextStyle textStyle;

//   const FilterButton({
//     super.key,
//     required this.text,
//     required this.backgroundColor,
//     required this.textStyle,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return ElevatedButton(
//       onPressed: () {},
//       style: ElevatedButton.styleFrom(
//         backgroundColor: AppColors.primary,
//         side: BorderSide(
//           color: Colors.black,
//           width: 1.0,
//         ),
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(12.0),
//         ),
//         padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 20.w),
//       ),
//       child: Text(
//         text,
//         style: textStyle.copyWith(color: AppColors.secondary),
//       ),
//     );
//   }
// }

// class FilterButtonWithIcon extends StatelessWidget {
//   final String text;
//   final Color backgroundColor;
//   final TextStyle textStyle;
//   const FilterButtonWithIcon({
//     super.key,
//     required this.text,
//     required this.backgroundColor,
//     required this.textStyle,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       width: 170.w,
//       child: ElevatedButton(
//         onPressed: () {},
//         style: ElevatedButton.styleFrom(
//           backgroundColor: AppColors.primary,
//           side: BorderSide(
//             color: Colors.black,
//             width: 1.0,
//           ),
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(12.0),
//           ),
//           padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 20.w),
//         ),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.start,
//           children: [
//             Text(
//               text,
//               style: textStyle.copyWith(color: AppColors.secondary),
//             ),
//             SizedBox(width: 8.w),
//             Icon(
//               Icons.calendar_today,
//               color: AppColors.secondary,
//               size: 20.sp,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
