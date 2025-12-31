// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:prabhusteels/core/widgets/curvedbox_greycolor.dart';
// import 'package:prabhusteels/core/constants/app_styles.dart';
// import 'package:prabhusteels/core/widgets/rowTexts_common.dart';
// import 'package:prabhusteels/core/widgets/custom_appBar.dart';
// import 'package:prabhusteels/Dsm/core/widgets/custom_dropdown.dart';
// import 'package:prabhusteels/Dsm/constants_dsm/widget/app_button.dart';

// class DsmDetailedSalesPerfomance extends StatelessWidget {
//   const DsmDetailedSalesPerfomance({super.key});
//   static const routeName = "/dsmDetailedsalesperfomanceScreen";
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         children: [
//           const CusttomCommonAppBAr(appBArName: " Basil -12345"),
//           Expanded(
//               child: SingleChildScrollView(
//             child: Padding(
//               padding: EdgeInsets.symmetric(
//                   horizontal: AppSpacings.marginWidth,
//                   vertical: AppSpacings.marginHeight),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   AppTexts.heading(" Basic Details ", fontSize: 16.sp),
//                   CommonCurvedContentContainer(
//                     backgroundColor: AppColors.hintTextGrey,
//                     children: [
//                       rowTextsCommon(" Employee Name ", "Basil",
//                       ),
//                       rowTextsCommon(" Employee ID ", "123456"),
//                       rowTextsCommon(" Phone ", "9087654321"),
//                       rowTextsCommon(" Email ", "9087654321"),
//                       rowTextsCommon(" Designation ", "Sales Executive"),
//                       rowTextsCommon(" Area ", "Thrissur"),
//                     ],
//                   ),
//                   gap2,
//                   AppTexts.heading("Target & Achievements", fontSize: 16.sp),
//                   Expanded(
//                       child: SingleChildScrollView(
//                     child: Padding(
//                       padding: EdgeInsets.symmetric(
//                           horizontal: AppSpacings.marginWidth,
//                           vertical: AppSpacings.marginHeight),
//                       child: Column(
//                         children: [
//                           CustomDropDownWidget<String>(
//                             title: "",
//                             suffixIconData: Icons.keyboard_arrow_down,
//                             getItemTAble: (ak) => ak,
//                             hintText: "January",
//                             onSuffixIcon: () {},
//                             onChanged: (va) {},
//                             itemList: const ["January", "February", "March"],
//                             selectedItem: "",
//                           ),
//                           gap2,
//                           rowTextsCommon("Achievement Percentage", "85%"),
//                           rowTextsCommon("Target", "50 Ton"),
//                           rowTextsCommon("Achievement", "35 Ton"),
//                           rowTextsCommon("Remaining Target", "35 Ton"),
//                         ],
//                       ),
//                     ),
//                   )),
//                   Divider(),
//                   gap2,
//                   AppTexts.heading("Performances", fontSize: 16.sp),
//                   gap2,
//                   AppTexts.heading("Leads", fontSize: 16.sp),
//                   Column(
//                     children: [
//                       Row(
//                         children: [
//                           AppTexts.heading("Leads", fontSize: 16.sp),
//                           Column(
//                             children: [
//                               AppTexts.fw4fz4("Total leads", fontSize: 15.sp),
//                               gap2,
//                               AppTexts.heading("05", fontSize: 18.sp),
//                             ],
//                           ),
//                           Spacer(),
//                           AppButton(
//                             text: " View All Leads",
//                             backgroundColor: AppColors.primary,
//                             onPressed: () {
//                               // Get.toNamed(DsmPreviewOrderScreen.routeName);
//                             },
//                           ),
//                         ],
//                       ),
//                       Row(
//                         children: [
//                           AppTexts.heading("Orders", fontSize: 16.sp),
//                           Column(
//                             children: [
//                               AppTexts.fw4fz4("Total orders", fontSize: 15.sp),
//                               gap2,
//                               AppTexts.heading("05", fontSize: 18.sp),
//                             ],
//                           ),
//                           Spacer(),
//                           AppButton(
//                             text: " View All Leads",
//                             backgroundColor: AppColors.primary,
//                             onPressed: () {
//                               // Get.toNamed(DsmPreviewOrderScreen.routeName);
//                             },
//                           ),
//                         ],
//                       ),
//                       Row(
//                         children: [
//                           AppTexts.heading("Activities", fontSize: 16.sp),
//                           Column(
//                             children: [
//                               AppTexts.fw4fz4("Total Activities",
//                                   fontSize: 15.sp),
//                               gap2,
//                               AppTexts.heading("05", fontSize: 18.sp),
//                             ],
//                           ),
//                           Spacer(),
//                           AppButton(
//                             text: " View All Leads",
//                             backgroundColor: AppColors.primary,
//                             onPressed: () {
//                               // Get.toNamed(DsmPreviewOrderScreen.routeName);
//                             },
//                           ),
//                         ],
//                       ),
//                     ],
//                   )
//                 ],
//               ),
//             ),
//           ))
//         ],
//       ),
//     );
//   }
// }
