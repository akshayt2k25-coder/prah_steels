// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:prabhusteels/core/constants/app_styles.dart';
// import 'package:prabhusteels/core/widgets/app_button.dart';
// import 'package:prabhusteels/core/widgets/curvedbox_greycolor.dart';
// import 'package:prabhusteels/core/widgets/custom_appBar.dart';
// import 'package:prabhusteels/core/widgets/peromance_card.dart';
// import 'package:prabhusteels/core/widgets/rowTexts_common.dart';
// import '../../../../../Dsm/core/widgets/custom_dropdown.dart';

// class RsmDetailedSalesPerfomance extends StatelessWidget {
//   const RsmDetailedSalesPerfomance({super.key});
//   static const routeName = "/rsmDetailedSalesPerfomance";
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           CusttomCommonAppBAr(appBArName: "Don-123456 "),
//           Expanded(
//               child: SingleChildScrollView(
//             child: Padding(
//               padding: EdgeInsets.symmetric(
//                   horizontal: AppSpacings.marginWidth,
//                   vertical: AppSpacings.marginHeight),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   AppTexts.heading("Basic Details", fontSize: 16.sp),
//                   gap2,
//                   CommonCurvedContentContainer(
//                     children: [
//                       rowTextsCommon("Employee Name", "Basil",
//                           leftTextStyle: GoogleFonts.poppins(
//                               fontSize: 12.sp,
//                               fontWeight: FontWeight.w400,
//                               color: AppColors.secondary.withOpacity(.7)),
//                           rightTextStyle: GoogleFonts.poppins(
//                               fontSize: 12.sp,
//                               fontWeight: FontWeight.w400,
//                               color: AppColors.secondary.withOpacity(.7)),
//                           padding: EdgeInsets.only(bottom: 8.h)),
//                       gap2,
//                       rowTextsCommon("Employee ID", "123456",
//                           leftTextStyle: GoogleFonts.poppins(
//                               fontSize: 12.sp,
//                               fontWeight: FontWeight.w400,
//                               color: AppColors.secondary.withOpacity(.7)),
//                           rightTextStyle: GoogleFonts.poppins(
//                               fontSize: 12.sp,
//                               fontWeight: FontWeight.w400,
//                               color: AppColors.secondary.withOpacity(.7)),
//                           padding: EdgeInsets.only(bottom: 8.h)),
//                       gap2,
//                       rowTextsCommon("Phone", "9087654321",
//                           leftTextStyle: GoogleFonts.poppins(
//                               fontSize: 12.sp,
//                               fontWeight: FontWeight.w400,
//                               color: AppColors.secondary.withOpacity(.7)),
//                           rightTextStyle: GoogleFonts.poppins(
//                               fontSize: 12.sp,
//                               fontWeight: FontWeight.w400,
//                               color: AppColors.secondary.withOpacity(.7)),
//                           padding: EdgeInsets.only(bottom: 8.h)),
//                       gap2,
//                       rowTextsCommon("Email", "rahul@gmail.com",
//                           leftTextStyle: GoogleFonts.poppins(
//                               fontSize: 12.sp,
//                               fontWeight: FontWeight.w400,
//                               color: AppColors.secondary.withOpacity(.7)),
//                           rightTextStyle: GoogleFonts.poppins(
//                               fontSize: 12.sp,
//                               fontWeight: FontWeight.w400,
//                               color: AppColors.secondary.withOpacity(.7)),
//                           padding: EdgeInsets.only(bottom: 8.h)),
//                       gap2,
//                       rowTextsCommon("Designation", "District Sales Manager",
//                           leftTextStyle: GoogleFonts.poppins(
//                               fontSize: 12.sp,
//                               fontWeight: FontWeight.w400,
//                               color: AppColors.secondary.withOpacity(.7)),
//                           rightTextStyle: GoogleFonts.poppins(
//                               fontSize: 12.sp,
//                               fontWeight: FontWeight.w400,
//                               color: AppColors.secondary.withOpacity(.7)),
//                           padding: EdgeInsets.only(bottom: 8.h)),
//                       gap2,
//                       rowTextsCommon("Area", "Thrissur",
//                           leftTextStyle: GoogleFonts.poppins(
//                               fontSize: 12.sp,
//                               fontWeight: FontWeight.w400,
//                               color: AppColors.secondary.withOpacity(.7)),
//                           rightTextStyle: GoogleFonts.poppins(
//                               fontSize: 12.sp,
//                               fontWeight: FontWeight.w400,
//                               color: AppColors.secondary.withOpacity(.7)),
//                           padding: EdgeInsets.zero)
//                     ],
//                   ),
//                   gap2,
//                   AppTexts.heading("Target & Achievements"),
//                   // gap2,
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
//                   gap2,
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
//                   gap2,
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
//                   gap2,
//                   rowTextsCommon("Remaining Target", "35 Ton",
//                       leftTextStyle: GoogleFonts.poppins(
//                           fontSize: 12.sp,
//                           fontWeight: FontWeight.w400,
//                           color: AppColors.secondary.withOpacity(.7)),
//                       rightTextStyle: GoogleFonts.poppins(
//                           fontSize: 12.sp,
//                           fontWeight: FontWeight.w400,
//                           color: AppColors.secondary.withOpacity(.7)),
//                       padding: EdgeInsets.only(bottom: 8.h)),
//                   gap2,
//                   Divider(),
//                   gap2,
//                   AppTexts.heading("Perfomances", fontSize: 16.sp),
//                   gap2,
//                   AppTexts.boldMediumHeading("Leads"),
//                   gap2,

//                   Row(
//                     children: [
//                       PerfomanceCard(name: "Total Leads", value: "05"),
//                       Spacer(),
//                       Expanded(
//                         flex: 3,
//                         child: AppButton(
//                           text: "View All Leads",
//                           backgroundColor: AppColors.white,
//                           textStyle: AppTextStyles.appButton
//                               .copyWith(color: AppColors.secondary),
//                         ),
//                       )
//                     ],
//                   ),
//                   gap2,
//                   AppTexts.boldMediumHeading("Orders"),
//                   SizedBox(
//                     height: 10.h,
//                   ),
//                   Row(
//                     children: [
//                       PerfomanceCard(name: "Total Orders", value: "05"),
//                       Spacer(),
//                       Expanded(
//                         flex: 3,
//                         child: AppButton(
//                           text: "View All Orders",
//                           backgroundColor: AppColors.white,
//                           textStyle: AppTextStyles.appButton
//                               .copyWith(color: AppColors.secondary),
//                         ),
//                       )
//                     ],
//                   ),
//                   gap2,
//                   AppTexts.boldMediumHeading("Activities"),
//                   SizedBox(
//                     height: 10.h,
//                   ),
//                   Row(
//                     children: [
//                       PerfomanceCard(name: "Total Activities", value: "05"),
//                       Spacer(),
//                       Expanded(
//                         flex: 3,
//                         child: AppButton(
//                           text: "View All Activities",
//                           backgroundColor: AppColors.white,
//                           textStyle: AppTextStyles.appButton
//                               .copyWith(color: AppColors.secondary),
//                         ),
//                       )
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
