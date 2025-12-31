import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_xlsio/xlsio.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/Sm/features/sales_overview/widget/excelexport_fileopen.dart';
import 'package:prabhusteels/Sm/features/sales_overview/model/export_model/model_excelexport_totalcollectionaganistoutstandingpayment.dart';
import 'package:intl/intl.dart';

class ExcelExportTotalCollectionAgainstOutstandingPayment {
  final Workbook workbook = Workbook();
  int currentRow = 1;

  final DateFormat dateFormatter = DateFormat('dd-MM-yyyy');

  Future<void> exportReport({
    required List<ModelExcelexportTotalCollectionAgainstOutstandingPayments> modelData,
  }) async {
    // Show loading dialog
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
        child: Center(child: Text("Excel downloading...")),
      ),
    );

    final Worksheet sheet = workbook.worksheets[0];

    // Define styles with horizontal and vertical alignment
    final Style headerStyle = workbook.styles.add('headerStyle')
      ..hAlign = HAlignType.center
      ..vAlign = VAlignType.center
      ..bold = true;

    final Style leftAlignStyle = workbook.styles.add('leftAlignStyle')
      ..hAlign = HAlignType.left
      ..vAlign = VAlignType.center;

    final Style rightAlignStyle = workbook.styles.add('rightAlignStyle')
      ..hAlign = HAlignType.right
      ..vAlign = VAlignType.center;

    final Style centerAlignStyle = workbook.styles.add('centerAlignStyle')
      ..hAlign = HAlignType.center
      ..vAlign = VAlignType.center;

    // Set column widths
    final List<double> columnWidths = [10, 15, 38, 20, 25, 20];
    for (int i = 0; i < columnWidths.length; i++) {
      sheet.getRangeByIndex(1, i + 1).columnWidth = columnWidths[i];
    }

    // Write headers
    final List<String> headers = [
      'Serial No',
      'Dealer Code',
      'Dealer Name',
      'Outstanding Amount',
      'Payment Date',
      'Payment Document No',
    ];

    for (int i = 0; i < headers.length; i++) {
      final cell = sheet.getRangeByIndex(currentRow, i + 1);
      cell.setText(headers[i]);
      cell.cellStyle = headerStyle;
    }

    currentRow += 2; // Skip one row after headers

    // Write data rows
    for (final data in modelData) {
      sheet.getRangeByIndex(currentRow, 1)
        ..setText('${data.sNo}')
        ..cellStyle = centerAlignStyle;

      sheet.getRangeByIndex(currentRow, 2)
        ..setText('${data.dealerCode}')
        ..cellStyle = centerAlignStyle;

      sheet.getRangeByIndex(currentRow, 3)
        ..setText('${data.dealerName}')
        ..cellStyle = leftAlignStyle;

      sheet.getRangeByIndex(currentRow, 4)
        ..setText('${data.paymentAmount}')
        ..cellStyle = rightAlignStyle;

      sheet.getRangeByIndex(currentRow, 5)
        ..setText(data.paymentDate != null
            ? dateFormatter.format(data.paymentDate!)
            : 'Nil')
        ..cellStyle = centerAlignStyle;

      sheet.getRangeByIndex(currentRow, 6)
        ..setText('${data.paymentDocumentNo}')
        ..cellStyle = centerAlignStyle;

      currentRow++;
    }

    // Save, dispose, close dialog and export file
    final List<int> bytes = workbook.saveSync();
    workbook.dispose();
    Get.back(closeOverlays: false);

    exportDataGridToExcel_direct(
      bytes: bytes,
      filename: "TotalCollectionAgainstOutstandingPayment_Reports.xlsx",
    );
  }
}
