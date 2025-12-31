// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:prabhusteels/core/constants/app_styles.dart';
// import 'package:prabhusteels/Se/core/widget/status_button.dart';

// class LeavesCards extends StatelessWidget {
//   final String status;
//   final String date;
//   final String leaveType;
//   final String days;
//   final String reason;
//   final bool isDivider;
//   const LeavesCards(
//       {super.key,
//       required this.status,
//       required this.date,
//       required this.leaveType,
//       required this.days,
//       required this.reason,
//       this.isDivider = true});

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       mainAxisAlignment: MainAxisAlignment.start,
//       children: [
//         gap2,
//         Row(
//           children: [
//             AppTexts.fw4fz4("12-Nov-2024 - 13-Nov-2024"),
//             Spacer(),
//             StatusButoon(
//               text: status,
//             )
//           ],
//         ),
//         gap2,
//         AppTexts.heading(leaveType, fontSize: 14.sp),
//         gap1,
//         AppTexts.heading(days, fontSize: 12.sp),
//        gap1,
//         AppTexts.fw4fz4(
//           reason,
//         ),
//        gap1,
//         if (isDivider)
//           Divider(
//             thickness: 1,
//             color: AppColors.secondary.withOpacity(.7),
//           )
//       ],
//     );
//   }
// }

// class LeavesModel {
//   final String status;
//   final String date;
//   final String leaveType;
//   final String days;
//   final String reason;
//   LeavesModel({
//     required this.status,
//     required this.date,
//     required this.leaveType,
//     required this.days,
//     required this.reason,
//   });
// }
