// import 'package:get/get.dart';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:prabhusteels/core/constants/app_styles.dart';
// import 'package:prabhusteels/core/widgets/app_button.dart';
// import 'package:prabhusteels/core/widgets/custom_appBar.dart';
// import 'package:prabhusteels/core/widgets/rowTexts_common.dart';
// import 'package:prabhusteels/core/widgets/curvedbox_greycolor.dart';
// import 'package:prabhusteels/Aso/features/outstanding_payment/controller/outstanding_payment_view_controller.dart';

// class CreateorderDetailedViewScreen extends StatelessWidget {
//   CreateorderDetailedViewScreen({super.key});
//   static const routeName = "/createorderDetailedViewScreen";
//   OutstandingpaymentdetailedscrrenController controller = Get.find();
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.white,
//       body: SafeArea(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Obx(() {
//               return CusttomCommonAppBAr(
//                   appBArName:
//                       "OD00${controller.viewdealerorderrequest.value.orderId.toString() ?? "Unknown"}");
//             }),
//             Expanded(
//                 child: SingleChildScrollView(
//               child: Padding(
//                 padding: EdgeInsets.symmetric(
//                     horizontal: AppSpacings.marginWidth,
//                     vertical: AppSpacings.marginHeight),
//                 child: Obx(() {
//                   return Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       CommonCurvedContentContainer(
//                         backgroundColor: AppColors.primary,
//                         children: [
//                           AppTexts.semiboldMediumHeading("Order Details"),
//                           gap2,
//                           CommonCurvedContentContainer(
//                             backgroundColor: AppColors.primary,
//                             children: [
//                               rowTextsCommon(
//                                 "Order Type",
//                                 controller.viewdealerorderrequest.value
//                                         .billingDate
//                                         .toString() ??
//                                     "",
//                                 rightTextStyle: GoogleFonts.poppins(
//                                   fontSize: 12.sp,
//                                   fontWeight: FontWeight.w500,
//                                   color: AppColors.secondary,
//                                 ),
//                               ),
//                               rowTextsCommon(
//                                 "Payment Type",
//                                 "$rupee${controller.viewdealerorderrequest.value.outstandingPayment?.paidAmount.toString() ?? ""}",
//                                 rightTextStyle: GoogleFonts.poppins(
//                                   fontSize: 14.sp,
//                                   fontWeight: FontWeight.w500,
//                                   color: AppColors.green,
//                                 ),
//                               ),
//                               rowTextsCommon(
//                                 "Billing Date",
//                                 "$rupee${controller.viewdealerorderrequest.value.outstandingPayment?.outstandingAmount.toString() ?? ""}",
//                                 rightTextStyle: GoogleFonts.poppins(
//                                   fontSize: 14.sp,
//                                   fontWeight: FontWeight.w500,
//                                   color: AppColors.secondaryThem,
//                                 ),
//                                 padding: EdgeInsets.zero,
//                               ),
//                             ],
//                           ),
//                           gap2,
//                           AppTexts.semiboldMediumHeading(
//                               "Product Type and Quantity"),
//                           gap2,
//                           rowTextsCommon("Product Name ", "TATA TISCON",
//                               rightTextStyle: GoogleFonts.poppins(
//                                 fontSize: 14.sp,
//                                 fontWeight: FontWeight.w500,
//                                 color: AppColors.secondary,
//                               ),
//                               padding: EdgeInsets.zero),
//                         ],
//                       ),
//                       gap2,
//                       if (controller.viewdealerorderrequest.value.orderItems !=
//                               null &&
//                           controller.viewdealerorderrequest.value.orderItems!
//                               .isNotEmpty)
//                         ...controller.viewdealerorderrequest.value.orderItems!
//                             .map((orderItem) {
//                           return Column(
//                             children: [
//                               rowthreeline("Type", "Quantity", "Price"),
//                               if (orderItem.productDetails != null &&
//                                   orderItem.productDetails!.isNotEmpty)
//                                 ...orderItem.productDetails!.map((detail) {
//                                   return rowthreeline(
//                                     " ${detail.typeName}",
//                                     "${detail.quantity} Ton",
//                                     (detail.rate ?? 0).toStringAsFixed(2),
//                                     padding: EdgeInsets.only(bottom: 20.h),
//                                     rightTextStyle: GoogleFonts.poppins(
//                                       fontSize: 14.sp,
//                                       fontWeight: FontWeight.w400,
//                                       color: AppColors.secondaryThem,
//                                     ),
//                                     //   padding: EdgeInsets.zero,
//                                   );
//                                 }),
//                             ],
//                           );
//                         }),
//                       gap2,
//                       CommonCurvedContentContainer(
//                         backgroundColor: AppColors.primary,
//                         children: [
//                           rowTextsCommon(
//                             "Total Quantity",
//                             controller.viewdealerorderrequest.value.billingDate
//                                     .toString() ??
//                                 "",
//                             rightTextStyle: GoogleFonts.poppins(
//                               fontSize: 12.sp,
//                               fontWeight: FontWeight.w500,
//                               color: AppColors.secondary,
//                             ),
//                           ),
//                           rowTextsCommon(
//                             "Total Amount",
//                             "$rupee${controller.viewdealerorderrequest.value.outstandingPayment?.outstandingAmount.toString() ?? ""}",
//                             rightTextStyle: GoogleFonts.poppins(
//                               fontSize: 14.sp,
//                               fontWeight: FontWeight.w500,
//                               color: AppColors.secondaryThem,
//                             ),
//                             padding: EdgeInsets.zero,
//                           ),
//                         ],
//                       ),
//                       gap2,
//                       CommonCurvedContentContainer(
//                         backgroundColor: AppColors.primary,
//                         children: [
//                           rowTextsCommon(
//                             "Vechicle Category",
//                             controller.viewdealerorderrequest.value.billingDate
//                                     .toString() ??
//                                 "",
//                             rightTextStyle: GoogleFonts.poppins(
//                               fontSize: 12.sp,
//                               fontWeight: FontWeight.w500,
//                               color: AppColors.secondary,
//                             ),
//                             padding: EdgeInsets.zero,
//                           ),
//                         ],
//                       ),
//                       AppTexts.fw4fz4("Additional Information"),
//                       gap2,
//                       AppTexts.Subtext("Instruction"),
//                       gap2,
//                       AppTexts.fw4fz4(
//                           "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since"),
//                       gap2,
//                       AppButton(
//                           text: "Placed order",
//                           backgroundColor: AppColors.secondaryThem,
//                           onPressed: () {
//                             controller.send();
//                           },
//                           textStyle: AppTextStyles.appButton.copyWith(
//                             color: AppColors.primary,
//                           )),
//                     ],
//                   );
//                 }),
//               ),
//             ))
//           ],
//         ),
//       ),
//     );
//   }
// }
