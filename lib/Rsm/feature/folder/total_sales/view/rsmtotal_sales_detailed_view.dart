// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:prabhusteels/core/widgets/app_button.dart';
// import 'package:prabhusteels/core/widgets/curvedbox_greycolor.dart';
// import 'package:prabhusteels/core/widgets/custom_appBar.dart';
// import 'package:prabhusteels/core/widgets/custom_dropdown.dart';
// import 'package:prabhusteels/core/widgets/custom_reusable_listview_seperator.dart';
// import 'package:prabhusteels/core/widgets/rowTexts_common.dart';
// import 'package:prabhusteels/Dealer/constants/app_styles.dart';
// import 'package:prabhusteels/Se/feature/all_orders/view/all_orders_list_tile.dart';

// class RsmTotaleSalesDetailedView extends StatelessWidget {
//   RsmTotaleSalesDetailedView({super.key});
//   static const routeName = "/RsmtotaleSalesDetailedView";
//   List<Map<dynamic, String>> values = [
//     {
//       "id": "OD12345",
//       "invoiceId": "INV1234567",
//       "date": "12-Nov-2024",
//       "name": "ABC STEELS",
//       "prize": "10,000.00"
//     },
//     {
//       "id": "OD12345",
//       "invoiceId": "INV1234567",
//       "date": "12-Nov-2024",
//       "name": "ABC STEELS",
//       "prize": "10,000.00"
//     },
//     {
//       "id": "OD12345",
//       "invoiceId": "INV1234567",
//       "date": "12-Nov-2024",
//       "name": "ABC STEELS",
//       "prize": "10,000.00"
//     }
//   ];
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         children: [
//           CusttomCommonAppBAr(appBArName: "Deepak - 12345"),
//           Expanded(
//               child: SingleChildScrollView(
//             child: Padding(
//               padding: EdgeInsets.symmetric(
//                   horizontal: AppSpacings.marginWidth,
//                   vertical: AppSpacings.marginHeight),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     children: [
//                       AppTexts.semiboldMediumHeading("Total Sales Amount"),
//                       Spacer(),
//                       AppButton(
//                           text: "Filter",
//                           backgroundColor: AppColors.primary,
//                           textStyle: AppTextStyles.appButton.copyWith(
//                             color: AppColors.secondary,
//                           ),
//                           height: 20)
//                     ],
//                   ),
//                   gap2,
//                   AppTexts.heading("$rupee 78,000.00", fontSize: 34.5.sp),
//                   gap2,
//                   AppTexts.heading("Employee Details", fontSize: 16.sp),
//                   gap2,
//                   CommonCurvedContentContainer(children: [
//                     rowTextsCommon("Employee Name", "DEV",
//                         leftTextStyle: GoogleFonts.poppins(
//                             fontSize: 12.sp,
//                             fontWeight: FontWeight.w400,
//                             color: AppColors.secondary.withOpacity(.7)),
//                         rightTextStyle: GoogleFonts.poppins(
//                             fontSize: 12.sp,
//                             fontWeight: FontWeight.w400,
//                             color: AppColors.secondary.withOpacity(.7)),
//                         padding: EdgeInsets.only(bottom: 8.h)),
//                     rowTextsCommon("Employee ID", "1234067",
//                         leftTextStyle: GoogleFonts.poppins(
//                             fontSize: 12.sp,
//                             fontWeight: FontWeight.w400,
//                             color: AppColors.secondary.withOpacity(.7)),
//                         rightTextStyle: GoogleFonts.poppins(
//                             fontSize: 12.sp,
//                             fontWeight: FontWeight.w400,
//                             color: AppColors.secondary.withOpacity(.7)),
//                         padding: EdgeInsets.only(bottom: 8.h)),
//                     rowTextsCommon("Designation", "Area Sales Officer",
//                         leftTextStyle: GoogleFonts.poppins(
//                             fontSize: 12.sp,
//                             fontWeight: FontWeight.w400,
//                             color: AppColors.secondary.withOpacity(.7)),
//                         rightTextStyle: GoogleFonts.poppins(
//                             fontSize: 12.sp,
//                             fontWeight: FontWeight.w400,
//                             color: AppColors.secondary.withOpacity(.7)),
//                         padding: EdgeInsets.only(bottom: 8.h)),
                  
//                   ]),
//                   gap2,
//                   AppTexts.heading("All Orders", fontSize: 16.sp),
//                   gap2,
//                   ReusableListViewBuilder(
//                       physics: ScrollPhysics(),
//                       itemList: values,
//                       itemBuilder: (context, index) => Listallorderscard(
//                             status: "Pending",
//                             onTap: () {},
//                           )),
//                   gap2,
//                   AppButton(
//                     text: "View all Previous Orders",
//                     backgroundColor: AppColors.primary,
//                     height: 30,
//                     textStyle: AppTextStyles.appButton
//                         .copyWith(color: AppColors.secondary),
//                   ),
//                   gap2,
//                   AppTexts.heading("Target & Achievements", fontSize: 16.sp),
//                   CustomDropDownWidget<String>(
//                     title: "",
//                     suffixIconData: Icons.keyboard_arrow_down,
//                     getItemTAble: (ak) => ak,
//                     hintText: "January",
//                     onSuffixIcon: () {},
//                     onChanged: (va) {},
//                     itemList: const ["January", "February", "March"],
//                     selectedItem: "",
//                   ),
//                   gap2,
//                   rowTextsCommon("Achievement Percentage", "85%",
//                       leftTextStyle: GoogleFonts.poppins(
//                           fontSize: 12.sp,
//                           fontWeight: FontWeight.w400,
//                           color: AppColors.secondary.withOpacity(.7)),
//                       rightTextStyle: GoogleFonts.poppins(
//                           fontSize: 12.sp,
//                           fontWeight: FontWeight.w400,
//                           color: AppColors.secondary.withOpacity(.7)),
//                       padding: EdgeInsets.only(bottom: 8.h)),
//                   rowTextsCommon("Target", "50 Ton",
//                       leftTextStyle: GoogleFonts.poppins(
//                           fontSize: 12.sp,
//                           fontWeight: FontWeight.w400,
//                           color: AppColors.secondary.withOpacity(.7)),
//                       rightTextStyle: GoogleFonts.poppins(
//                           fontSize: 12.sp,
//                           fontWeight: FontWeight.w400,
//                           color: AppColors.secondary.withOpacity(.7)),
//                       padding: EdgeInsets.only(bottom: 8.h)),
//                   rowTextsCommon("Achievement", "35 Ton",
//                       leftTextStyle: GoogleFonts.poppins(
//                           fontSize: 12.sp,
//                           fontWeight: FontWeight.w400,
//                           color: AppColors.secondary.withOpacity(.7)),
//                       rightTextStyle: GoogleFonts.poppins(
//                           fontSize: 12.sp,
//                           fontWeight: FontWeight.w400,
//                           color: AppColors.secondary.withOpacity(.7)),
//                       padding: EdgeInsets.only(bottom: 8.h)),
//                   rowTextsCommon("Remaining Target", "35 Ton",
//                       leftTextStyle: GoogleFonts.poppins(
//                           fontSize: 12.sp,
//                           fontWeight: FontWeight.w400,
//                           color: AppColors.secondary.withOpacity(.7)),
//                       rightTextStyle: GoogleFonts.poppins(
//                           fontSize: 12.sp,
//                           fontWeight: FontWeight.w400,
//                           color: AppColors.secondary.withOpacity(.7)),
//                       padding: EdgeInsets.zero),
//                   gap2,
//                 ],
//               ),
//             ),
//           ))
//         ],
//       ),
//     );
//   }
// }
