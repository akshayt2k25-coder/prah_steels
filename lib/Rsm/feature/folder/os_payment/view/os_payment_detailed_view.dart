// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:prabhusteels/core/widgets/custom_appBar.dart';
// import 'package:prabhusteels/core/widgets/status_card.dart';
// import 'package:prabhusteels/core/constants/app_styles.dart';
// import 'package:prabhusteels/core/widgets/rowTexts_common.dart';
// import 'package:prabhusteels/Se/feature/create_order/view/create_order_screen.dart';
// import 'package:prabhusteels/Aso/features/outstanding_payment/widget/button_view_card.dart';
// import 'package:prabhusteels/Aso/features/outstanding_payment/widget/custom_arrow_button.dart';

// class RsmOsPaymentDetailedViewScreen extends StatelessWidget {
//   const RsmOsPaymentDetailedViewScreen({super.key});
//   static const routeName = "/rsmOsPaymentDetailedViewScreen";
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const CusttomCommonAppBAr(appBArName: "OD3145"),
//           Expanded(
//               child: SingleChildScrollView(
//             child: Padding(
//               padding: EdgeInsets.symmetric(
//                   horizontal: AppSpacings.marginWidth,
//                   vertical: AppSpacings.marginHeight),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const StatusCard(
//                     clr: AppColors.green,
//                     status: "Delivered",
//                   ),
//                   gap2,
//                   orderDetailSec(),
//                   gap2,
//                   DealerdeatilSec(),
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
//                       rowTextsCommon(
//                         "Rate",
//                         "1,000.00",
//                         leftTextStyle: GoogleFonts.poppins(
//                           fontSize: 13.sp,
//                           fontWeight: FontWeight.w400,
//                           color: AppColors.secondary.withOpacity(.7),
//                         ),
//                         rightTextStyle: GoogleFonts.poppins(
//                           fontSize: 14.sp,
//                           fontWeight: FontWeight.w500,
//                           color: AppColors.secondary,
//                         ),
//                         padding: EdgeInsets.zero,
//                       ),
//                     ],
//                   ),
//                   gap2,
//                   CommonCurvedContentContainer(
//                     children: [
               
//                       rowTextsCommon("Total Amount", "45,000.00",
//                           rightTextStyle: GoogleFonts.poppins(
//                               fontWeight: FontWeight.w400,
//                               fontSize: 14.sp,
//                               color: AppColors.secondary)),
//                       rowTextsCommon("Amount Paid", "30,000.00",
//                           rightTextStyle: GoogleFonts.poppins(
//                               fontWeight: FontWeight.w400,
//                               fontSize: 14.sp,
//                               color: AppColors.secondary)),
//                       rowTextsCommon("Outstanding Amount", "$rupee 10,000.00",
//                           rightTextStyle: GoogleFonts.poppins(
//                               fontWeight: FontWeight.w400,
//                               fontSize: 14.sp,
//                               color: AppColors.secondary)),
//                     ],
//                   ),
//                   gap2,
//                   CustomArrowTextbutton(
//                     buttonName: "Add Commitment",
//                     onTap: () {
//                      // Get.toNamed(AddCommitmentScreen.routeName);
//                     },
//                   ),
//                   gap2,
//                   AppTexts.heading1("Commitments", fontSize: 16.sp),
//                   gap2,
//                   rowTextsCommon("Current Amount", "$rupee 30,000.00",
//                       rightTextStyle: GoogleFonts.poppins(
//                           fontWeight: FontWeight.w500,
//                           fontSize: 14.sp,
//                           color: AppColors.red)),
//                   rowTextsCommon("Pay by Date", "9-Nov-2024",
//                       rightTextStyle: GoogleFonts.poppins(
//                           fontWeight: FontWeight.w400,
//                           fontSize: 12.sp,
//                           color: AppColors.red)),
//                   gap2,
//                   AppTexts.heading1("Payment History", fontSize: 16.sp),
//                   gap2,
//                   AppTexts.heading("Payment 1", fontSize: 14.sp),
//                   gap2,
//                   rowTextsCommon("Amount", "$rupee 30,000.00",
//                       rightTextStyle: GoogleFonts.poppins(
//                           fontWeight: FontWeight.w500,
//                           fontSize: 14.sp,
//                           color: AppColors.secondary)),
//                   rowTextsCommon(
//                     "Date",
//                     "9-Nov-2024",
//                   ),
//                   gap2,
//                   ButtonViewCard(
//                     toptitle: "Invoice Number",
//                     buttonName: "View",
//                     onTap: () {},
//                     subtitle: "INV1234567",
//                   ),
//                   gap2,
//                   ButtonViewCard(
//                     toptitle: "Invoice Number",
//                     buttonName: "View",
//                     onTap: () {},
//                     subtitle: "INV1234567",
//                   ),
//                 ],
//               ),
//             ),
//           ))
//         ],
//       ),
//     );
//   }

//   Column DealerdeatilSec() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         AppTexts.semiboldMediumHeading("Dealer Details"),
//         gap2,
//         CommonCurvedContentContainer(
//           children: [
//             rowTextsCommon("Order Type", "Retail"),
//             rowTextsCommon(
//               "Dealer Name",
//               "ABC STEELS",
//             ),
//             rowTextsCommon(
//               "Dealer Code",
//               "DC0098",
//             ),
//             rowTextsCommon(
//                 "District",
//                 leftTextStyle: GoogleFonts.poppins(
//                   fontWeight: FontWeight.w400,
//                   fontSize: 12.sp,
//                   color: AppColors.secondary,
//                 ),
//                 "Thrissur",
//                 padding: EdgeInsets.zero),
//           ],
//         ),
//       ],
//     );
//   }

//   Column orderDetailSec() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         AppTexts.semiboldMediumHeading("Order Details"),
//         gap2,
//         CommonCurvedContentContainer(
//           children: [
//             rowTextsCommon("Order Type", "Retail",
//                 rightTextStyle: GoogleFonts.poppins(
//                     fontWeight: FontWeight.w400,
//                     fontSize: 14.sp,
//                     color: AppColors.secondary)),
//             rowTextsCommon("Customer Type", "ACE",
//                 rightTextStyle: GoogleFonts.poppins(
//                     fontWeight: FontWeight.w400,
//                     fontSize: 14.sp,
//                     color: AppColors.secondary)),
//             rowTextsCommon("Customer Name", "Rahul",
//                 rightTextStyle: GoogleFonts.poppins(
//                     fontWeight: FontWeight.w400,
//                     fontSize: 14.sp,
//                     color: AppColors.secondary)),
//             rowTextsCommon("Email", "rahul@gmail.com",
//                 rightTextStyle: GoogleFonts.poppins(
//                     fontWeight: FontWeight.w400,
//                     fontSize: 14.sp,
//                     color: AppColors.secondary)),
//             rowTextsCommon("Phone", "9087654321",
//                 rightTextStyle: GoogleFonts.poppins(
//                     fontWeight: FontWeight.w400,
//                     fontSize: 14.sp,
//                     color: AppColors.secondary)),
//             AppTexts.fw4fz4("Address",
//                 fontSize: 12.sp, color: AppColors.secondaryLightText),
//             gap2,
//             AppTexts.fw4fz4(
//               "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
//               fontSize: 12.sp,
//             )
//           ],
//         ),
//       ],
//     );
//   }
// }
