import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_xlsio/xlsio.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/Sm/features/sales_overview/widget/excelexport_fileopen.dart';
import 'package:prabhusteels/Sm/features/sales_overview/model/export_model/model_excelexport_totalsalesquantity.dart';

class ExcelExportTotalSalesQuantity {
  final Workbook _workbook = Workbook();
  late final Worksheet _sheet;
  int _rowIndex = 1;

  Future<void> generateReport({
    required List<ModelExcelexportTotalsalesquantity> data,
  }) async {
    _showLoadingDialog();

    _sheet = _workbook.worksheets[0];

    _configureColumnWidths();
    final headerStyle = _createHeaderStyle();
    final leftAlignStyle = _createAlignStyle(HAlignType.left);
    final centerAlignStyle = _createAlignStyle(HAlignType.center);
    final rightAlignStyle = _createAlignStyle(HAlignType.right);

    // Write headers at row 1
    _writeHeaders(style: headerStyle);
    _rowIndex = 2; // Data starts at row 2

    for (final item in data) {
      final cell1 = _sheet.getRangeByIndex(_rowIndex, 1);
      cell1.setText(item.employeeName ?? '');
      cell1.cellStyle = leftAlignStyle;

      final cell2 = _sheet.getRangeByIndex(_rowIndex, 2);
      cell2.setText(item.employeeCode ?? '');
      cell2.cellStyle = centerAlignStyle;

      final cell3 = _sheet.getRangeByIndex(_rowIndex, 3);
      cell3.setNumber((item.invoiceTotal ?? 0).toDouble());
      cell3.cellStyle = rightAlignStyle;

      final cell4 = _sheet.getRangeByIndex(_rowIndex, 4);
      cell4.setNumber((item.invoiceQuantity ?? 0).toDouble());
      cell4.cellStyle = centerAlignStyle;

      final cell5 = _sheet.getRangeByIndex(_rowIndex, 5);
      cell5.setText(item.invoiceDate ?? '');
      cell5.cellStyle = centerAlignStyle;

      final cell6 = _sheet.getRangeByIndex(_rowIndex, 6);
      cell6.setText(item.invoiceNumber ?? '');
      cell6.cellStyle = centerAlignStyle;

      final cell7 = _sheet.getRangeByIndex(_rowIndex, 7);
      cell7.setText(item.orderCreatedAt ?? '');
      cell7.cellStyle = centerAlignStyle;

      final cell8 = _sheet.getRangeByIndex(_rowIndex, 8);
      cell8.setText(item.paymentTerms ?? '');
      cell8.cellStyle = centerAlignStyle;

      final cell9 = _sheet.getRangeByIndex(_rowIndex, 9);
      cell9.setText(item.creditDays ?? 'Nil');
      cell9.cellStyle = centerAlignStyle;

      final cell10 = _sheet.getRangeByIndex(_rowIndex, 10);
      final formattedOrderItems = _formatOrderItems(item.orderItems);
      cell10.setText(formattedOrderItems);
      cell10.cellStyle = leftAlignStyle;
      cell10.cellStyle.wrapText = true;

      final lineCount = formattedOrderItems.split('\n').length;
      _sheet.getRangeByIndex(_rowIndex, 1).rowHeight =
          (lineCount * 16).toDouble();

      _rowIndex++;
    }

    final bytes = _workbook.saveSync();
    _workbook.dispose();

    Get.back(closeOverlays: false);
    exportDataGridToExcel_direct(bytes: bytes, filename: 'SalesReport.xlsx');
  }

  void _showLoadingDialog() {
    Get.defaultDialog(
      title: 'Excel File Is Loading...',
      titleStyle: TextStyle(
        color: AppColors.secondary,
        fontFamily: AppFonts.primaryFontFamily,
        fontSize: 15,
      ),
      content: const SizedBox(
        height: 40,
        width: 200,
        child: Center(child: Text('Excel downloading...')),
      ),
    );
  }

  void _configureColumnWidths() {
    final widths = [20, 15, 15, 15, 13, 15, 20, 15, 13, 25];
    for (int i = 0; i < widths.length; i++) {
      _sheet.getRangeByIndex(1, i + 1).columnWidth = widths[i].toDouble();
    }
  }

  Style _createHeaderStyle() {
    final style = _workbook.styles.add('HeaderStyle');
    style.bold = true;
    style.hAlign = HAlignType.center;
    return style;
  }

  Style _createAlignStyle(HAlignType hAlign,
      {VAlignType vAlign = VAlignType.center}) {
    final style = _workbook.styles.add(
      'Align_${hAlign.name}_${vAlign.name}_${DateTime.now().microsecondsSinceEpoch}',
    );
    style.hAlign = hAlign;
    style.vAlign = vAlign;
    return style;
  }

  void _writeHeaders({required Style style}) {
    final headers = [
      'Employee Name',
      'Employee Code',
      'Invoice Total',
      'Invoice Quantity',
      'Invoice Date',
      'Invoice Number',
      'Order Created Date',
      'Payment Terms',
      'Credit Days',
      'Order Items',
    ];

    for (int col = 0; col < headers.length; col++) {
      final cell = _sheet.getRangeByIndex(1, col + 1);
      cell.setText(headers[col]);
      cell.cellStyle = style;
    }
  }

  String _formatOrderItems(String? raw) {
    if (raw == null || raw.trim().isEmpty) return 'No items';

    final buffer = StringBuffer();
    final items = raw.split('|');

    for (var item in items) {
      final parts = item.trim().split(' - Rate:');
      if (parts.length == 2) {
        final product = parts[0].trim();
        final rate = parts[1].trim();
        if (product.isNotEmpty) buffer.writeln('$product');
        if (rate.isNotEmpty) buffer.writeln('Rate: $rate');
      } else {
        buffer.writeln(item.trim());
      }
    }

    return buffer.toString().trim();
  }
}
