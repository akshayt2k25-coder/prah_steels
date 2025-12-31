import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_xlsio/xlsio.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/Sm/features/sales_overview/widget/excelexport_fileopen.dart';
import 'package:prabhusteels/Sm/features/sales_overview/model/export_model/model_excelexport_totalleadgenerated.dart';

class ExcelExportTotalLeadGenerated {
  final Workbook _workbook = Workbook();
  late final Worksheet _sheet;
  int _rowIndex = 1;

  Future<void> generateReport({
    required List<ModelExcelexportTotalleadgenerated> data,
  }) async {
    _showLoadingDialog();

    _sheet = _workbook.worksheets[0];

    _configureColumnWidths();
    final headerStyle = _createHeaderStyle();
    final leftAlignStyle =
        _createAlignStyle(HAlignType.left, vAlign: VAlignType.center);
    final centerAlignStyle =
        _createAlignStyle(HAlignType.center, vAlign: VAlignType.center);
    final rightAlignStyle =
        _createAlignStyle(HAlignType.right, vAlign: VAlignType.center);

    _writeHeaders(style: headerStyle);
    _rowIndex += 2; // Skip line after header

    for (final item in data) {
      final cells = [
        item.serialNo ?? 1,
        item.employeeName ?? '',
        item.employeeCode ?? '',
        item.customerType ?? '',
        item.customerName ?? '',
        item.city ?? '',
        item.location ?? '',
        item.phone ?? '',
        item.address ?? '',
        item.district ?? '',
        item.typeOfVisit ?? '',
        item.constructionType ?? '',
        item.stageOfConstruction ?? '',
        item.followUpDate ?? '',
        item.leadScore ?? '',
        item.leadSource ?? '',
        item.sourceName ?? '',
        (item.totalQuantity ?? 0).toString(),
        item.status ?? '',
        (item.lostVolume ?? 0).toString(),
        item.lostToCompetitor ?? '',
        item.reasonForLost ?? '',
        (item.orderTotalAmount ?? 0).toString(),
        item.dealerName ?? '',
        item.paymentTerm ?? '',
        _formatOrderItems(item.orderItems ?? ""),
      ];

      final styles = [
        centerAlignStyle,
        leftAlignStyle,
        centerAlignStyle,
        centerAlignStyle,
        centerAlignStyle,
        leftAlignStyle,
        leftAlignStyle,
        centerAlignStyle,
        leftAlignStyle,
        leftAlignStyle,
        centerAlignStyle,
        leftAlignStyle,
        centerAlignStyle,
        centerAlignStyle,
        centerAlignStyle,
        centerAlignStyle,
        centerAlignStyle,
        rightAlignStyle,
        centerAlignStyle,
        rightAlignStyle,
        centerAlignStyle,
        centerAlignStyle,
        rightAlignStyle,
        centerAlignStyle,
        centerAlignStyle,
        centerAlignStyle,
      ];

      double addressRowHeight = 50;
      double orderItemsRowHeight = 0;

      for (int col = 0; col < cells.length; col++) {
        final cell = _sheet.getRangeByIndex(_rowIndex, col + 1);
        final value = cells[col];

        if (value is num) {
          cell.setNumber(value.toDouble());
        } else {
          cell.setText(value.toString());
        }

        final style = (col < styles.length) ? styles[col] : centerAlignStyle;

        // Wrap text for Address column and estimate height
        if (col == 8) {
          style.wrapText = true;
          final lineCount = value.toString().split('\n').length;
          addressRowHeight = (lineCount * 65).toDouble();
        }

        // Wrap text for Order Items column and estimate height
        if (col == 25) {
          style.wrapText = true;
          final lineCount = value.toString().split('\n').length;
          orderItemsRowHeight = (lineCount * 30).toDouble();
        }

        cell.cellStyle = style;
      }
      final maxHeight = [
        50, // minimum row height
        addressRowHeight,
        orderItemsRowHeight,
      ].reduce((a, b) => a > b ? a : b).toDouble();

      _sheet.getRangeByIndex(_rowIndex, 1).rowHeight = maxHeight;

      _rowIndex++;
    }

    final bytes = _workbook.saveSync();
    _workbook.dispose();

    Get.back(closeOverlays: false);
    exportDataGridToExcel_direct(bytes: bytes, filename: 'Leadreport.excel');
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
        child: Center(child: Text('Excel downloading......')),
      ),
    );
  }

  void _configureColumnWidths() {
    final widths = [
      8,
      20,
      15,
      18,
      28,
      18,
      30,
      18,
      30,
      15,
      16,
      50,
      23,
      15,
      13,
      13,
      18,
      18,
      19,
      13,
      18,
      18,
      20,
      35,
      18,
      25,
    ];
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
      'Serial No',
      'Employee Name',
      'Employee Code',
      'Customer Type',
      'Customer Name',
      'City',
      'Location',
      'Phone',
      'Address',
      'District',
      'Type of Visit',
      'Construction Type',
      'Stage of Construction',
      'Follow Up Date',
      'Lead Score',
      'Lead Source',
      'Source Name',
      'Total Quantity',
      'Status',
      'Lost Volume',
      'Lost to Competitor',
      'Reason for Lost',
      'Order Total Amount',
      'Dealer Name',
      'Payment Term',
      'Order Items',
    ];

    for (int col = 0; col < headers.length; col++) {
      final cell = _sheet.getRangeByIndex(_rowIndex, col + 1);
      cell.setText(headers[col]);
      cell.cellStyle = style;
    }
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
