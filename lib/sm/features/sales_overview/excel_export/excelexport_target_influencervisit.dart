import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_xlsio/xlsio.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/Sm/features/sales_overview/widget/excelexport_fileopen.dart';
import 'package:prabhusteels/Sm/features/sales_overview/model/export_model/model_excelexport_targetinfluencervisit.dart';

class Excelexport_TargetandAcheivement_Influencervisit {
  final Workbook workbook = Workbook();
  int lastrow = 1;

  Future<void> EXCELEXPORT_TARGETACHEIVEMENT_INFLUENCERVISIT_REPORTS({
    required List<ModelExcelexportTargetInfluencervisit> modeldata,
  }) async {
    lastrow = 1; // Reset in case reused

    Get.defaultDialog(
      title: "Excel File Is Loading...",
      titleStyle: TextStyle(
        color: AppColors.secondary,
        fontFamily: AppFonts.primaryFontFamily,
        fontSize: 15,
      ),
      content: SizedBox(
        height: 40,
        width: 200,
        child: Center(child: Text("Excel downloading.....")),
      ),
    );

    Worksheet sheet = workbook.worksheets[0];

    // Define styles
    Style leftAlignStyle = workbook.styles.add('leftAlignStyle')
      ..hAlign = HAlignType.left;

    // Style rightAlignStyle = workbook.styles.add('rightAlignStyle')
    //   ..hAlign = HAlignType.right;

    Style centerAlignStyle = workbook.styles.add('centerAlignStyle')
      ..hAlign = HAlignType.center;

    final Style headerStyle = workbook.styles.add('headerStyle')
      ..hAlign = HAlignType.center
      ..bold = true;

    // Column widths
    sheet.getRangeByIndex(1, 1).columnWidth = 10;
    sheet.getRangeByIndex(1, 2).columnWidth = 25;
    sheet.getRangeByIndex(1, 3).columnWidth = 12;
    sheet.getRangeByIndex(1, 4).columnWidth = 15;
    sheet.getRangeByIndex(1, 5).columnWidth = 23;
    sheet.getRangeByIndex(1, 6).columnWidth = 23;
    sheet.getRangeByIndex(1, 7).columnWidth = 10;
    sheet.getRangeByIndex(1, 8).columnWidth = 10;

    // Headers
    final headers = [
      'S.No',
      'Employee Name',
      'Route Name',
      'Assigned Date',
      'Completed Visits Count',
      'Completed Customer Names',
      'Target',
      'Achieved'
    ];

    for (int i = 0; i < headers.length; i++) {
      final cell = sheet.getRangeByIndex(lastrow, i + 1);
      cell.setText(headers[i]);
      cell.cellStyle = headerStyle;
    }

    lastrow += 2;

    for (var data in modeldata) {
      sheet.getRangeByIndex(lastrow, 1)
        ..setText('${data.sNo}')
        ..cellStyle = centerAlignStyle;

      sheet.getRangeByIndex(lastrow, 2)
        ..setText('${data.employeeName}')
        ..cellStyle = leftAlignStyle;

      sheet.getRangeByIndex(lastrow, 3)
        ..setText('${data.routeName}')
        ..cellStyle = centerAlignStyle;

// Parse the date if it's a string
      DateTime? parsedDate;
      try {
        parsedDate = data.assignedDate is DateTime
            ? data.assignedDate
            : DateTime.tryParse(data.assignedDate.toString());
      } catch (_) {
        parsedDate = null;
      }

      if (parsedDate != null) {
        final cell = sheet.getRangeByIndex(lastrow, 4);
        cell.setDateTime(parsedDate);
        cell.cellStyle = centerAlignStyle;
        cell.numberFormat = 'dd/mm/yyyy'; // Or 'dd-mm-yyyy' if preferred
      } else {
        // fallback if date is invalid
        sheet.getRangeByIndex(lastrow, 4)
          ..setText('${data.assignedDate}')
          ..cellStyle = centerAlignStyle;
      }

      sheet.getRangeByIndex(lastrow, 5)
        ..setText('${data.completedVisitsCount}')
        ..cellStyle = centerAlignStyle;

      sheet.getRangeByIndex(lastrow, 6)
        ..setText('${data.completedCustomerNames}')
        ..cellStyle = leftAlignStyle;

      sheet.getRangeByIndex(lastrow, 7)
        ..setText('${data.target}')
        ..cellStyle = centerAlignStyle;

      sheet.getRangeByIndex(lastrow, 8)
        ..setText('${data.achieved}')
        ..cellStyle = centerAlignStyle;

      lastrow++;
    }

    try {
      final List<int> bytes = workbook.saveSync();
      workbook.dispose();
      Get.back(closeOverlays: false);

      exportDataGridToExcel_direct(
        bytes: bytes,
        filename: "Target_achievement_influencer_visit.xlsx",
      );
    } catch (e) {
      Get.back(closeOverlays: false);
      Get.snackbar(
        "Export Failed",
        e.toString(),
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }
}
