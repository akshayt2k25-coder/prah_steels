import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/Dealer/feature/Home_screen/model/model_ledger.dart';

class PdfExportLedger {
  Future<void> PDFEXPORT_LEDGERS_REPORT({
    required List<ModelLedger> modeldata,
  }) async {
    /// Loading dialog
    Get.defaultDialog(
      title: "PDF File Is Loading...",
      titleStyle: TextStyle(
        color: AppColors.secondary,
        fontFamily: AppFonts.primaryFontFamily,
        fontSize: 15,
      ),
      content: const SizedBox(
        height: 40,
        width: 200,
        child: Center(child: Text("PDF downloading...")),
      ),
    );

    final PdfDocument document = PdfDocument();

    final PdfStandardFont titleFont =
        PdfStandardFont(PdfFontFamily.helvetica, 14,
            style: PdfFontStyle.bold);
    final PdfStandardFont boldFont =
        PdfStandardFont(PdfFontFamily.helvetica, 10,
            style: PdfFontStyle.bold);
    final PdfStandardFont normalFont =
        PdfStandardFont(PdfFontFamily.helvetica, 9);

    for (final model in modeldata) {
      /// First page
      final PdfPage page = document.pages.add();

      /// Title
      page.graphics.drawString(
        'Ledger Report',
        titleFont,
        bounds: const Rect.fromLTWH(250, 10, 500, 30),
      );

      /// Opening balance
      page.graphics.drawString(
        'Opening Balance:',
        boldFont,
        bounds: const Rect.fromLTWH(350, 40, 120, 20),
      );
      page.graphics.drawString(
        '${model.openingBalance ?? 0}',
        normalFont,
        bounds: const Rect.fromLTWH(470, 40, 80, 20),
      );

      /// Table
      final PdfGrid grid = PdfGrid();
      grid.columns.add(count: 6);

      /// Header
      final PdfGridRow headerRow = grid.headers.add(1)[0];
      final headers = [
        'POSTING DATE',
        'DOCUMENT NUMBER',
        'V.TYPE',
        'REMARKS',
        'DEBIT',
        'CREDIT'
      ];

      for (int i = 0; i < headers.length; i++) {
        headerRow.cells[i].value = headers[i];
        headerRow.cells[i].style = PdfGridCellStyle(
          font: boldFont,
          backgroundBrush: PdfBrushes.lightGray,
          cellPadding:
              PdfPaddings(left: 5, right: 5, top: 3, bottom: 3),
          format: PdfStringFormat(
            alignment:
                (i >= 4) ? PdfTextAlignment.right : PdfTextAlignment.center,
            lineAlignment: PdfVerticalAlignment.middle,
          ),
        );
      }

      /// Rows
      for (final ledger in model.ledger ?? []) {
        final PdfGridRow row = grid.rows.add();
        row.cells[0].value = ledger.refDate ?? '';
        row.cells[1].value = ledger.docNumber ?? '';
        row.cells[2].value = ledger.transType ?? '';
        row.cells[3].value = ledger.contraActName ?? '';
        row.cells[4].value = '${ledger.debit ?? 0}';
        row.cells[5].value = '${ledger.credit ?? 0}';

        for (int i = 0; i < row.cells.count; i++) {
          row.cells[i].style = PdfGridCellStyle(
            font: normalFont,
            cellPadding:
                PdfPaddings(left: 5, right: 5, top: 3, bottom: 3),
            format: PdfStringFormat(
              alignment:
                  (i >= 4) ? PdfTextAlignment.right : PdfTextAlignment.left,
              lineAlignment: PdfVerticalAlignment.middle,
            ),
          );
        }
      }

      /// Draw table (auto paginate)
      final PdfLayoutResult result = grid.draw(
        page: page,
        bounds: const Rect.fromLTWH(0, 70, 0, 0),
        format: PdfLayoutFormat(layoutType: PdfLayoutType.paginate),
      )!;

      /// ✅ VERY IMPORTANT PART
      /// Always use result.page (last page of table)
      PdfPage lastPage = result.page;
      double y = result.bounds.bottom + 10;

      /// If no space left → new page
      if (y > lastPage.getClientSize().height - 30) {
        lastPage = document.pages.add();
        y = 20;
      }

      /// Closing balance
      lastPage.graphics.drawString(
        'Closing Balance:',
        boldFont,
        bounds: Rect.fromLTWH(350, y, 120, 20),
      );

      lastPage.graphics.drawString(
        '${model.closingBalance ?? 0}',
        boldFont,
        bounds: Rect.fromLTWH(470, y, 80, 20),
      );
    }

    /// Save PDF
    final List<int> bytes = await document.save();
    document.dispose();

    Get.back(); // close dialog

    await saveAndOpenPdf(
      Uint8List.fromList(bytes),
      "Ledger_Report.pdf",
    );
  }
}

/// Save & Open
Future<void> saveAndOpenPdf(Uint8List bytes, String fileName) async {
  final directory = await getTemporaryDirectory();
  final path = '${directory.path}/$fileName';
  final file = File(path);
  await file.writeAsBytes(bytes, flush: true);
  await OpenFile.open(file.path);
}
