import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/Se/feature/home/model/model_notifications.dart';
import 'package:prabhusteels/core/widgets/custom_reusable_listview_seperator.dart';
import 'package:prabhusteels/Se/feature/home/controller/notification_controller.dart';

class NotificationScreen extends StatelessWidget {
  NotificationScreen({super.key});
  static const routeName = "/notificationScreen";
  late final _controller = Get.find<NotificationController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            CusttomCommonAppBAr(
              appBArName: "Notifications",
            ),
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: Obx(() {
                  return Column(
                    children: [
                      _controller.notificationList.isEmpty
                          ? Center(
                              child: AppTexts.fw4fz4("No results found."),
                            )
                          : ReusableListViewBuilder(
                            physics: ScrollPhysics(),
                            isDivider: false,
                            itemList: _controller.notificationList ?? [],
                            itemBuilder: (context, index) {
                              return ListNotificationcard(
                                notificationmodel: _controller
                                    .notificationList.value[index],
                                notificationText: _controller
                                        .notificationList
                                        .value[index]
                                        .notificationMessage ??
                                    "",
                                time: formatDateTime(
                                  _controller.notificationList.value[index]
                                          .date ??
                                      "",
                                  _controller.notificationList.value[index]
                                          .time ??
                                      "",
                                ),
                                onTap: () {
                                  _controller.handleNotificationTap(
                                    _controller.notificationList[index],
                                  );
                                },
                              );
                            },
                          )
                    ],
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// class ListNotificationcard extends StatelessWidget {
//   final NotificationModel? notificationmodel;
//   final String notificationText;
//   final String time;
//   final Function? onTap;

//   const ListNotificationcard({
//     super.key,
//     required this.notificationText,
//     this.notificationmodel,
//     required this.time,
//     this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () {
//         if (onTap != null) {
//           onTap!();
//         }
//       },
//       child: Container(
//         color: notificationmodel?.isRead == false
//             ? AppColors.notificationcolor
//             : Colors.white,
//         child: Padding(
//           padding: const EdgeInsets.all(5.0),
//           child: Column(
//             children: [
//               Row(
//                 children: [
//                   Expanded(
//                     child: Text(
//                       notificationText,
//                       style: GoogleFonts.poppins(
//                           color: AppColors.secondary.withOpacity(.75),
//                           fontWeight: FontWeight.w500,
//                           fontSize: 14.sp),
//                       overflow: TextOverflow.ellipsis,
//                       maxLines: 4,
//                     ),
//                   ),
//                 ],
//               ),
//               SizedBox(height: 3.h),
//               Align(
//                 alignment: Alignment.bottomRight,
//                 child: Text(
//                   time,
//                   style: GoogleFonts.poppins(
//                       color: AppColors.secondary.withOpacity(.75),
//                       fontWeight: FontWeight.w400,
//                       fontSize: 12.sp),
//                 ),
//               ),
//               Divider(
//                 height: 0,
//               )
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
class ListNotificationcard extends StatelessWidget {
  final NotificationModel? notificationmodel;
  final String notificationText;
  final String time;
  final VoidCallback? onTap;

  const ListNotificationcard({
    super.key,
    required this.notificationText,
    this.notificationmodel,
    required this.time,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bool isUnread = notificationmodel?.isRead == false;

    return InkWell(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
        padding: EdgeInsets.all(12.w),
        decoration: BoxDecoration(
          color: isUnread
              ? AppColors.notificationcolor.withOpacity(0.2)
              : Colors.white,
          borderRadius: BorderRadius.circular(14.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// 🔵 Unread Dot
            if (isUnread)
              Container(
                margin: EdgeInsets.only(top: 6.h, right: 10.w),
                width: 8.w,
                height: 8.w,
                decoration: const BoxDecoration(
                  color: Color(0xFFFF9800),
                  shape: BoxShape.circle,
                ),
              ),

            /// 📩 Notification Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    notificationText,
                    style: GoogleFonts.poppins(
                      fontSize: 14.sp,
                      fontWeight:
                          isUnread ? FontWeight.w600 : FontWeight.w500,
                      color: AppColors.secondary,
                    ),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),

                  SizedBox(height: 6.h),

                  /// ⏰ Time
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Icon(
                        Icons.access_time,
                        size: 14.sp,
                        color: AppColors.secondary.withOpacity(0.5),
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        time,
                        style: GoogleFonts.poppins(
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w400,
                          color: AppColors.secondary.withOpacity(0.6),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

String formatDateTime(String dateStr, String timeStr) {
  try {
    // Combine and parse the original format: "07-04-2026,06:00 PM"
    final inputFormat = DateFormat("dd-MM-yyyy,hh:mm a");
    final dateTime = inputFormat.parse("$dateStr,$timeStr");
    // Desired output format: "12 Dec, 10:13 AM"
    final outputFormat = DateFormat("d MMM, hh:mm a");
    return outputFormat.format(dateTime);
  } catch (e) {
    return "";
  }
}
