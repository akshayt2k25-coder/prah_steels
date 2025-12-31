// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:prabhusteels/core/constants/app_styles.dart';
// import 'package:prabhusteels/core/widgets/status_button.dart';

// class DsmListallorderscard extends StatelessWidget {
//   final String status;
//   final Function? onTap;
//   const DsmListallorderscard({super.key, required this.status, this.onTap});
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
//                 "John - 123456",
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
//                 "OD12345",
//                 fontSize: 14.sp,
//               ),
//               Spacer(),
//               AppTexts.heading(
//                 "12-Nov-2024",
//                 fontSize: 14.sp,
//               ),
//               SizedBox(
//                 width: 10.w,
//               ),
//               AppTexts.heading(
//                 "12-Nov-2024",
//                 fontSize: 14.sp,
//               ),
//             ],
//           ),
//           SizedBox(
//             height: 20.h,
//           ),
//           Row(
//             children: [
//               AppTexts.heading("ABC STEELS",
//                   fontSize: 16.sp, color: AppColors.secondary.withOpacity(.7)),
//               Spacer(),
//               AppTexts.fw4fz4("43,000.00",
//                   fontSize: 16.sp,
//                   fontWeight: FontWeight.w500,
//                   color: AppColors.secondary),
//             ],
//           ),
//           Divider(
//             thickness: 1,
//           )
//         ],
//       ),
//     );
//   }
// }
