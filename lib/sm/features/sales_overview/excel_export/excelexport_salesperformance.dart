import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_xlsio/xlsio.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/Sm/features/sales_overview/widget/excelexport_fileopen.dart';
import 'package:prabhusteels/Sm/features/sales_overview/model/model_totalsalesperformance.dart';

class Excelexport_SalesPerformance {
  var lastrow = 0;
  
  final Workbook workbook = Workbook();
  int styleCounter = 0;

  EXCELEXPORT_SALESPERFORMANCE_REPORTS(
      {required List<ModelsalesoverviewTotalsalesperfomace> modeldata}) async {
  
    Get.defaultDialog(
        title: "Excel File Is Loading...",
        titleStyle: TextStyle(
            color: AppColors.secondary,
            fontFamily: AppFonts.primaryFontFamily,
            fontSize: 15),
        content: Container(
             height: 40,
        width: 200, child: Text("Excel downloading.....")));

  
    Worksheet sheet = workbook.worksheets[0];

    // Define styles for each column alignment
    Style leftAlignStyle = workbook.styles.add('leftAlignStyle');
    leftAlignStyle.hAlign = HAlignType.left; 

    Style rightAlignStyle = workbook.styles.add('rightAlignStyle');
    rightAlignStyle.hAlign =
        HAlignType.right;

    Style centerAlignStyle = workbook.styles.add('centerAlignStyle');
    centerAlignStyle.hAlign =
        HAlignType.center;
    final Style headerStyle = workbook.styles.add('headerStyle');
    headerStyle.hAlign = HAlignType.center;
    headerStyle.bold = true;


    sheet.getRangeByIndex(1, 1).columnWidth = 20; 
    sheet.getRangeByIndex(1, 2).columnWidth = 25; 
    sheet.getRangeByIndex(1, 3).columnWidth = 30; 
    sheet.getRangeByIndex(1, 4).columnWidth = 25; 

    lastrow++;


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
    lastrow++; 


    for (var data in modeldata) {

      sheet.getRangeByName('A$lastrow').setText('${data.region}');
      sheet.getRangeByName('A$lastrow').cellStyle = leftAlignStyle;

      sheet.getRangeByName('B$lastrow').setText('${data.employeeType}');
      sheet.getRangeByName('B$lastrow').cellStyle = leftAlignStyle;

      sheet.getRangeByName('C$lastrow').setText('${data.employeeName}');
      sheet.getRangeByName('C$lastrow').cellStyle = leftAlignStyle;

      sheet.getRangeByName('D$lastrow').setText('${data.totalInvoiceQuantity}');
      sheet.getRangeByName('D$lastrow').cellStyle = rightAlignStyle;

      lastrow++;
    }


    final List<int> bytes = workbook.saveSync();
    workbook.dispose(); 

    Get.back(closeOverlays: false);

    exportDataGridToExcel_direct(
        bytes: bytes, filename: "Salesperformance.excel");
  }
}
