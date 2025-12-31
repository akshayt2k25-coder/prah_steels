import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_xlsio/xlsio.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/Sm/features/sales_overview/widget/excelexport_fileopen.dart';
import 'package:prabhusteels/Sm/features/sales_overview/model/export_model/model_excelexport_targetproduct.dart';

class ExcelExportTargetAchievementProducts {
  final Workbook _workbook = Workbook();
  late final Worksheet _sheet;
  int _currentRow = 1;

  Future<void> generateReport({
    required List<ModelExcelexportTargetProducts> modelData,
  }) async {
    if (modelData.isEmpty) {
      Get.snackbar("No Data", "No target data to export.",
          backgroundColor: Colors.orange, colorText: Colors.white);
      return;
    }

    _showLoadingDialog();
    _sheet = _workbook.worksheets[0];

    _configureSheet();
    _writeHeaders();
    _populateData(modelData);

    final List<int> bytes = _workbook.saveSync();
    _workbook.dispose();
    Get.back(closeOverlays: false);
    exportDataGridToExcel_direct(
        bytes: bytes, filename: "Target_Achievement_Target_Product.xlsx");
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

  void _configureSheet() {
    const List<double> columnWidths = [10, 25, 30, 25, 25];

    for (int i = 0; i < columnWidths.length; i++) {
      _sheet.getRangeByIndex(1, i + 1).columnWidth = columnWidths[i];
    }

    _sheet.getRangeByIndex(1, 1).rowHeight = 35;
  }

  void _writeHeaders() {
    final headerStyle = _workbook.styles.add('headerStyle')
      ..hAlign = HAlignType.center
      ..vAlign = VAlignType.center
      ..bold = true;

    final headers = [
      'S.No',
      'Employee Name',
      'Employee Email',
      'Target Tiscon',
      'Achievement Tiscon'
    ];

    for (int col = 0; col < headers.length; col++) {
      final cell = _sheet.getRangeByIndex(_currentRow, col + 1)
        ..setText(headers[col])
        ..cellStyle = headerStyle;
    }

    _currentRow += 2; // One for header, one blank row
  }

  void _populateData(List<ModelExcelexportTargetProducts> dataList) {
    final leftAlign = _workbook.styles.add('leftAlign')
      ..hAlign = HAlignType.left;
    final rightAlign = _workbook.styles.add('rightAlign')
      ..hAlign = HAlignType.right;
    final centerAlign = _workbook.styles.add('centerAlign')
      ..hAlign = HAlignType.center;

    for (final data in dataList) {
      _sheet.getRangeByIndex(_currentRow, 1)
        ..setText(_safeValue(data.sNo))
        ..cellStyle = centerAlign;

      _sheet.getRangeByIndex(_currentRow, 2)
        ..setText(_safeValue(data.employeeName))
        ..cellStyle = leftAlign;

      _sheet.getRangeByIndex(_currentRow, 3)
        ..setText(_safeValue(data.employeeEmail))
        ..cellStyle = centerAlign;

      _sheet.getRangeByIndex(_currentRow, 4)
        ..setText(_safeValue(data.targetTiscon))
        ..cellStyle = rightAlign;

      _sheet.getRangeByIndex(_currentRow, 5)
        ..setText(_safeValue(data.achievedDeliveredQuantity))
        ..cellStyle = rightAlign;

      _currentRow++;
    }
  }

  String _safeValue(dynamic value) {
    if (value == null) return 'Nil';
    final str = value.toString().trim();
    return str.isEmpty ? 'Nil' : str;
  }
}
