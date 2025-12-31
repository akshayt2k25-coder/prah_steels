import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/Se/feature/profile/model/model_getattendancesummary.dart';
import 'package:prabhusteels/Se/feature/profile/controller/attendance_summary_controller.dart';

class AttendanceSummarySfGrid extends DataGridSource {
  AttendanceSummaryController controller = Get.find();
  List<DataGridRow> dataGridRows = [];
  AttendanceSummarySfGrid({List<ModelGetAttendanceSummary>? dataitems}) {
    if (dataitems != null) {
      for (var a in dataitems) {
        dataGridRows.add(
          DataGridRow(
            cells: [
              DataGridCell(
                columnName: 'Date',
                value: a.date,
              ),
              DataGridCell(columnName: 'Status', value: a.status),
              DataGridCell(columnName: 'Leave Type', value: a.leavetype),
              DataGridCell(columnName: 'Punch In', value: a.punchIn),
              DataGridCell(
                  columnName: 'Starting Odometer', value: a.startingKm),
              if (a.status == "present")
                DataGridCell(columnName: 'Remarks', value: a.startingRemarks)
              else
                DataGridCell(columnName: 'Remarks', value: "----"),
              DataGridCell(columnName: 'Punch Out', value: a.punchOut),
              DataGridCell(columnName: 'Ending Odometer', value: a.endingKm),
              DataGridCell(columnName: 'Remarks', value: a.endingRemarks),
              DataGridCell(
                  columnName: 'Total Hours', value: a.totalActiveHours),
              if (a.status == "leave")
                DataGridCell(
                    columnName: 'Leave Remarks', value: a.startingRemarks)
              else
                DataGridCell(columnName: 'Leave Remarks', value: "----")
            ],
          ),
        );
      }
    }
  }
  @override
  List<DataGridRow> get rows => dataGridRows;
  @override
  DataGridRowAdapter? buildRow(DataGridRow row) {
    final index = dataGridRows.indexOf(row);
    final color = index % 2 == 0 ? Colors.white : Colors.grey.shade100;
    return DataGridRowAdapter(
        color: color,
        cells: row.getCells().map<Widget>(
          (e) {
            if (e.columnName == 'Date') {
              return Container(
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: AppColors.hintTextGrey,
                      width: 1.0,
                    ),
                  ),
                ),
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    e.value.toString(),
                    style: GoogleFonts.poppins(
                      fontSize: 14.sp,
                      color: AppColors.secondary,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              );
            } else if (e.columnName == 'Status') {
              return Container(
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: AppColors.hintTextGrey,
                      width: 1.0, // Border width
                    ),
                  ),
                ),
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: EdgeInsets.all(10.0),
                  child: Text(
                    e.value.toString(),
                    style: GoogleFonts.poppins(
                      fontSize: 14.sp,
                      color: AppColors.secondary,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              );
            } else if (e.columnName == 'Leave Type') {
              return Container(
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: AppColors.hintTextGrey,
                      width: 1.0, // Border width
                    ),
                  ),
                ),
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: EdgeInsets.all(10.0),
                  child: Text(
                    e.value.toString(),
                    style: GoogleFonts.poppins(
                      fontSize: 14.sp,
                      color: AppColors.secondary,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              );
            } else if (e.columnName == 'Punch In') {
              return Container(
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: AppColors.hintTextGrey,
                      width: 1.0,
                    ),
                  ),
                ),
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: EdgeInsets.all(10.0),
                  child: Text(
                    e.value.toString(),
                    style: GoogleFonts.poppins(
                      fontSize: 13.sp,
                      color: AppColors.secondary,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              );
            } else if (e.columnName == 'Starting Odometer') {
              return Container(
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: AppColors.hintTextGrey,
                      width: 1.0,
                    ),
                  ),
                ),
                alignment: Alignment.center,
                child: Padding(
                  padding: EdgeInsets.all(10.0),
                  child: Text(
                    e.value.toString(),
                    style: GoogleFonts.poppins(
                      fontSize: 13.sp,
                      color: AppColors.secondary,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              );
            } else if (e.columnName == 'Remarks') {
              final String remarks = e.value?.toString() ?? '';
              return Container(
                height: 80,
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: AppColors.hintTextGrey,
                      width: 1.0,
                    ),
                  ),
                ),
                alignment: Alignment.centerLeft,
                padding: const EdgeInsets.fromLTRB(8, 6, 18, 6),
                child: Scrollbar(
                  thumbVisibility: true,
                  thickness: 4,
                  radius: const Radius.circular(10),
                  child: ScrollbarTheme(
                    data: ScrollbarThemeData(
                      thumbColor: MaterialStateProperty.all<Color>(
                          AppColors.hintTextGrey),
                      thickness: MaterialStateProperty.all<double>(8),
                      radius: const Radius.circular(8),
                    ),
                    child: SingleChildScrollView(
                      scrollDirection: Axis.vertical,
                      child: Text(
                        remarks,
                        softWrap: true,
                        style: GoogleFonts.poppins(
                          fontSize: 14.sp,
                          color: AppColors.secondary,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            } else if (e.columnName == 'Punch Out') {
              return Container(
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: AppColors.hintTextGrey,
                      width: 1.0,
                    ),
                  ),
                ),
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: EdgeInsets.all(10.0),
                  child: Text(
                    e.value.toString(),
                    style: GoogleFonts.poppins(
                      fontSize: 14.sp,
                      color: AppColors.secondary,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              );
            } else if (e.columnName == 'Ending Odometer') {
              return Container(
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: AppColors.hintTextGrey,
                      width: 1.0,
                    ),
                  ),
                ),
                alignment: Alignment.center,
                child: Padding(
                  padding: EdgeInsets.all(10.0),
                  child: Text(
                    e.value.toString(),
                    style: GoogleFonts.poppins(
                      fontSize: 14.sp,
                      color: AppColors.secondary,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              );
            } else if (e.columnName == 'Total Hours') {
              return Container(
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: AppColors.hintTextGrey,
                      width: 1.0,
                    ),
                  ),
                ),
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: EdgeInsets.all(10.0),
                  child: Text(
                    e.value.toString(),
                    style: GoogleFonts.poppins(
                      fontSize: 14.sp,
                      color: AppColors.secondary,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              );
            } else if (e.columnName == 'Leave Remarks') {
              final String remarks = e.value?.toString() ?? '';
              return Container(
                height: 80,
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: AppColors.hintTextGrey,
                      width: 1.0,
                    ),
                  ),
                ),
                alignment: Alignment.centerLeft,
                padding: const EdgeInsets.fromLTRB(8, 6, 18, 6),
                child: Scrollbar(
                  thumbVisibility: true,
                  thickness: 4,
                  radius: const Radius.circular(10),
                  child: ScrollbarTheme(
                    data: ScrollbarThemeData(
                      thumbColor: MaterialStateProperty.all<Color>(
                          AppColors.hintTextGrey),
                      thickness: MaterialStateProperty.all<double>(8),
                      radius: const Radius.circular(8),
                    ),
                    child: SingleChildScrollView(
                      scrollDirection: Axis.vertical,
                      child: Text(
                        remarks,
                        softWrap: true,
                        style: GoogleFonts.poppins(
                          fontSize: 14.sp,
                          color: AppColors.secondary,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }
            return Container(
              alignment: Alignment.centerLeft,
              padding: const EdgeInsets.all(10.0),
              child: Text(
                e.value.toString(),
                style: GoogleFonts.poppins(
                  fontSize: 14.sp,
                  color: AppColors.secondary,
                  fontWeight: FontWeight.w400,
                ),
              ),
            );
          },
        ).toList());
  }
}
