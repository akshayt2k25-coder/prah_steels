// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:prabhusteels/core/constants/app_styles.dart';
// import 'package:prabhusteels/core/widgets/status_button.dart';
// import 'package:prabhusteels/Se/core/widget/app_texts.dart';

// class Dsm_sap_dealer_Listallorderscard extends StatelessWidget {
//   final String status;
//   final Function? onTap;
//   const Dsm_sap_dealer_Listallorderscard(
//       {super.key, required this.status, this.onTap});
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () {
//         if (onTap != null) {
//           onTap!();
//         }
//       },
//       child: Column(
//         children: [
//           Row(
//             children: [
//               AppTexts.heading(
//                 "Non SAP Dealer visit",
//                 fontSize: 14.sp,
//               ),
//               Spacer(),
//               StatusButoon(
//                   text: status,
//                   backgroundColor: status == "Pending"
//                       ? AppColors.orange.withOpacity(.1)
//                       : status == "Dispatched"
//                           ? AppColors.blue.withOpacity(.1)
//                           : AppColors.green.withOpacity(.1),
//                   textColor: status == "Pending"
//                       ? AppColors.orange
//                       : status == "Dispatched"
//                           ? AppColors.blue
//                           : AppColors.green)
//             ],
//           ),
//           SizedBox(
//             height: 10.h,
//           ),
//           Row(
//             children: [
//               AppTexts.heading(
//                 "Basil - 12345",
//                 fontSize: 14.sp,
//               ),
//             ],
//           ),
//           SizedBox(
//             height: 12.h,
//           ),
//           greyContentText(
//               "Fill in the details to start your order and review before submission."),
//           Row(
//             children: [
//               AppTexts.heading("ABC STEELS",
//                   fontSize: 16.sp, color: AppColors.secondary.withOpacity(.7)),
//               Spacer(),
//               Column(
//                 children: [
//                   AppTexts.fw4fz4("Completed Date",
//                       fontSize: 10.sp,
//                       color: AppColors.secondary.withOpacity(.7)),
//                   SizedBox(
//                     height: 6.h,
//                   ),
//                   AppTexts.fw4fz4("23-Dec-2024",
//                       fontSize: 10.sp,
//                       color: AppColors.secondary.withOpacity(.7)),
//                 ],
//               )
//             ],
//           ),
//           SizedBox(
//             height: 15.h,
//           ),
//           Divider(
//             thickness: 1,
//           )
//         ],
//       ),
//     );
//   }
// }
