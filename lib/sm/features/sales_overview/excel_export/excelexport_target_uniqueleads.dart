import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_xlsio/xlsio.dart' hide Column;
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/Sm/features/sales_overview/widget/excelexport_fileopen.dart';
import 'package:prabhusteels/Sm/features/sales_overview/model/export_model/model_excelexport_targetuniqueleads.dart';

class ExcelexportTargetandAchievementUniqueleadsReports {
  final Workbook workbook = Workbook();
  final int startRow = 1;
  int currentRow = 1;

  Future<void> generateExcel({
    required List<ModelExcelexportTargetUniqueLeads> modelData,
  }) async {
    // Show loading
    Get.defaultDialog(
      title: "Excel File Is Loading...",
      titleStyle: TextStyle(
        color: AppColors.secondary,
        fontFamily: AppFonts.primaryFontFamily,
        fontSize: 15,
      ),
      content: const SizedBox(
        height: 40,
        width: 200,
        child: Text("Excel downloading....."),
      ),
    );

    final Worksheet sheet = workbook.worksheets[0];

    // Styles
    final Style leftAlign = workbook.styles.add('leftAlign')
      ..hAlign = HAlignType.left;
    final Style centerAlign = workbook.styles.add('centerAlign')
      ..hAlign = HAlignType.center;
    final Style rightAlign = workbook.styles.add('rightAlign')
      ..hAlign = HAlignType.right;
    final Style headerStyle = workbook.styles.add('headerStyle')
      ..hAlign = HAlignType.center
      ..bold = true;

    // Set column widths
    final List<double> columnWidths = [
      10,
      25,
      13,
      30,
      55,
      12,
      50,
      19,
      16,
      40,
      12,
      12,
      40,
      14,
      10,
      35,
      19,
      21,
      15,
      30,
      30
    ];

    for (int i = 0; i < columnWidths.length; i++) {
      sheet.getRangeByIndex(1, i + 1).columnWidth = columnWidths[i];
    }

    // Headers
    final List<String> headers = [
      'SNo',
      'Customer Name',
      'Phone',
      'City',
      'Address',
      'Type of Visit',
      'Construction Type',
      'Stage of Construction',
      'Follow Up Date',
      'Follow Up Reason',
      'Lead Score',
      'Lead Source',
      'Source Name',
      'Total Quantity',
      'Status',
      'Created By',
      'Target Unique Leads',
      'Achieved Unique Leads',
      'Created Date',
      'Order Details If Won',
      'Lost Details If Lost'
    ];

    for (int i = 0; i < headers.length; i++) {
      final cell = sheet.getRangeByIndex(currentRow, i + 1);
      cell.setText(headers[i]);
      cell.cellStyle = headerStyle;
    }

    currentRow += 2;

    final dateFormatter = DateFormat('dd-MM-yyyy');

    // Data Rows
    for (var data in modelData) {
      final row = currentRow;

      void setCell(int col, String? text, Style style, {bool wrap = false}) {
        final cell = sheet.getRangeByIndex(row, col);
        cell.setText(text ?? '');
        cell.cellStyle = style;
        if (wrap) cell.cellStyle.wrapText = true;
      }

      setCell(1, '${data.sNo}', centerAlign);
      setCell(2, data.customerName, leftAlign);
      setCell(3, data.phone, centerAlign);
      setCell(4, data.city, leftAlign);
      setCell(5, data.address, leftAlign, wrap: true);
      setCell(6, data.typeOfVisit, centerAlign, wrap: true);
      setCell(7, data.constructionType, leftAlign, wrap: true);
      setCell(8, data.stageOfConstruction, centerAlign);

      // I: Follow Up Date
      final followUpDate = data.followUpDate != null
          ? dateFormatter.format(data.followUpDate!)
          : 'Nil';
      setCell(9, followUpDate, centerAlign);

      setCell(10, data.followUpReason, leftAlign, wrap: true);
      setCell(11, data.leadScore, centerAlign);
      setCell(12, data.leadSource, leftAlign);
      setCell(13, data.sourceName, leftAlign);
      setCell(14, data.totalQuantity, rightAlign);
      setCell(15, data.status, centerAlign);
      setCell(16, data.createdBy, leftAlign);
      setCell(17, data.target.toString(), centerAlign);
      setCell(18, data.achieved.toString(), centerAlign);

      // Estimate row height based on Follow Up Reason length
      final int estimatedLines = (data.followUpReason?.length ?? 0) ~/ 50 + 1;
      final double followUpReasonRowHeight = (estimatedLines * 30).toDouble();

// Ensure a minimum row height (for consistency or visual spacing)
      final double minHeight = 45;
      final double finalRowHeight = followUpReasonRowHeight < minHeight
          ? minHeight
          : followUpReasonRowHeight;

// Apply the height to the row
      sheet.getRangeByIndex(row, 1).rowHeight = finalRowHeight;

      final CreatedDate = data.createdDate != null
          ? dateFormatter.format(data.createdDate!)
          : 'Nil';
      setCell(19, CreatedDate, centerAlign);
      ;

      setCell(20, data.orderDetailsIfWon, leftAlign, wrap: true);
      setCell(21, data.lostDetailsIfLost, leftAlign, wrap: true);

      // Auto height
      sheet.getRangeByIndex(row, 1).rowHeight = double.nan;

      currentRow++;
    }

    final List<int> bytes = workbook.saveSync();
    workbook.dispose();
    Get.back(closeOverlays: false);

    exportDataGridToExcel_direct(
      bytes: bytes,
      filename: "TargetandAchievement_Uniqueleads_Reports.xlsx",
    );
  }
}
