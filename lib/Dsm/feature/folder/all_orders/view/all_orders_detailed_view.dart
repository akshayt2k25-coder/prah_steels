// import 'package:get/get.dart';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:prabhusteels/core/widgets/status_card.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:prabhusteels/core/widgets/custom_appBar.dart';
// import 'package:prabhusteels/core/constants/app_styles.dart';
// import 'package:prabhusteels/core/widgets/rowTexts_common.dart';
// import 'package:prabhusteels/core/widgets/curvedbox_greycolor.dart';
// import 'package:prabhusteels/core/widgets/custom_borderArrowText.dart';
// import 'package:prabhusteels/Dsm/feature/unwanted_file/all_orders/view/track_order.dart';

// class DsmAllOrdersDetailedViewScreen extends StatelessWidget {
//   const DsmAllOrdersDetailedViewScreen({super.key});
//   static const routeName = "/dsmallOrdersDetailedViewScreen";
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         children: [
//           CusttomCommonAppBAr(appBArName: "OD12345"),
//           Expanded(
//               child: SingleChildScrollView(
//             child: Padding(
//               padding: EdgeInsets.symmetric(
//                   horizontal: AppSpacings.marginWidth,
//                   vertical: AppSpacings.marginHeight),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   StatusCard(clr: AppColors.orange, status: "Pending"),
//                   gap2,
//                   // AppTexts.heading("Employee Details", fontSize: 16.sp),
//                   // gap2,
//                   // CommonCurvedContentContainer(
//                   //   children: [
//                   //     rowTextsCommon("Employee name", "John),
//                   //     rowTextsCommon("Employee ID", "1234067"),
//                   // rowTextsCommon("Designation", "Area  Sales Officer,
//                   //         padding: EdgeInsets.zero),
//                   //   ],
//                   // ),
//                   // gap2,
//                   Padding(
//                     padding: const EdgeInsets.all(8.0),
//                     child: BorderedTextArrowButton(
//                       heading: "Track order",
//                       onTAp: () {
//                         Get.toNamed(DsmtrackOrder.routeName);
//                       },
//                     ),
//                   ),
//                   gap2,
//                   CommonCurvedContentContainer(
//                     children: [
//                       rowTextsCommon("Order Type", "Retail"),
//                       rowTextsCommon("Customer Type", "ACE",
//                           padding: EdgeInsets.zero),
//                     ],
//                   ),
//                   gap2,
//                   CommonCurvedContentContainer(
//                     children: [
//                       rowTextsCommon("Customer Name", "Rahul"),
//                       rowTextsCommon(
//                         "Email",
//                         "rahul@gmail.com",
//                       ),
//                       rowTextsCommon(
//                         "Phone",
//                         "9087654321",
//                       ),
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
//                       rowTextsCommon("Dealer Code", "DO123456"),
//                       rowTextsCommon("Dealer Name", "ABC STEELS",
//                           padding: EdgeInsets.zero),
//                     ],
//                   ),
//                   gap2,
//                   CommonCurvedContentContainer(
//                     children: [
//                       rowTextsCommon("Payment Type", "Advance Price"),
//                       rowTextsCommon(
//                         "Advance Amount",
//                         "50,000.00",
//                       ),
//                       rowTextsCommon(
//                         "Payment Date",
//                         "23/12/2024",
//                       ),
//                       rowTextsCommon(
//                         "UTR Number",
//                         "110009876443",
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
//                   rowTextsCommon(
//                     "Order Date",
//                     "23-12-2024",
//                   ),
//                   rowTextsCommon(
//                     "Month of Order",
//                     "November 2024",
//                   ),
//                   rowTextsCommon(
//                     "Expected Billing Date",
//                     "23-12-2024",
//                   ),
//                   rowTextsCommon(
//                     "Payment Reminder Date",
//                     "23-12-2024",
//                   ),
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
//                   AppTexts.heading("Vechicle And Driver Details",
//                       fontSize: 16.sp),
//                   gap2,
//                   Column(
//                     children: [
//                       rowTextsCommon("Vechicle Category", "Dealers Vechicle"),
//                       rowTextsCommon("Vechicle Type", "Trailer"),
//                       rowTextsCommon(
//                         "Vechicle Number",
//                         "KL 11 AB 1234",
//                       ),
//                       rowTextsCommon("Driver Name", "Ramesh P"),
//                       rowTextsCommon("Driver Phone", "9087654321"),
//                     ],
//                   ),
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
//                 ],
//               ),
//             ),
//           ))
//         ],
//       ),
//     );
//   }
// }
