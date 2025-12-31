// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:prabhusteels/Dsm/feature/unwanted_file/attendence/widget/table_calendar.dart';
// import 'package:prabhusteels/core/constants/app_styles.dart';
// import 'package:prabhusteels/core/widgets/app_texts.dart';
// import 'package:prabhusteels/core/widgets/custom_appBar.dart';

// class DsmAttendenceMinScreen extends StatelessWidget {
//   const DsmAttendenceMinScreen({super.key});
//   static const routeName = "/dsmAttendenceMinScreen";
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const CusttomCommonAppBAr(appBArName: "Attendance"),
//           Expanded(
//               child: SingleChildScrollView(
//             child: Padding(
//               padding: EdgeInsets.symmetric(
//                   horizontal: AppSpacings.marginWidth,
//                   vertical: AppSpacings.marginHeight),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   greyContentText(
//                       "Track, Manage, and Review Attendance Records Seamlessly"),
//                   const TableCalendarWidget(),
//                   gap2,
//                   Padding(
//                     padding: const EdgeInsets.all(10.0),
//                     child: Row(
//                       children: [
//                         leavesSec("Casual Leaves", "1 - 1"),
//                         Spacer(),
//                         leavesSec("Casual Leaves", "1 - 1")
//                       ],
//                     ),
//                   ),
//                   gap2,
//                   AppTexts.heading1("Terms and Conditions", fontSize: 16.sp),
//                   gap2,
//                   AppTexts.fw4fz4(
//                       "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.",
//                       fontSize: 12.sp,
//                       color: AppColors.secondary.withOpacity(.7))
//                 ],
//               ),
//             ),
//           ))
//         ],
//       ),
//     );
//   }

//   Column leavesSec(String heading, String content) {
//     return Column(
//       children: [
//         AppTexts.heading1(heading, fontSize: 16.sp),
//         gap2,
//         AppTexts.heading(content,
//             fontSize: 16.sp, color: AppColors.secondary.withOpacity(.7)),
//       ],
//     );
//   }
// }
