import 'package:intl/intl.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/widgets/app_button.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/Se/feature/profile/view/popmenu.dart';
import 'package:prabhusteels/core/widgets/custom_borderArrowText.dart';
import 'package:prabhusteels/Se/feature/profile/view/apply_leave.dart';
import 'package:prabhusteels/Se/feature/profile/view/attendance_summary.dart';
import 'package:prabhusteels/Se/feature/profile/controller/timetrack_controller.dart';

class TimeTrackerScreen extends StatelessWidget {
  static const routeName = "/timeTrackerScreen";
  final TimeTrackController _controller = Get.find<TimeTrackController>();

  final String formattedDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Obx(() {
        if (_controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: Colors.blue),
          );
        }
        if (_controller.modelgetattendance.value == null) {
          return const Center(
            child: Text(
              "No attendance data found",
              style: TextStyle(color: Colors.grey, fontSize: 16),
            ),
          );
        }
        return SafeArea(
          child: Column(
            children: [
              const CusttomCommonAppBAr(appBArName: "Attendance"),
              Expanded(
                child: SingleChildScrollView(
                  padding:
                      EdgeInsets.symmetric(horizontal: 16.w, vertical: 25.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildAttendanceCard(context),
                      gap2,
                      _buildActionButtons(context),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildAttendanceCard(BuildContext context) {
    final attendance = _controller.modelgetattendance.value;
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(12.r),
      ),
      padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 15.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppTexts.heading1("Today",
                      fontSize: 10, fontWeight: FontWeight.w400),
                  SizedBox(height: AppSpacings.xxSmall.h),
                  AppTexts.heading1(formattedDate,
                      fontSize: 16, fontWeight: FontWeight.w400),
                ],
              ),
              const Spacer(),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  AppTexts.heading1("Total Time",
                      fontSize: 10, fontWeight: FontWeight.w400),
                  SizedBox(height: AppSpacings.xxSmall.h),
                  AppTexts.boldHeadingText(
                    _controller.durationTime.value,
                    color: const Color(0xff007BFF),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: AppSpacings.small10.h),
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppTexts.heading1("Punch In",
                      fontSize: 10, fontWeight: FontWeight.w400),
                  AppTexts.heading1(
                    attendance?.punchIn?.isNotEmpty == true
                        ? attendance?.punchIn ?? "--/--"
                        : "--/--",
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ],
              ),
              const Spacer(),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppTexts.heading1("Punch Out",
                      fontSize: 10, fontWeight: FontWeight.w400),
                  AppTexts.heading1(
                    attendance?.punchOut?.isNotEmpty == true
                        ? attendance?.punchOut ?? "--/--"
                        : "--/--",
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ],
              ),
            ],
          ),
          gap2,

          // 🟢 Punch Button
          Center(
            child: Obx(() {
              final attendance = _controller.modelgetattendance.value;
              final bool shouldPunchIn =
                  attendance?.punchIn == null || attendance!.punchIn!.isEmpty;
              final bool shouldPunchOut = attendance?.punchIn != null &&
                  attendance!.punchIn!.isNotEmpty &&
                  (attendance.punchOut == null || attendance.punchOut!.isEmpty);

              final String buttonText = shouldPunchIn
                  ? "Punch In"
                  : shouldPunchOut
                      ? "Punch Out"
                      : "Punch In";

              final bool isDisabled = !shouldPunchIn && !shouldPunchOut;

              return AppButton(
                backgroundColor: isDisabled ? Colors.grey : Colors.green,
                busy: _controller.isBusy.value,
                text: buttonText,
                onPressed: isDisabled ? null : () => popupDialog(),
                textStyle: const TextStyle(fontSize: 16, color: Colors.white),
                height: 40.h,
                width: Get.width - 70,
              );
            }),
          ),
        ],
      ),
    );
  }

  // 🟦 Action Buttons
  Widget _buildActionButtons(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: BorderedTextArrowButton(
                heading: "Attendance Summary",
                onTAp: () => Get.toNamed(AttendanceSummaryScreen.routeName),
              ),
            ),
          ],
        ),
        gap2,
        Row(
          children: [
            Expanded(
              child: BorderedTextArrowButton(
                heading: "Apply Leave",
                onTAp: () => Applyleave_popup(),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
