import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/Sm/features/sales_overview/model/model_totalsalesperformance.dart';
import 'package:prabhusteels/Sm/features/sales_overview/controller/sales_overview_controller.dart';

class SalesPerformanceSfGrid extends DataGridSource {
  SalesOverviewController controller = Get.find();
  List<DataGridRow> dataGridRows = [];
  SalesPerformanceSfGrid(
      {List<ModelsalesoverviewTotalsalesperfomace>? dataitems}) {
    if (dataitems != null) {
      for (var a in dataitems) {
        dataGridRows.add(
          DataGridRow(
            cells: [
              DataGridCell(columnName: 'Region', value: a.region),
              DataGridCell(columnName: 'Employee Type', value: a.employeeType),
              DataGridCell(columnName: 'Name', value: a.employeeName),
              DataGridCell(
                  columnName: 'Selling Quantity (TON)',
                  value: a.totalInvoiceQuantity),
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
            if (e.columnName == 'Region') {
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
            } else if (e.columnName == 'Employee Type') {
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
                  padding: const EdgeInsets.fromLTRB(7, 8, 8, 0),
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
            } else if (e.columnName == 'Name') {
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
                  padding: const EdgeInsets.fromLTRB(7, 8, 8, 0),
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
            } else if (e.columnName == 'Selling Quantity (TON)') {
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
                  padding: const EdgeInsets.fromLTRB(0, 0, 18, 0),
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
