import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/Se/feature/profile/widget/date_widget.dart';
import 'package:prabhusteels/Se/feature/profile/view/attendance_sfgrid_view.dart';
import 'package:prabhusteels/Se/feature/profile/controller/attendance_summary_controller.dart';

class AttendanceSummaryScreen extends StatelessWidget {
  AttendanceSummaryScreen({super.key});
  static const routeName = "/attendanceSummaryScreen";
  final controller = Get.put(AttendanceSummaryController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const CusttomCommonAppBAr(appBArName: "Attendance Summary"),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                children: [
                  Expanded(
                    child: ActiveDateFormField(
                      format: DateFormat('dd/MM/yyyy'),
                      controller: controller.fromDateController,
                      label: "From Date",
                      onSaved: (newValue) {
                        if (newValue != null) {
                          controller.updateFromDate(newValue);
                        }
                      },
                      enable: true,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ActiveDateFormField(
                      format: DateFormat('dd/MM/yyyy'),
                      controller: controller.toDateController,
                      label: "To Date",
                      onSaved: (newValue) {
                        if (newValue != null) {
                          controller.updateToDate(newValue);
                        }
                      },
                      enable: true,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: Obx(() {
                if (controller.isLoading.value) {
                  return Center(
                    child: CircularProgressIndicator(
                      strokeWidth: 0.7,
                      color: AppColors.primary,
                    ),
                  );
                }

                if (controller.errorMessage.isNotEmpty) {
                  return Center(
                    child: Text(controller.errorMessage.value),
                  );
                }

                return AttendanceSummary_SfgridView().sfgrid_desktop();
              }),
            ),
          ],
        ),
      ),
    );
  }
}

//   }
// }
