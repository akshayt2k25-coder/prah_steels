// import 'package:intl/intl.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:prabhusteels/core/constants/app_styles.dart';
// import 'package:prabhusteels/Se/core/widget/status_button.dart';

// class LeavesCards extends StatelessWidget {
//   final String status;
//   final String fromdate;
//   final String todate;
//   final String leaveType;
//   final String leaveduration;
//   final String reason;
//   final bool isDivider;
//   const LeavesCards(
//       {super.key,
//       required this.status,
//       required this.fromdate,
//       required this.todate,
//       required this.leaveType,
//       required this.leaveduration,
//       required this.reason,
//       this.isDivider = true});

//   @override
//   Widget build(BuildContext context) {
// // Parse the date strings into DateTime objects
//     DateTime parsedFromDate = DateTime.parse(fromdate);
//     DateTime parsedToDate = DateTime.parse(todate);

// // Format the dates using DateFormat
//     String formattedFromDate =
//         DateFormat('dd/MM/yyyy').format(parsedFromDate);
//     String formattedToDate = DateFormat('dd/MM/yyyy').format(parsedToDate);

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       mainAxisAlignment: MainAxisAlignment.start,
//       children: [
//        gap1,,
//         Row(
//           children: [
//             AppTexts.fw4fz4("$formattedFromDate - $formattedToDate"),
//             Spacer(),
//             StatusButoon(
//               text: status,
//             )
//           ],
//         ),
//       gap1,,
//         Row(
//           children: [
//             AppTexts.heading(leaveType, fontSize: 16.sp),
//             Spacer(),
//             Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: AppTexts.heading(leaveduration == "full_day" ? "Full Day" : "Half Day ",
//               fontSize: 14.sp),
//             ),
//           ],
//         ),
//         gap,
//         AppTexts.fw4fz4(
//           reason,
//         ),
//         gap,
//         if (isDivider)
//           Divider(
//             thickness: 1,
//             color: AppColors.secondary.withOpacity(.7),
//           )
//       ],
//     );
//   }
// }
