import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_xlsio/xlsio.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/Sm/features/sales_overview/widget/excelexport_fileopen.dart';
import 'package:prabhusteels/Sm/features/sales_overview/model/model_totalsalesperformance.dart';

class Excelexport_SalesPerformance {
  var lastrow = 0;
  // Initialize the workbook here
  final Workbook workbook = Workbook();
  int styleCounter = 0;

  EXCELEXPORT_SALESPERFORMANCE_REPORTS(
      {required List<ModelsalesoverviewTotalsalesperfomace> modeldata}) async {
    // Show loading dialog
    Get.defaultDialog(
        title: "Excel File Is Loading...",
        titleStyle: TextStyle(
            color: AppColors.secondary,
            fontFamily: AppFonts.primaryFontFamily,
            fontSize: 15),
        content: Container(
             height: 40,
        width: 200, child: Text("Excel downloading.....")));

    // Access the first worksheet from the workbook
    Worksheet sheet = workbook.worksheets[0];

    // Define styles for each column alignment
    Style leftAlignStyle = workbook.styles.add('leftAlignStyle');
    leftAlignStyle.hAlign = HAlignType.left; // Left align for the first column

    Style rightAlignStyle = workbook.styles.add('rightAlignStyle');
    rightAlignStyle.hAlign =
        HAlignType.right; // Right align for the second column

    Style centerAlignStyle = workbook.styles.add('centerAlignStyle');
    centerAlignStyle.hAlign =
        HAlignType.center; // Center align for the third column
    final Style headerStyle = workbook.styles.add('headerStyle');
    headerStyle.hAlign = HAlignType.center;
    headerStyle.bold = true;

// Set the column widths
    sheet.getRangeByIndex(1, 1).columnWidth = 20; // Column A
    sheet.getRangeByIndex(1, 2).columnWidth = 25; // Column B
    sheet.getRangeByIndex(1, 3).columnWidth = 30; // Column C
    sheet.getRangeByIndex(1, 4).columnWidth = 25; // Column D

    lastrow++;

// Set headers with style
    sheet.getRangeByName('A$lastrow')
      ..setText('Region')
      ..cellStyle = headerStyle;

    sheet.getRangeByName('B$lastrow')
      ..setText('Employee Type')
      ..cellStyle = headerStyle;

    sheet.getRangeByName('C$lastrow')
      ..setText('Employee Name')
      ..cellStyle = headerStyle;

    sheet.getRangeByName('D$lastrow')
      ..setText('Selling Quantity (TON)')
      ..cellStyle = headerStyle;

    lastrow++;
    lastrow++; // Add a blank row after headers

    // Populate the sheet with data and apply styles to each column
    for (var data in modeldata) {
      // Apply left alignment to the first column (Region)
      sheet.getRangeByName('A$lastrow').setText('${data.region}');
      sheet.getRangeByName('A$lastrow').cellStyle = leftAlignStyle;

      // Apply left alignment to the second column (Employee Type)
      sheet.getRangeByName('B$lastrow').setText('${data.employeeType}');
      sheet.getRangeByName('B$lastrow').cellStyle = leftAlignStyle;

      // Apply left alignment to the third column (Employee Name)
      sheet.getRangeByName('C$lastrow').setText('${data.employeeName}');
      sheet.getRangeByName('C$lastrow').cellStyle = leftAlignStyle;

      // Apply right alignment to the fourth column (Total Invoice Quantity)
      sheet.getRangeByName('D$lastrow').setText('${data.totalInvoiceQuantity}');
      sheet.getRangeByName('D$lastrow').cellStyle = rightAlignStyle;

      lastrow++;
    }

    // Save the workbook
    final List<int> bytes = workbook.saveSync();
    workbook.dispose(); // Dispose of the workbook after use

    // Close the loading dialog
    Get.back(closeOverlays: false);

    // Export the Excel file (custom export method)
    exportDataGridToExcel_direct(
        bytes: bytes, filename: "Salesperformance.excel");
  }
}
