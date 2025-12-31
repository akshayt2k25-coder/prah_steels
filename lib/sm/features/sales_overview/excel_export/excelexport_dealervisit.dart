import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_xlsio/xlsio.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/Sm/features/sales_overview/widget/excelexport_fileopen.dart';
import 'package:prabhusteels/Sm/features/sales_overview/model/export_model/model_excelexport_dealervisit.dart';

class ExcelExportDealerVisit {
  final Workbook _workbook = Workbook();
  late final Worksheet _sheet;
  late final Style _leftAlign;
  late final Style _centerAlign;
  late final Style _rightAlign;
  late final Style _headerStyle;

  int _currentRow = 1;

  Future<void> generateReport({
    required List<ModelExcelexportDealervisit> data,
  }) async {
    _showLoadingDialog();

    _sheet = _workbook.worksheets[0];

    _initializeStyles();
    _configureSheet();
    _setHeaders();
    _populateRows(data);

    final bytes = _workbook.saveSync();
    _workbook.dispose();

    Get.back(closeOverlays: false);
    exportDataGridToExcel_direct(bytes: bytes, filename: "Dealervisit.xlsx");
  }

  void _showLoadingDialog() {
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
        child: Center(child: Text("Excel downloading.....")),
      ),
    );
  }

  void _initializeStyles() {
    _leftAlign = _workbook.styles.add('leftAlign')..hAlign = HAlignType.left;

    _centerAlign = _workbook.styles.add('centerAlign')
      ..hAlign = HAlignType.center;

    _rightAlign = _workbook.styles.add('rightAlign')
      ..hAlign = HAlignType.right
      ..vAlign = VAlignType.center;

    _headerStyle = _workbook.styles.add('headerStyle')
      ..bold = true
      ..hAlign = HAlignType.center
      ..vAlign = VAlignType.center;
  }

  void _configureSheet() {
    const List<num> columnWidths = [
      10.0,
      25,
      30,
      23,
      30,
      30,
      30,
      30,
      30,
      30,
      25
    ];

    for (int i = 0; i < columnWidths.length; i++) {
      _sheet.getRangeByIndex(1, i + 1).columnWidth =
          columnWidths[i].toDouble(); // <- cast to double
    }

    _sheet.getRangeByIndex(1, 1).rowHeight = 35;
  }

  void _setHeaders() {
    final headers = [
      'S.No',
      'Dealer Name',
      'ASO Name',
      'Purpose of Visit',
      'Remarks',
      'Item Type for Gift Marketing',
      'Stock Details for Stock Taking',
      'New Order for Casual',
      'Order Amount for Order\nTaking Casual Yes',
      'Order Items',
      'Created By'
    ];

    for (int i = 0; i < headers.length; i++) {
      final cell = _sheet.getRangeByIndex(_currentRow, i + 1)
        ..setText(headers[i])
        ..cellStyle = _headerStyle;
      if (headers[i].contains('\n')) {
        cell.cellStyle.wrapText = true;
      }
    }

    _currentRow += 2; // Leave an empty row below headers
  }

  void _populateRows(List<ModelExcelexportDealervisit> dataList) {
    for (final data in dataList) {
      int col = 1;
      final row = _currentRow;

      _writeCell(row, col++, _safeValue(data.sNo), _centerAlign);
      _writeCell(row, col++, _safeValue(data.dealerName), _leftAlign);
      _writeCell(row, col++, _safeValue(data.asoName), _leftAlign);
      _writeCell(row, col++, _safeValue(data.purposeOfVisit), _leftAlign);
      _writeCell(row, col++, _safeValue(data.remarks), _leftAlign);
      _writeCell(
          row, col++, _safeValue(data.itemTypeForGiftMarketing), _leftAlign);
      _writeCell(row, col++, _safeValue(data.stockDetailsForStockTaking),
          _centerAlign);
      _writeCell(row, col++, _safeValue(data.newOrderForCasual), _centerAlign);
      _writeCell(row, col++,
          _safeValue(data.orderAmountForOrderTakingCasualYes), _centerAlign);
      _writeCell(row, col++, _safeValue(data.orderItems), _rightAlign);
      _writeCell(row, col++, _safeValue(data.createdBy), _centerAlign);

      _currentRow++;
    }
  }

  void _writeCell(int row, int col, String text, Style style) {
    _sheet.getRangeByIndex(row, col)
      ..setText(text)
      ..cellStyle = style;
  }

  String _safeValue(dynamic value) {
    if (value == null) return 'Nil';
    final str = value.toString().trim();
    return str.isEmpty ? 'Nil' : str;
  }
}
