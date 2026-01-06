// import 'package:get/get.dart';
// import 'package:flutter/material.dart';
// import 'package:prabhusteels/Se/core/widget/app_texts.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:prabhusteels/core/constants/app_styles.dart';
// import 'package:prabhusteels/core/widgets/custom_appBar.dart';
// import 'package:prabhusteels/Se/feature/unwanted_file/attendence/widget/attendence_cards.dart';
// import 'package:prabhusteels/Se/feature/unwanted_file/attendence/widget/table_calendar.dart';
// import 'package:prabhusteels/Se/feature/unwanted_file/attendence/controller/attendance_controller.dart';

// class AttendenceMinScreen extends StatelessWidget {
//   AttendenceMinScreen({super.key});
//   static const routeName = "/attendenceMinScreen";
//   AttendanceController controller = Get.find();
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const CusttomCommonAppBAr(appBArName: "Attendance"),
//           Expanded(
//               child: Padding(
//             padding: EdgeInsets.symmetric(
//                 horizontal: AppSpacings.marginWidth,
//                 vertical: AppSpacings.marginHeight),
//             child: SingleChildScrollView(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   greyContentText(
//                       "Track, Manage, and Review Attendance Records Seamlessly"),
//                   SimpleTableCalendarWidget(
//                     leaveDates: controller.leavedetails
//                         .where((leave) => leave.fromDate != null)
//                         .map((leave) =>
//                             DateTime.parse(leave.fromDate!.toString()))
//                         .toList(),
//                   ),
//                   gap2,
//                   AppTexts.heading1("Overview",
//                       fontWeight: FontWeight.w600, fontSize: 16.sp),
//                   gap2,
//                   Container(
//                     width: MediaQuery.of(context).size.width,
//                     decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(12.r)),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         AppTexts.heading1("January 2026", fontSize: 16),
//                         SizedBox(
//                           height: 20.h,
//                         ),
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.start,
//                           children: [
//                             Expanded(
//                                 child: Container(
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   AppTexts.fw4fz4("Half day", fontSize: 16.sp),
//                                   SizedBox(
//                                     height: 10.h,
//                                   ),
//                                   AppTexts.fw4fz4(
//                                       controller.halfDayCount.toString(),
//                                       fontSize: 16),
//                                 ],
//                               ),
//                             )),
//                             Expanded(
//                                 child: Container(
//                               child: Column(
//                                 children: [
//                                   AppTexts.fw4fz4("Full Day", fontSize: 16.sp),
//                                   SizedBox(
//                                     height: 10.h,
//                                   ),
//                                   AppTexts.fw4fz4(
//                                       controller.fullDayCount.toString(),
//                                       fontSize: 16),
//                                 ],
//                               ),
//                             )),
//                             Spacer(),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                   gap2,
//                   AppTexts.heading1("Leave Details", fontSize: 16.sp),
//                   gap2,
//                   ListView.builder(
//                     shrinkWrap: true,
//                     padding: EdgeInsets.zero,
//                     itemCount: controller.leavedetails.length,
//                     itemBuilder: (context, index) {
//                       final leaveDetail = controller.leavedetails[index];
//                       if (leaveDetail.status == "Pending") {
//                         return AttendanceCards(
//                           date: leaveDetail.fromDate.toString(),
//                           status: leaveDetail.status,
//                           leaveType: leaveDetail.leaveType?.name ?? "",
//                           leaveduration: leaveDetail.leaveDuration,
//                           isDivider: index == controller.leavedetails.length - 1
//                               ? false
//                               : true,
//                         );
//                       }
//                       if (leaveDetail.status == "Approved") {
//                         return AttendanceCards(
//                           date: leaveDetail.fromDate.toString(),
//                           status: leaveDetail.status,
//                           leaveType: leaveDetail.leaveType?.name ?? "",
//                           leaveduration: leaveDetail.leaveDuration,
//                           isDivider: index == controller.leavedetails.length - 1
//                               ? false
//                               : true,
//                         );
//                       }
//                       return Container();
//                     },
//                   )
//                 ],
//               ),
//             ),
//           ))
//         ],
//       ),
//     );
//   }
// }
