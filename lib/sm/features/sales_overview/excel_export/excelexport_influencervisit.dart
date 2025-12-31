import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:syncfusion_flutter_xlsio/xlsio.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/Sm/features/sales_overview/widget/excelexport_fileopen.dart';
import 'package:prabhusteels/Sm/features/sales_overview/model/export_model/model_excelexport_influencervisit.dart';

class ExcelExportInfluencerVisit {
  final Workbook _workbook = Workbook();
  int _lastRow = 1;

  Future<void> generateReport(
      {required List<ModelExcelexportInfluencervisit> modelData}) async {
    // Show loading dialog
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

    // Set column widths (A-Y)
    final List<double> columnWidths = [
      10,
      25,
      13,
      15,
      20,
      20,
      15,
      15,
      25,
      25,
      20,
      20,
      20,
      18,
      25,
      25,
      25,
      25,
      25,
      20,
      20,
      20,
      20,
      25,
      18
    ];

    for (int i = 0; i < columnWidths.length; i++) {
      sheet.getRangeByIndex(1, i + 1).columnWidth = columnWidths[i];
    }

    // Write headers
    final List<String> headers = [
      'S.No',
      'Influencer Name',
      'Phone',
      'Influencer Type',
      'Visit Type',
      'Purpose',
      'District',
      'Lead Type',
      'Current Project',
      'Upcoming Project',
      'Steel Used',
      'Total Deal Volume',
      'Status',
      'Follow Up Date',
      'Follow Up Reason',
      'Lost Volume',
      'Lost To Competitor',
      'Reason For Lost',
      'Dealer Won',
      'Payment Terms',
      'Credit Days',
      'Order Total Amount',
      'Product Details',
      'Created By',
      'Created At',
    ];

    for (int i = 0; i < headers.length; i++) {
      final cell = sheet.getRangeByIndex(_lastRow, i + 1);
      cell.setText(headers[i]);
      cell.cellStyle = headerStyle;
    }

    _lastRow += 2; // Blank row after headers

    for (final data in modelData) {
      sheet.getRangeByIndex(_lastRow, 1)
        ..setText(data.sNo?.toString().trim().isEmpty ?? true
            ? 'Nil'
            : data.sNo.toString())
        ..cellStyle = centerAlignStyle;

      sheet.getRangeByIndex(_lastRow, 2)
        ..setText(data.influencerName?.trim().isEmpty ?? true
            ? 'Nil'
            : data.influencerName!)
        ..cellStyle = leftAlignStyle;

      sheet.getRangeByIndex(_lastRow, 3)
        ..setText(data.phone?.trim().isEmpty ?? true ? 'Nil' : data.phone!)
        ..cellStyle = centerAlignStyle;

      sheet.getRangeByIndex(_lastRow, 4)
        ..setText(data.influencerType?.trim().isEmpty ?? true
            ? 'Nil'
            : data.influencerType!)
        ..cellStyle = centerAlignStyle;

      sheet.getRangeByIndex(_lastRow, 5)
        ..setText(
            data.visitType?.trim().isEmpty ?? true ? 'Nil' : data.visitType!)
        ..cellStyle = centerAlignStyle;

      sheet.getRangeByIndex(_lastRow, 6)
        ..setText(data.purpose?.trim().isEmpty ?? true ? 'Nil' : data.purpose!)
        ..cellStyle = leftAlignStyle;

      sheet.getRangeByIndex(_lastRow, 7)
        ..setText(
            data.district?.trim().isEmpty ?? true ? 'Nil' : data.district!)
        ..cellStyle = leftAlignStyle;

      sheet.getRangeByIndex(_lastRow, 8)
        ..setText(
            data.leadType?.trim().isEmpty ?? true ? 'Nil' : data.leadType!)
        ..cellStyle = leftAlignStyle;

      sheet.getRangeByIndex(_lastRow, 9)
        ..setText(data.currentProject?.trim().isEmpty ?? true
            ? 'Nil'
            : data.currentProject!)
        ..cellStyle = leftAlignStyle;

      sheet.getRangeByIndex(_lastRow, 10)
        ..setText(data.upcomingProject?.trim().isEmpty ?? true
            ? 'Nil'
            : data.upcomingProject!)
        ..cellStyle = leftAlignStyle;

      sheet.getRangeByIndex(_lastRow, 11)
        ..setText(
            data.steelUsed?.trim().isEmpty ?? true ? 'Nil' : data.steelUsed!)
        ..cellStyle = leftAlignStyle;

      sheet.getRangeByIndex(_lastRow, 12)
        ..setText(data.totalDealVolume?.trim().isEmpty ?? true
            ? 'Nil'
            : data.totalDealVolume!)
        ..cellStyle = centerAlignStyle;

      sheet.getRangeByIndex(_lastRow, 13)
        ..setText(data.status?.trim().isEmpty ?? true ? 'Nil' : data.status!)
        ..cellStyle = centerAlignStyle;

      sheet.getRangeByIndex(_lastRow, 14)
        ..setText(data.followUpDate?.trim().isEmpty ?? true
            ? 'Nil'
            : data.followUpDate!)
        ..cellStyle = centerAlignStyle;

      sheet.getRangeByIndex(_lastRow, 15)
        ..setText(data.followUpReason?.trim().isEmpty ?? true
            ? 'Nil'
            : data.followUpReason!)
        ..cellStyle = leftAlignStyle;

      sheet.getRangeByIndex(_lastRow, 16)
        ..setText(
            data.lostVolume?.trim().isEmpty ?? true ? 'Nil' : data.lostVolume!)
        ..cellStyle = centerAlignStyle;

      sheet.getRangeByIndex(_lastRow, 17)
        ..setText(data.lostToCompetitor?.trim().isEmpty ?? true
            ? 'Nil'
            : data.lostToCompetitor!)
        ..cellStyle = leftAlignStyle;

      sheet.getRangeByIndex(_lastRow, 18)
        ..setText(data.reasonForLost?.trim().isEmpty ?? true
            ? 'Nil'
            : data.reasonForLost!)
        ..cellStyle = leftAlignStyle;

      sheet.getRangeByIndex(_lastRow, 19)
        ..setText(
            data.dealerWon?.trim().isEmpty ?? true ? 'Nil' : data.dealerWon!)
        ..cellStyle = centerAlignStyle;

      sheet.getRangeByIndex(_lastRow, 20)
        ..setText(data.paymentTerms?.trim().isEmpty ?? true
            ? 'Nil'
            : data.paymentTerms!)
        ..cellStyle = centerAlignStyle;

      sheet.getRangeByIndex(_lastRow, 21)
        ..setText(
            data.creditDays?.trim().isEmpty ?? true ? 'Nil' : data.creditDays!)
        ..cellStyle = centerAlignStyle;

      sheet.getRangeByIndex(_lastRow, 22)
        ..setText(data.orderTotalAmount?.trim().isEmpty ?? true
            ? 'Nil'
            : data.orderTotalAmount!)
        ..cellStyle = rightAlignStyle;

      sheet.getRangeByIndex(_lastRow, 23)
        ..setText(data.productDetails?.trim().isEmpty ?? true
            ? 'Nil'
            : data.productDetails!)
        ..cellStyle = rightAlignStyle;

      sheet.getRangeByIndex(_lastRow, 24)
        ..setText(
            data.createdBy?.trim().isEmpty ?? true ? 'Nil' : data.createdBy!)
        ..cellStyle = leftAlignStyle;

      final DateFormat dateFormat = DateFormat('dd/MM/yyyy');
      final String formattedDate =
          data.createdAt != null ? dateFormat.format(data.createdAt!) : 'Nil';

      sheet.getRangeByIndex(_lastRow, 25)
        ..setText(formattedDate)
        ..cellStyle = centerAlignStyle;

      _lastRow++;
    }

    // Save workbook
    final List<int> bytes = _workbook.saveSync();
    _workbook.dispose();

    // Close loading dialog
    Get.back(closeOverlays: false);

    // Export the Excel file using your custom method
    exportDataGridToExcel_direct(
      bytes: bytes,
      filename: "InfluencerVisit_Report.xlsx",
    );
  }
}
