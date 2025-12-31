import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_xlsio/xlsio.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/Dealer/feature/Home_screen/model/model_ledger.dart';
import 'package:prabhusteels/Sm/features/sales_overview/widget/excelexport_fileopen.dart';

class Excelexport_Ledger {
  var lastrow = 0;
  final Workbook workbook = Workbook();

  EXCELEXPORT_LEADGER_REPORTS({required List<ModelLedger> modeldata}) async {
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
        child: Text("Excel downloading....."),
      ),
    );

    Worksheet sheet = workbook.worksheets[0];

    // Styles
    // Define styles
    Style leftAlignStyle = workbook.styles.add('leftAlignStyle');
    leftAlignStyle.hAlign = HAlignType.left;

    Style rightAlignStyle = workbook.styles.add('rightAlignStyle');
    rightAlignStyle.hAlign = HAlignType.right;

    Style centerAlignStyle = workbook.styles.add('centerAlignStyle');
    centerAlignStyle.hAlign = HAlignType.center;

    /// 🔸 NEW: Bold header style
    Style boldHeaderStyle = workbook.styles.add('boldHeaderStyle');
    boldHeaderStyle.bold = true;
    boldHeaderStyle.hAlign = HAlignType.center;

    /// 🔸 NEW: Bold label style (for Opening/Closing Balance)
    Style boldLabelStyle = workbook.styles.add('boldLabelStyle');
    boldLabelStyle.bold = true;
    boldLabelStyle.hAlign = HAlignType.right;

    // Set column widths
    sheet.getRangeByIndex(1, 1).columnWidth = 15;
    sheet.getRangeByIndex(1, 2).columnWidth = 22;
    sheet.getRangeByIndex(1, 3).columnWidth = 20;
    sheet.getRangeByIndex(1, 4).columnWidth = 40;
    sheet.getRangeByIndex(1, 5).columnWidth = 20;
    sheet.getRangeByIndex(1, 6).columnWidth = 20;

    for (var model in modeldata) {
      lastrow++;

      /// 🔹 Opening Balance
      sheet.getRangeByName('E$lastrow').setText('Opening Balance:');
      sheet.getRangeByName('E$lastrow').cellStyle = boldLabelStyle;

      sheet.getRangeByName('F$lastrow').setText('${model.openingBalance ?? 0}');
      sheet.getRangeByName('F$lastrow').cellStyle = rightAlignStyle;

      lastrow += 2;

      /// 🔹 Headers
      sheet.getRangeByName('A$lastrow').setText('POSTING DATE');
      sheet.getRangeByName('A$lastrow').cellStyle = boldHeaderStyle;

      sheet.getRangeByName('B$lastrow').setText('DOCUMENT NUMBER');
      sheet.getRangeByName('B$lastrow').cellStyle = boldHeaderStyle;

      sheet.getRangeByName('C$lastrow').setText('V.TYPE');
      sheet.getRangeByName('C$lastrow').cellStyle = boldHeaderStyle;

      sheet.getRangeByName('D$lastrow').setText('REMARKS');
      sheet.getRangeByName('D$lastrow').cellStyle = boldHeaderStyle;

      sheet.getRangeByName('E$lastrow').setText('DEBIT');
      sheet.getRangeByName('E$lastrow').cellStyle = boldHeaderStyle;

      sheet.getRangeByName('F$lastrow').setText('CREDIT');
      sheet.getRangeByName('F$lastrow').cellStyle = boldHeaderStyle;

      lastrow += 2;

      /// 🔹 Ledger Data
      for (var ledger in model.ledger ?? []) {
        sheet.getRangeByName('A$lastrow').setText(ledger.refDate ?? '');
        sheet.getRangeByName('A$lastrow').cellStyle = centerAlignStyle;

        sheet.getRangeByName('B$lastrow').setText(ledger.docNumber ?? '');
        sheet.getRangeByName('B$lastrow').cellStyle = centerAlignStyle;

        sheet.getRangeByName('C$lastrow').setText(ledger.transType ?? '');
        sheet.getRangeByName('C$lastrow').cellStyle = centerAlignStyle;

        sheet.getRangeByName('D$lastrow').setText(ledger.contraActName ?? '');
        sheet.getRangeByName('D$lastrow').cellStyle = leftAlignStyle;

        sheet.getRangeByName('E$lastrow').setText('${ledger.debit ?? 0}');
        sheet.getRangeByName('E$lastrow').cellStyle = rightAlignStyle;

        sheet.getRangeByName('F$lastrow').setText('${ledger.credit ?? 0}');
        sheet.getRangeByName('F$lastrow').cellStyle = rightAlignStyle;

        lastrow++;
      }

      lastrow += 2;

      /// 🔹 Closing Balance
      sheet.getRangeByName('E$lastrow').setText('Closing Balance:');
      sheet.getRangeByName('E$lastrow').cellStyle = boldLabelStyle;

      sheet.getRangeByName('F$lastrow').setText('${model.closingBalance ?? 0}');
      sheet.getRangeByName('F$lastrow').cellStyle = rightAlignStyle;

      lastrow += 2;
    }

    // Save and export
    final List<int> bytes = workbook.saveSync();
    workbook.dispose();

    Get.back(closeOverlays: false);
    exportDataGridToExcel_direct(bytes: bytes, filename: "Ledger_Report.xlsx");
  }
}
