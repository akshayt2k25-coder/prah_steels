import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:syncfusion_flutter_xlsio/xlsio.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/Sm/features/sales_overview/widget/excelexport_fileopen.dart';
import 'package:prabhusteels/Sm/features/sales_overview/model/export_model/model_excelexport_totalcreditnotes.dart';

class ExcelExportTotalCreditNotes {
  int _lastRow = 1;

  final Workbook _workbook = Workbook();

  Future<void> generateReport({
    required List<ModelExcelexportTotalCreditNotes> modelData,
  }) async {
    _lastRow = 1;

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
      barrierDismissible: false,
    );

    final Worksheet sheet = _workbook.worksheets[0];

    final Style leftAlignStyle = _workbook.styles.add('leftAlignStyle')
      ..hAlign = HAlignType.left
      ..vAlign = VAlignType.center;

    final Style rightAlignStyle = _workbook.styles.add('rightAlignStyle')
      ..hAlign = HAlignType.right
      ..vAlign = VAlignType.center;

    final Style centerAlignStyle = _workbook.styles.add('centerAlignStyle')
      ..hAlign = HAlignType.center
      ..vAlign = VAlignType.center;

    final Style headerStyle = _workbook.styles.add('headerStyle')
      ..hAlign = HAlignType.center
      ..vAlign = VAlignType.center
      ..bold = true;

    const List<double> columnWidths = [10, 18, 35, 20, 20, 20, 20, 20];
    for (int i = 0; i < columnWidths.length; i++) {
      sheet.getRangeByIndex(1, i + 1).columnWidth = columnWidths[i];
    }

    final List<String> headers = [
      'Serial No.',
      'Dealer Code',
      'Dealer Name',
      'Credit Note Number',
      'Date',
      'Returned Items',
      'Total Return Quantity',
      'Total Return Amount',
    ];

    for (int i = 0; i < headers.length; i++) {
      final cell = sheet.getRangeByIndex(_lastRow, i + 1);
      cell.setText(headers[i]);
      cell.cellStyle = headerStyle;
    }

    _lastRow += 2; // Skip one blank row after headers for better readability

    for (final data in modelData) {
      sheet.getRangeByIndex(_lastRow, 1)
        ..setText('${data.sNo}')
        ..cellStyle = centerAlignStyle;

      sheet.getRangeByIndex(_lastRow, 2)
        ..setText('${data.dealerCode}')
        ..cellStyle = centerAlignStyle;

      sheet.getRangeByIndex(_lastRow, 3)
        ..setText('${data.dealerName}')
        ..cellStyle = leftAlignStyle;

      sheet.getRangeByIndex(_lastRow, 4)
        ..setText('${data.creditNoteNumber}')
        ..cellStyle = rightAlignStyle;

      final formattedDate =
          data.date != null ? DateFormat('dd/MM/yyyy').format(data.date!) : '';
      sheet.getRangeByIndex(_lastRow, 5)
        ..setText(formattedDate)
        ..cellStyle = centerAlignStyle;

      String returnedItemsText = 'Nil';
      if (data.returnedItems != null && data.returnedItems!.isNotEmpty) {
        returnedItemsText = data.returnedItems!.map((item) {
          final product = item['product_type'] ?? 'N/A';
          final qty = item['quantity'] ?? 0;
          final rate = item['rate'] ?? 0;
          final total = item['totalAmount'] ?? 0;
          return 'Product: $product\nQty: $qty\nRate: $rate\nTotal: $total';
        }).join('\n\n');
      }
      final returnedItemsCell = sheet.getRangeByIndex(_lastRow, 6);
      returnedItemsCell.setText(returnedItemsText);
      returnedItemsCell.cellStyle
        ..wrapText = true
        ..hAlign = HAlignType.left
        ..vAlign = VAlignType.top;

      if (data.returnedItems != null && data.returnedItems!.isNotEmpty) {
        final itemCount = data.returnedItems!.length;
        sheet.getRangeByIndex(_lastRow, 6).rowHeight = 20 + itemCount * 45;
      }

      sheet.getRangeByIndex(_lastRow, 7)
        ..setText('${data.totalReturnQty ?? 0}')
        ..cellStyle = rightAlignStyle;

      sheet.getRangeByIndex(_lastRow, 8)
        ..setText('${data.totalRowAmount ?? 0}')
        ..cellStyle = rightAlignStyle;

      _lastRow++;
    }

    final List<int> bytes = _workbook.saveSync();
    _workbook.dispose();

    Get.back(closeOverlays: false);

    exportDataGridToExcel_direct(
      bytes: bytes,
      filename: "TotalCreditNotes_Reports.xlsx",
    );
  }
}
