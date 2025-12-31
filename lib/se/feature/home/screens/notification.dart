import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
//import 'package:prabhusteels/core/resources/firebase.dart';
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
                          : Container(
                              color: AppColors.notificationcolor,
                              child: ReusableListViewBuilder(
                                physics: ScrollPhysics(),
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
                              ),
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

class ListNotificationcard extends StatelessWidget {
  final NotificationModel? notificationmodel;
  final String notificationText;
  final String time;
  final Function? onTap;

  const ListNotificationcard({
    super.key,
    required this.notificationText,
    this.notificationmodel,
    required this.time,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (onTap != null) {
          onTap!();
        }
      },
      child: Container(
        color: notificationmodel?.isRead == false
            ? AppColors.notificationcolor
            : Colors.transparent,
        child: Padding(
          padding: const EdgeInsets.all(5.0),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      notificationText,
                      style: GoogleFonts.poppins(
                          color: AppColors.secondary.withOpacity(.75),
                          fontWeight: FontWeight.w500,
                          fontSize: 14.sp),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 4,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 3.h),
              Align(
                alignment: Alignment.bottomRight,
                child: Text(
                  time,
                  style: GoogleFonts.poppins(
                      color: AppColors.secondary.withOpacity(.75),
                      fontWeight: FontWeight.w400,
                      fontSize: 12.sp),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

String formatDateTime(String dateStr, String timeStr) {
  try {
    // Combine and parse the original format: "07-04-2025,06:00 PM"
    final inputFormat = DateFormat("dd-MM-yyyy,hh:mm a");
    final dateTime = inputFormat.parse("$dateStr,$timeStr");
    // Desired output format: "12 Dec, 10:13 AM"
    final outputFormat = DateFormat("d MMM, hh:mm a");
    return outputFormat.format(dateTime);
  } catch (e) {
    return ""; // fallback in case of parsing error
  }
}
