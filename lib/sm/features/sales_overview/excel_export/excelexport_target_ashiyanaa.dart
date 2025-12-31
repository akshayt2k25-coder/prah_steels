import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_xlsio/xlsio.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/Sm/features/sales_overview/widget/excelexport_fileopen.dart';
import 'package:prabhusteels/Sm/features/sales_overview/model/export_model/model_excelexport_targetashiyana.dart';

class ExcelExportTargetAchievementAshiyanaa {
  final Workbook workbook = Workbook();
  int lastRow = 1;

  Future<void> generateReport({
    required List<ModelExcelexportTargetAshiyanaa> modelData,
  }) async {
    lastRow = 1; // reset row counter at the start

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
        child: Center(child: Text("Excel downloading...")),
      ),
    );

    Worksheet sheet = workbook.worksheets[0];

    final Style leftAlignStyle = workbook.styles.add('leftAlignStyle')
      ..hAlign = HAlignType.left;
    final Style rightAlignStyle = workbook.styles.add('rightAlignStyle')
      ..hAlign = HAlignType.right;
    final Style centerAlignStyle = workbook.styles.add('centerAlignStyle')
      ..hAlign = HAlignType.center;
    final Style headerStyle = workbook.styles.add('headerStyle')
      ..hAlign = HAlignType.center
      ..bold = true;

    final List<double> colWidths = [
      10, 20, 20, 25, 18, 40, 18, 20, 20, 20, 15, 15
    ];
    for (var i = 0; i < colWidths.length; i++) {
      sheet.getRangeByIndex(1, i + 1).columnWidth = colWidths[i];
    }

    final headers = [
      'S.No',
      'Invoice No',
      'Invoice Total',
      'Lead Customer',
      'Dealer Code',
      'Dealer Name',
      'Created By',
      'Created Date',
      'Created By Dealer Code',
      'Created By Dealer Name',
      'Target',
      'Achieved',
    ];

    for (var i = 0; i < headers.length; i++) {
      sheet.getRangeByIndex(lastRow, i + 1)
        ..setText(headers[i])
        ..cellStyle = headerStyle;
    }

    lastRow += 2; // leave a blank row after headers

    String formatDate(DateTime? date) {
      if (date == null) return '';
      return '${date.year.toString().padLeft(4, '0')}-'
          '${date.month.toString().padLeft(2, '0')}-'
          '${date.day.toString().padLeft(2, '0')}';
    }

    for (var data in modelData) {
      sheet.getRangeByIndex(lastRow, 1)
        ..setText('${data.sNo}')
        ..cellStyle = centerAlignStyle;

      sheet.getRangeByIndex(lastRow, 2)
        ..setText('${data.invoiceNo}')
        ..cellStyle = centerAlignStyle;

      sheet.getRangeByIndex(lastRow, 3)
        ..setText('${data.invoiceTotal}')
        ..cellStyle = rightAlignStyle;

      sheet.getRangeByIndex(lastRow, 4)
        ..setText('${data.leadCustomer}')
        ..cellStyle = leftAlignStyle;

      sheet.getRangeByIndex(lastRow, 5)
        ..setText('${data.dealerCode}')
        ..cellStyle = centerAlignStyle;

      sheet.getRangeByIndex(lastRow, 6)
        ..setText('${data.dealerName}')
        ..cellStyle = leftAlignStyle;

      sheet.getRangeByIndex(lastRow, 7)
        ..setText('${data.createdBy}')
        ..cellStyle = leftAlignStyle;

      sheet.getRangeByIndex(lastRow, 8)
        ..setText(formatDate(data.createdDate))
        ..cellStyle = centerAlignStyle;

      sheet.getRangeByIndex(lastRow, 9)
        ..setText('${data.createdByDealerCode}')
        ..cellStyle = leftAlignStyle;

      sheet.getRangeByIndex(lastRow, 10)
        ..setText('${data.createdByDealerName}')
        ..cellStyle = leftAlignStyle;

      sheet.getRangeByIndex(lastRow, 11)
        ..setText('${data.target}')
        ..cellStyle = centerAlignStyle;

      sheet.getRangeByIndex(lastRow, 12)
        ..setText('${data.achieved}')
        ..cellStyle = centerAlignStyle;

      lastRow++;
    }

    try {
      final bytes = workbook.saveSync();
      workbook.dispose();

      Get.back(closeOverlays: false);

      exportDataGridToExcel_direct(
        bytes: bytes,
        filename: "Target_Achievement_Ashiyanaa.xlsx",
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
