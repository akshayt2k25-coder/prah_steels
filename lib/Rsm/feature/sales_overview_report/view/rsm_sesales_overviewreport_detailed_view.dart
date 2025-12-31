// import 'package:get/get.dart';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:prabhusteels/core/constants/app_styles.dart';
// import 'package:prabhusteels/core/widgets/custom_appBar.dart';
// import 'package:prabhusteels/core/widgets/rowTexts_common.dart';
// import 'package:prabhusteels/Se/feature/create_order/view/create_order_screen.dart';
// import 'package:prabhusteels/Rsm/feature/sales_overview_report/controller/rsm_sesales_overviewreport_for_individual_controller.dart';

// class Rsmsesalessummaryreportdetailedview extends StatelessWidget {
//   Rsmsesalessummaryreportdetailedview({super.key});
//   static const routeName = "/rsmsesalessummaryreportdetailedview";
//   Rsmesalesoverviewreportindividualcontrolller controller = Get.find();
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.white,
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
//                   AppTexts.Subheading("Order details are shown below.",
//                       fontWeight: FontWeight.w300),
//                   gap2,
//                   CommonCurvedContentContainer(
//                     children: [
//                       rowTextsCommon("Order Type", "Retail"),
//                       rowTextsCommon("Customer Type", "ACE"),
//                       rowTextsCommon("Customer Name", "Rahul"),
//                       rowTextsCommon(
//                         "Phone",
//                         "9087654321",
//                       ),
//                       AppTexts.fw4fz4("Address",
//                           fontSize: 12.sp,
//                           color: AppColors.secondary.withOpacity(.7)),
//                       SizedBox(
//                         height: 10.h,
//                       ),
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
//                         "Billing Date",
//                         "23/12/2024",
//                         padding: EdgeInsets.zero,
//                       ),
//                     ],
//                   ),
//                   gap2,
//                   AppTexts.heading("Product Type and Quantity",
//                       fontSize: 16.sp),
//                   gap2,
//                   CommonCurvedContentContainer(
//                     children: [
//                       rowTextsCommon(
//                         "Product Name",
//                         "TATA TISCON",
//                         padding: EdgeInsets.zero,
//                       ),
//                     ],
//                   ),
//                   gap2,
//                   CommonCurvedContentContainer(
//                     children: [
//                       rowthreeline("Type", "Quantity", "Rate",
//                           rightTextStyle: GoogleFonts.poppins(
//                               fontSize: 12.sp,
//                               fontWeight: FontWeight.w400,
//                               color: AppColors.secondary.withOpacity(.7)),
//                           padding: EdgeInsets.only(bottom: 8.h)),
//                       rowthreeline("8 mm", "25 Ton", "10000",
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
//                       rowthreeline("Type", "Quantity", "Rate",
//                           rightTextStyle: GoogleFonts.poppins(
//                               fontSize: 12.sp,
//                               fontWeight: FontWeight.w400,
//                               color: AppColors.secondary.withOpacity(.7)),
//                           padding: EdgeInsets.only(bottom: 8.h)),
//                       rowthreeline("8 mm", "25 Ton", "10000",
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
//                     ],
//                   ),
//                   gap2,
//                   CommonCurvedContentContainer(
//                     children: [
//                       rowTextsCommon("Total Qauntity", "25 Ton"),
//                       rowTextsCommon("Total Amount", "45,000.00",
//                           padding: EdgeInsets.zero),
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
