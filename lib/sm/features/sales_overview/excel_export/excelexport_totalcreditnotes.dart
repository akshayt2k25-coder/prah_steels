import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:syncfusion_flutter_xlsio/xlsio.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/Sm/features/sales_overview/widget/excelexport_fileopen.dart';
import 'package:prabhusteels/Sm/features/sales_overview/model/export_model/model_excelexport_totalcreditnotes.dart';

class ExcelExportTotalCreditNotes {
  int _lastRow = 1; // Starting row index for writing data

  final Workbook _workbook = Workbook();

  Future<void> generateReport({
    required List<ModelExcelexportTotalCreditNotes> modelData,
  }) async {
    _lastRow = 1; // Reset row count in case of reuse

    // Show loading dialog while Excel file is being prepared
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

    // Define reusable cell styles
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

    // Set column widths for columns A to H
    const List<double> columnWidths = [10, 18, 35, 20, 20, 20, 20, 20];
    for (int i = 0; i < columnWidths.length; i++) {
      sheet.getRangeByIndex(1, i + 1).columnWidth = columnWidths[i];
    }

    // Header titles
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

    // Write headers to first row
    for (int i = 0; i < headers.length; i++) {
      final cell = sheet.getRangeByIndex(_lastRow, i + 1);
      cell.setText(headers[i]);
      cell.cellStyle = headerStyle;
    }

    _lastRow += 2; // Skip one blank row after headers for better readability

    // Write each data row
    for (final data in modelData) {
      // Column A: Serial No (center)
      sheet.getRangeByIndex(_lastRow, 1)
        ..setText('${data.sNo}')
        ..cellStyle = centerAlignStyle;

      // Column B: Dealer Code (center)
      sheet.getRangeByIndex(_lastRow, 2)
        ..setText('${data.dealerCode}')
        ..cellStyle = centerAlignStyle;

      // Column C: Dealer Name (left)
      sheet.getRangeByIndex(_lastRow, 3)
        ..setText('${data.dealerName}')
        ..cellStyle = leftAlignStyle;

      // Column D: Credit Note Number (right)
      sheet.getRangeByIndex(_lastRow, 4)
        ..setText('${data.creditNoteNumber}')
        ..cellStyle = rightAlignStyle;

      // Column E: Date (center, formatted)
      final formattedDate =
          data.date != null ? DateFormat('dd/MM/yyyy').format(data.date!) : '';
      sheet.getRangeByIndex(_lastRow, 5)
        ..setText(formattedDate)
        ..cellStyle = centerAlignStyle;

      // Column F: Returned Items (multi-line, left-aligned, wrap text)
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

      // Adjust row height dynamically to fit multi-line returned items
      if (data.returnedItems != null && data.returnedItems!.isNotEmpty) {
        final itemCount = data.returnedItems!.length;
        sheet.getRangeByIndex(_lastRow, 6).rowHeight = 20 + itemCount * 45;
      }

      // Column G: Total Return Quantity (right)
      sheet.getRangeByIndex(_lastRow, 7)
        ..setText('${data.totalReturnQty ?? 0}')
        ..cellStyle = rightAlignStyle;

      // Column H: Total Return Amount (right)
      sheet.getRangeByIndex(_lastRow, 8)
        ..setText('${data.totalRowAmount ?? 0}')
        ..cellStyle = rightAlignStyle;

      _lastRow++;
    }

    // Save workbook and dispose to free memory
    final List<int> bytes = _workbook.saveSync();
    _workbook.dispose();

    // Close loading dialog
    Get.back(closeOverlays: false);

    // Call your custom method to export/open the Excel file
    exportDataGridToExcel_direct(
      bytes: bytes,
      filename: "TotalCreditNotes_Reports.xlsx",
    );
  }
}
