// import 'package:get/get.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:prabhusteels/core/constants/app_styles.dart';
// import 'package:prabhusteels/core/widgets/customTextField.dart';
// import 'package:prabhusteels/Rsm/feature/unwanted_file/os_payment/view/os_payment_filter.dart';
// import 'package:prabhusteels/Aso/features/outstanding_payment/widget/ospayment_card.dart';
// import 'package:prabhusteels/Rsm/feature/unwanted_file/os_payment/view/os_payment_detailed_view.dart';
// import 'package:prabhusteels/core/widgets/custom_appBar.dart';

// class RsmOsPaymentAsoMAinScreen extends StatelessWidget {
//   RsmOsPaymentAsoMAinScreen({super.key});
//   static const routeName = "/rsmOsPaymentAsoMAinScreen";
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
//           CusttomCommonAppBAr(
//             appBArName: "Outstanding Payments",
//             trailingIcon: Icons.list,
//             trailingPress: () {
//               Rsm_ospayment_filterbottomSheet();
//             },
//           ),
//           Expanded(
//               child: SingleChildScrollView(
//                   child: Padding(
//             padding: EdgeInsets.symmetric(
//                 vertical: AppSpacings.marginHeight,
//                 horizontal: AppSpacings.marginWidth),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 textField(),
//                 gap2,
//                 AppTexts.fw4fz4(
//                     "View and manage all outstanding payments made by dealers with detailed tracking and updates.",
//                     fontSize: 12.sp,
//                     color: AppColors.secondaryLightText),
//                 gap2,
//                 SizedBox(
//                   height: 200.h,
//                   width: MediaQuery.of(context).size.width,
//                   // padding: EdgeInsets.symmetric(
//                   //   horizontal: AppSpacings.marginWidth,
//                   //   vertical: AppSpacings.marginHeight,
//                   // ),
//                   // decoration: BoxDecoration(
//                   //   color: Colors.red,
//                   //   borderRadius: BorderRadius.circular(15.r),
//                   // ),
//                   child: Stack(
//                     children: [
//                       Positioned.fill(
//                         child: ClipRRect(
//                           borderRadius: BorderRadius.circular(30.r),
//                           child: Image.asset(
//                             "asset/os.png",
//                             fit: BoxFit.cover,
//                           ),
//                         ),
//                       ),
//                       Padding(
//                         padding: const EdgeInsets.all(20.0),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             AppTexts.fw4fz4("Outstanding Amount",
//                                 color: AppColors.secondary.withOpacity(.7)),
//                             AppTexts.heading1("2,50,000.00"),
//                           ],
//                         ),
//                       ),
//                       Positioned(
//                         bottom: 10,
//                         right: 10,
//                         child: Row(
//                           children: [
//                             Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 AppTexts.fw4fz4("Overdue Amount",
//                                     color: AppColors.secondary.withOpacity(.7)),
//                                 AppTexts.heading1("2,50,000.00"),
//                               ],
//                             ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 gap2,
//                 AppTexts.semiboldMediumHeading("Outstanding Payments"),
//                 ListView.separated(
//                     shrinkWrap: true,
//                     separatorBuilder: (context, index) => Divider(
//                           thickness: 1,
//                         ),
//                     padding: EdgeInsets.zero,
//                     physics: ScrollPhysics(),
//                     itemCount: values.length,
//                     itemBuilder: (context, index) => OspaymentCard(
//                           date: values[index]["date"] ?? "",
//                           invoiceId: values[index]["invoiceId"] ?? "",
//                           name: values[index]["name"] ?? "",
//                           prize: values[index]["prize"] ?? "",
//                           paymentId: values[index]["id"] ?? "",
//                           onPress: () {
//                             Get.toNamed(
//                                 RsmOsPaymentDetailedViewScreen.routeName);
//                           },
//                         ))
//               ],
//             ),
//           )))
//         ],
//       ),
//     );
//   }
// }
