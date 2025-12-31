// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'package:prabhusteels/Dsm/feature/unwanted_file/activities_summary/view/activesummary_filter.dart';
// import 'package:prabhusteels/Dsm/feature/unwanted_file/activities_summary/view/non_sap_dealer_meeting.dart';
// import 'package:prabhusteels/core/constants/app_styles.dart';
// import 'package:prabhusteels/core/widgets/custom_appBar.dart';
// import 'package:prabhusteels/core/widgets/key_perfomance_matrix_card.dart';

// class DsmActivitiveSummaryScreen extends StatelessWidget {
//   static const routeName = "/dsmActivitiveSummaryScreen";

//   const DsmActivitiveSummaryScreen({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         children: [
//           CusttomCommonAppBAr(
//               appBArName: "Actvity Summary",
//               trailingIcon: Icons.list,
//               trailingPress: () {
//                 DsmActivesummarybottomSheet();
//               }),
//           gap2,
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Column(
//               children: [
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Expanded(
//                       child: KeyPerfomanceMatrixCard(
//                         name: "Non SAP Dealer m",
//                         value: "07",
//                         onTap: () {
//                           Get.toNamed(NonSapdealermeetingListScreen.routeName);
//                         },
//                       ),
//                     ),
//                     SizedBox(width: AppSpacings.marginWidth),
//                     Expanded(
//                       child: KeyPerfomanceMatrixCard(
//                         name: "Prospective Deal",
//                         value: "07",
//                         onTap: () {

//                             Get.toNamed(NonSapdealermeetingListScreen.routeName);
//                         },
//                       ),
//                     ),
//                   ],
//                 ),
//               gap1,
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Expanded(
//                       child: KeyPerfomanceMatrixCard(
//                         name: "ASK Experts Meeting",
//                         value: "07",
//                         onTap: () {
//                             Get.toNamed(NonSapdealermeetingListScreen.routeName);
//                         },
//                       ),
//                     ),
//                     SizedBox(width: AppSpacings.marginWidth),
//                     Expanded(
//                       child: KeyPerfomanceMatrixCard(
//                         name: "Consumer Meeting",
//                         value: "07",
//                         onTap: () {
//                             Get.toNamed(NonSapdealermeetingListScreen.routeName);
//                         },
//                       ),
//                     ),
//                   ],
//                 ),
//                 gap1,
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Expanded(
//                       child: KeyPerfomanceMatrixCard(
//                         name: "MTR Meetings",
//                         value: "07",
//                         onTap: () {
//                             Get.toNamed(NonSapdealermeetingListScreen.routeName);
//                         },
//                       ),
//                     ),
//                     SizedBox(width: AppSpacings.marginWidth),
//                     Expanded(
//                       child: KeyPerfomanceMatrixCard(
//                         name: "ACE one to one",
//                         value: "07",
//                         onTap: () {
//                             Get.toNamed(NonSapdealermeetingListScreen.routeName);
//                         },
//                       ),
//                     ),
//                   ],
//                 ),
//                 gap1,
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Expanded(
//                       child: KeyPerfomanceMatrixCard(
//                         name: "Gift & Voucher Dist...",
//                         value: "07",
//                         onTap: () {
//                             Get.toNamed(NonSapdealermeetingListScreen.routeName);
//                         },
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
