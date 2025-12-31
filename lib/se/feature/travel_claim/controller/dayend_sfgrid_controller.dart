import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/Se/feature/travel_claim/model/model_sfgrid_travel_claim.dart';
import 'package:prabhusteels/Se/feature/travel_claim/controller/travel_claim_controller.dart';

class DayendSfGrid extends DataGridSource {
  TravelclaimController controller = Get.find();
  List<DataGridRow> dataGridRows = [];
  DayendSfGrid({List<ExpenseDatum>? dataitems}) {
    if (dataitems != null && dataitems.isNotEmpty) {
      for (var a in dataitems) {
        dataGridRows.add(
          DataGridRow(
            cells: [
              DataGridCell(columnName: 'Date', value: a.date ?? ""),
              DataGridCell(
                  columnName: 'Travel Method', value: a.travelMethod ?? ""),
              DataGridCell(columnName: 'Charge for 1 Km', value: a.rate ?? 0),
              DataGridCell(
                  columnName: 'Total Kilometer', value: a.kmTraveled ?? 0),
              DataGridCell(
                  columnName: 'Other Expenses', value: a.otherExpense ?? 0),
              DataGridCell(columnName: 'Route', value: a.route ?? ""),
              DataGridCell(columnName: 'Reason', value: a.remarks ?? ""),
              DataGridCell(
                  columnName: 'Total Amount', value: a.totalAmount ?? 0),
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
            } else if (e.columnName == 'Travel Method') {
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
            } else if (e.columnName == 'Charge for 1 Km') {
              return Container(
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: AppColors.hintTextGrey,
                      width: 1.0, // Border width
                    ),
                  ),
                ),
                alignment: Alignment.centerRight,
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
            } else if (e.columnName == 'Total Kilometer') {
              return Container(
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: AppColors.hintTextGrey,
                      width: 1.0,
                    ),
                  ),
                ),
                alignment: Alignment.centerRight,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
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
            } else if (e.columnName == 'Other Expenses') {
              return Container(
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: AppColors.hintTextGrey,
                      width: 1.0,
                    ),
                  ),
                ),
                alignment: Alignment.centerRight,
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
            } else if (e.columnName == 'Route') {
              final String route = e.value?.toString() ?? '';
              return Container(
                height: 80, // ✅ REQUIRED: fixed height for scrolling
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: AppColors.hintTextGrey,
                      width: 1.0,
                    ),
                  ),
                ),
                alignment: Alignment.centerLeft,
               padding: const EdgeInsets.all(8.0),
                child: Scrollbar(
                  //   controller: _remarksScrollController,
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
                      //controller: _remarksScrollController,
                      scrollDirection: Axis.vertical,
                      child: Text(
                        route,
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
            } else if (e.columnName == 'Reason') {
              final String remarks = e.value?.toString() ?? '';
              return Container(
                height: 80, // ✅ REQUIRED: fixed height for scrolling
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: AppColors.hintTextGrey,
                      width: 1.0,
                    ),
                  ),
                ),
                alignment: Alignment.centerLeft,
                padding: const EdgeInsets.all(8.0),
                child: Scrollbar(
                  //   controller: _remarksScrollController,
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
                      //controller: _remarksScrollController,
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
            } else if (e.columnName == 'Total Amount') {
              return Container(
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: AppColors.hintTextGrey,
                      width: 1.0,
                    ),
                  ),
                ),
                alignment: Alignment.centerRight,
                child: Padding(
                 padding: const EdgeInsets.fromLTRB(8,8,16,8),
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
