// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:prabhusteels/core/widgets/status_card.dart';
// import 'package:prabhusteels/core/constants/app_styles.dart';
// import 'package:prabhusteels/core/widgets/rowTexts_common.dart';
// import 'package:prabhusteels/core/widgets/custom_appBar.dart';
// import 'package:prabhusteels/Se/feature/create_order/view/create_order_screen.dart';

// class RsmOpenedLeadScreen extends StatelessWidget {
//   const RsmOpenedLeadScreen({super.key});
//   static const routeName = "/rsmOpenedLeadScreen";
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         children: [
//           CusttomCommonAppBAr(appBArName: "Lead ID: 123467"),
//           Expanded(
//               child: SingleChildScrollView(
//             child: Padding(
//               padding: EdgeInsets.symmetric(
//                   horizontal: AppSpacings.marginWidth,
//                   vertical: AppSpacings.marginHeight),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   AppTexts.heading("Dealer Approval Status", fontSize: 16.sp),
//                   gap2,
//                   StatusCard(clr: AppColors.orange, status: "Pending"),
//                   gap2,
//                   AppTexts.fw4fz4("Employee Details",
//                       fontSize: 12.sp,
//                       color: AppColors.secondary.withOpacity(.7)),
//                   CommonCurvedContentContainer(
//                     children: [
//                       rowTextsCommon("Employee Name ", "John",
//                           leftTextStyle: GoogleFonts.poppins(
//                               fontSize: 12.sp,
//                               fontWeight: FontWeight.w400,
//                               color: AppColors.secondary.withOpacity(.7)),
//                           rightTextStyle: GoogleFonts.poppins(
//                               fontSize: 12.sp,
//                               fontWeight: FontWeight.w400,
//                               color: AppColors.secondary.withOpacity(.7)),
//                           padding: EdgeInsets.only(bottom: 8.h)),
//                       rowTextsCommon("Employee ID", "009897",
//                           leftTextStyle: GoogleFonts.poppins(
//                               fontSize: 12.sp,
//                               fontWeight: FontWeight.w400,
//                               color: AppColors.secondary.withOpacity(.7)),
//                           rightTextStyle: GoogleFonts.poppins(
//                               fontSize: 12.sp,
//                               fontWeight: FontWeight.w400,
//                               color: AppColors.secondary.withOpacity(.7)),
//                           padding: EdgeInsets.only(bottom: 8.h)),
//                       rowTextsCommon("Email", "john@gmail.com",
//                           leftTextStyle: GoogleFonts.poppins(
//                               fontSize: 12.sp,
//                               fontWeight: FontWeight.w400,
//                               color: AppColors.secondary.withOpacity(.7)),
//                           rightTextStyle: GoogleFonts.poppins(
//                               fontSize: 12.sp,
//                               fontWeight: FontWeight.w400,
//                               color: AppColors.secondary.withOpacity(.7)),
//                           padding: EdgeInsets.only(bottom: 8.h)),
//                       rowTextsCommon("Designation", "Area Sales Officer"),
//                     ],
//                   ),
//                   gap2,
//                   CommonCurvedContentContainer(
//                     children: [
//                       rowTextsCommon("Order Type ", " Retail",
//                           leftTextStyle: GoogleFonts.poppins(
//                               fontSize: 12.sp,
//                               fontWeight: FontWeight.w400,
//                               color: AppColors.secondary.withOpacity(.7)),
//                           rightTextStyle: GoogleFonts.poppins(
//                               fontSize: 12.sp,
//                               fontWeight: FontWeight.w400,
//                               color: AppColors.secondary.withOpacity(.7)),
//                           padding: EdgeInsets.only(bottom: 8.h)),
//                       rowTextsCommon("Customer Type", "ACE",
//                           leftTextStyle: GoogleFonts.poppins(
//                               fontSize: 12.sp,
//                               fontWeight: FontWeight.w400,
//                               color: AppColors.secondary.withOpacity(.7)),
//                           rightTextStyle: GoogleFonts.poppins(
//                               fontSize: 12.sp,
//                               fontWeight: FontWeight.w400,
//                               color: AppColors.secondary.withOpacity(.7)),
//                           padding: EdgeInsets.only(bottom: 8.h)),
//                     ],
//                   ),
//                   gap2,
//                   CommonCurvedContentContainer(
//                     children: [
//                       rowTextsCommon("Customer Name", "Rahul",
//                           leftTextStyle: GoogleFonts.poppins(
//                               fontSize: 12.sp,
//                               fontWeight: FontWeight.w400,
//                               color: AppColors.secondary.withOpacity(.7)),
//                           rightTextStyle: GoogleFonts.poppins(
//                               fontSize: 12.sp,
//                               fontWeight: FontWeight.w400,
//                               color: AppColors.secondary.withOpacity(.7)),
//                           padding: EdgeInsets.only(bottom: 8.h)),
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
//                       AppTexts.fw4fz4("Address",
//                           fontSize: 12.sp,
//                           color: AppColors.secondary.withOpacity(.7)),
//                       gap2,
//                       AppTexts.fw4fz4(
//                           "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
//                           fontSize: 12.sp),
//                     ],
//                   ),
//                   gap2,
//                   CommonCurvedContentContainer(
//                     children: [
//                       rowTextsCommon("Dealer Code", "DO123456",
//                           leftTextStyle: GoogleFonts.poppins(
//                               fontSize: 12.sp,
//                               fontWeight: FontWeight.w400,
//                               color: AppColors.secondary.withOpacity(.7)),
//                           rightTextStyle: GoogleFonts.poppins(
//                               fontSize: 12.sp,
//                               fontWeight: FontWeight.w400,
//                               color: AppColors.secondary.withOpacity(.7)),
//                           padding: EdgeInsets.only(bottom: 8.h)),
//                       rowTextsCommon("Dealer Name", "ABC STEELS",
//                           leftTextStyle: GoogleFonts.poppins(
//                               fontSize: 12.sp,
//                               fontWeight: FontWeight.w400,
//                               color: AppColors.secondary.withOpacity(.7)),
//                           rightTextStyle: GoogleFonts.poppins(
//                               fontSize: 12.sp,
//                               fontWeight: FontWeight.w400,
//                               color: AppColors.secondary.withOpacity(.7)),
//                           padding: EdgeInsets.only(bottom: 8.h)),
//                       rowTextsCommon("Email", "abcsteels@gmail.com",
//                           leftTextStyle: GoogleFonts.poppins(
//                               fontSize: 12.sp,
//                               fontWeight: FontWeight.w400,
//                               color: AppColors.secondary.withOpacity(.7)),
//                           rightTextStyle: GoogleFonts.poppins(
//                               fontSize: 12.sp,
//                               fontWeight: FontWeight.w400,
//                               color: AppColors.secondary.withOpacity(.7)),
//                           padding: EdgeInsets.only(bottom: 8.h)),
//                       rowTextsCommon("Phone", "9087654321",
//                           padding: EdgeInsets.zero),
//                     ],
//                   ),
//                   gap2,
//                   CommonCurvedContentContainer(
//                     children: [
//                       rowTextsCommon("Payment Type", "Advance Price",
//                           leftTextStyle: GoogleFonts.poppins(
//                               fontSize: 12.sp,
//                               fontWeight: FontWeight.w400,
//                               color: AppColors.secondary.withOpacity(.7)),
//                           rightTextStyle: GoogleFonts.poppins(
//                               fontSize: 12.sp,
//                               fontWeight: FontWeight.w400,
//                               color: AppColors.secondary.withOpacity(.7)),
//                           padding: EdgeInsets.only(bottom: 8.h)),
//                       rowTextsCommon("Advance Amount", "50,000.00",
//                           leftTextStyle: GoogleFonts.poppins(
//                               fontSize: 12.sp,
//                               fontWeight: FontWeight.w400,
//                               color: AppColors.secondary.withOpacity(.7)),
//                           rightTextStyle: GoogleFonts.poppins(
//                               fontSize: 12.sp,
//                               fontWeight: FontWeight.w400,
//                               color: AppColors.secondary.withOpacity(.7)),
//                           padding: EdgeInsets.only(bottom: 8.h)),
//                       rowTextsCommon("Payment Date", "23/12/2024",
//                           leftTextStyle: GoogleFonts.poppins(
//                               fontSize: 12.sp,
//                               fontWeight: FontWeight.w400,
//                               color: AppColors.secondary.withOpacity(.7)),
//                           rightTextStyle: GoogleFonts.poppins(
//                               fontSize: 12.sp,
//                               fontWeight: FontWeight.w400,
//                               color: AppColors.secondary.withOpacity(.7)),
//                           padding: EdgeInsets.only(bottom: 8.h)),
//                       rowTextsCommon(
//                         "UTR Number",
//                         "110009876443",
//                         leftTextStyle: GoogleFonts.poppins(
//                             fontSize: 12.sp,
//                             fontWeight: FontWeight.w400,
//                             color: AppColors.secondary.withOpacity(.7)),
//                         rightTextStyle: GoogleFonts.poppins(
//                             fontSize: 12.sp,
//                             fontWeight: FontWeight.w400,
//                             color: AppColors.secondary.withOpacity(.7)),
//                         padding: EdgeInsets.zero,
//                       ),
//                     ],
//                   ),
//                   gap2,
//                   AppTexts.heading("Order and Billing Dates", fontSize: 16.sp),
//                   gap2,
//                   AppTexts.fw4fz4(
//                       "Key dates for order placement, billing, and payment reminders at a glance.",
//                       fontSize: 12.sp),
//                   gap2,
//                   rowTextsCommon("Order Date", "23-12-2024",
//                       leftTextStyle: GoogleFonts.poppins(
//                           fontSize: 12.sp,
//                           fontWeight: FontWeight.w400,
//                           color: AppColors.secondary.withOpacity(.7)),
//                       rightTextStyle: GoogleFonts.poppins(
//                           fontSize: 12.sp,
//                           fontWeight: FontWeight.w400,
//                           color: AppColors.secondary.withOpacity(.7)),
//                       padding: EdgeInsets.only(bottom: 8.h)),
//                   rowTextsCommon("Month of Order", "November 2024",
//                       leftTextStyle: GoogleFonts.poppins(
//                           fontSize: 12.sp,
//                           fontWeight: FontWeight.w400,
//                           color: AppColors.secondary.withOpacity(.7)),
//                       rightTextStyle: GoogleFonts.poppins(
//                           fontSize: 12.sp,
//                           fontWeight: FontWeight.w400,
//                           color: AppColors.secondary.withOpacity(.7)),
//                       padding: EdgeInsets.only(bottom: 8.h)),
//                   rowTextsCommon("Expected Billing Date", "23-12-2024",
//                       leftTextStyle: GoogleFonts.poppins(
//                           fontSize: 12.sp,
//                           fontWeight: FontWeight.w400,
//                           color: AppColors.secondary.withOpacity(.7)),
//                       rightTextStyle: GoogleFonts.poppins(
//                           fontSize: 12.sp,
//                           fontWeight: FontWeight.w400,
//                           color: AppColors.secondary.withOpacity(.7)),
//                       padding: EdgeInsets.only(bottom: 8.h)),
//                   rowTextsCommon("Payment Reminder Date", "23-12-2024",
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
//                   CommonCurvedContentContainer(
//                     children: [
//                       rowTextsCommon("Type", "Quantity",
//                           rightTextStyle: GoogleFonts.poppins(
//                               fontSize: 12.sp,
//                               fontWeight: FontWeight.w400,
//                               color: AppColors.secondary.withOpacity(.7)),
//                           padding: EdgeInsets.only(bottom: 8.h)),
//                       rowTextsCommon("8 mm", "25 Ton",
//                           padding: EdgeInsets.only(bottom: 20.h),
//                           rightTextStyle: GoogleFonts.poppins(
//                             fontSize: 14.sp,
//                             fontWeight: FontWeight.w400,
//                             color: AppColors.secondary,
//                           ),
//                           leftTextStyle: GoogleFonts.poppins(
//                               fontSize: 14.sp,
//                               fontWeight: FontWeight.w400,
//                               color: AppColors.secondary)),
//                       rowTextsCommon("Rate", "1,000.00",
//                           leftTextStyle: GoogleFonts.poppins(
//                             fontSize: 13.sp,
//                             fontWeight: FontWeight.w400,
//                             color: AppColors.secondary.withOpacity(.7),
//                           ),
//                           rightTextStyle: GoogleFonts.poppins(
//                               fontSize: 14.sp,
//                               fontWeight: FontWeight.w500,
//                               color: AppColors.secondary)),
//                       rowTextsCommon("Type", "Quantity",
//                           rightTextStyle: GoogleFonts.poppins(
//                               fontSize: 12.sp,
//                               fontWeight: FontWeight.w400,
//                               color: AppColors.secondary.withOpacity(.7)),
//                           padding: EdgeInsets.only(bottom: 8.h)),
//                       rowTextsCommon("8 mm", "25 Ton",
//                           padding: EdgeInsets.only(bottom: 20.h),
//                           rightTextStyle: GoogleFonts.poppins(
//                             fontSize: 14.sp,
//                             fontWeight: FontWeight.w400,
//                             color: AppColors.secondary,
//                           ),
//                           leftTextStyle: GoogleFonts.poppins(
//                               fontSize: 14.sp,
//                               fontWeight: FontWeight.w400,
//                               color: AppColors.secondary)),
//                       rowTextsCommon("Rate", "1,000.00",
//                           leftTextStyle: GoogleFonts.poppins(
//                             fontSize: 13.sp,
//                             fontWeight: FontWeight.w400,
//                             color: AppColors.secondary.withOpacity(.7),
//                           ),
//                           rightTextStyle: GoogleFonts.poppins(
//                               fontSize: 14.sp,
//                               fontWeight: FontWeight.w500,
//                               color: AppColors.secondary)),
//                     ],
//                   ),
//                   gap2,
//                   CommonCurvedContentContainer(
//                     children: [
//                       rowTextsCommon("Total Amount", "45,000.00",
//                           padding: EdgeInsets.zero),
//                     ],
//                   ),
//                   gap2,
//                   gap2,
//                   AppTexts.heading("Additional Information", fontSize: 16.sp),
//                   gap2,
//                   SizedBox(
//                     height: 5.sp,
//                   ),
//                   AppTexts.fw4fz4("Instructions", fontSize: 12.sp),
//                   gap2,
//                   AppTexts.fw4fz4(
//                       "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since",
//                       fontSize: 12.sp),
//                   gap2,
//                   AppTexts.fw4fz4("Comment", fontSize: 12.sp),
//                 ],
//               ),
//             ),
//           ))
//         ],
//       ),
//     );
//   }
// }

// Container tagetAchievemneSec(BuildContext context) {
//   return Container(
//     // height: 190.h,
//     width: MediaQuery.of(context).size.width,
//     decoration: BoxDecoration(
//         gradient: const LinearGradient(
//           colors: [
//             Color(0xFF43C6AC),
//             Color(0xFF87DBAD),
//             Color(0xFFA7E6AD),
//             Color.fromARGB(255, 238, 247, 232),
//             Color(0xFFF8FFAE),
//           ],
//           begin: Alignment.bottomLeft,
//           end: Alignment.bottomRight,
//           // stops: [0.0, 0.3, 0.5,.6, 4.0]
//         ),
//         borderRadius: BorderRadius.circular(8.r)),
//     padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 15.w),
//     child: Column(
//       children: [
//         Row(
//           children: [
//             AppTexts.heading("January", fontSize: 14),
//             SizedBox(
//               width: 5.w,
//             ),
//             Icon(Icons.expand_more)
//           ],
//         ),
//         gap2,
//         Row(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Expanded(
//               flex: 3,
//               child: Column(
//                 children: [
//                   expandedRowWidget("Achievement Percentage", "85%"),
//                   expandedRowWidget("Target", "10,000 Units"),
//                   expandedRowWidget("Achievement", "1,500 Units"),
//                   expandedRowWidget("Remaining Target", "1,500 Units"),
//                 ],
//               ),
//             ),
//           ],
//         )
//       ],
//     ),
//   );
// }

// Widget expandedRowWidget(String text1, String text2) {
//   return Padding(
//     padding: EdgeInsets.only(bottom: 20.h),
//     child: Row(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Expanded(flex: 2, child: AppTexts.fw4fz4(text1, fontSize: 10.sp)),
//         Expanded(
//             flex: 1,
//             child: AppTexts.fw4fz4(text2,
//                 fontSize: 10, fontWeight: FontWeight.w600)),
//       ],
//     ),
//   );
// }
