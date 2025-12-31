import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart';
import 'package:prabhusteels/Dealer/feature/credit_notes/model/model_credit_notes_download.dart';

class CreditNotesPdfGenerator {
  Future<void> generatePdfAndOpen(
      {required ModelCreditnotedownload modelData}) async {
    try {
      final PdfDocument document = PdfDocument();
      document.pageSettings.orientation = PdfPageOrientation.landscape;
      document.pageSettings.size = PdfPageSize.a4;
      final page = document.pages.add();
      const double margin = 10;
      final double pageWidth = page.getClientSize().width;
      final double contentWidth = pageWidth - 2 * margin;
      double startX = margin;
      double startY = margin;
      final PdfPen blackPen = PdfPen(PdfColor(0, 0, 0), width: 0.5);
      final PdfBrush blackBrush = PdfBrushes.black;
      final PdfFont fontRegular = PdfStandardFont(PdfFontFamily.helvetica, 6);
      final PdfFont fontBold =
          PdfStandardFont(PdfFontFamily.helvetica, 9, style: PdfFontStyle.bold);
      final PdfFont fontHeader =
          PdfStandardFont(PdfFontFamily.helvetica, 7, style: PdfFontStyle.bold);

// Draw white background for main content area
      page.graphics.drawRectangle(
        pen: blackPen,
        brush: PdfBrushes.white,
        bounds: Rect.fromLTWH(startX, startY, contentWidth, 400),
      );

// Header section rectangle
      const double headerHeight = 60;
      page.graphics.drawRectangle(
        pen: blackPen,
        bounds: Rect.fromLTWH(startX, startY, contentWidth, headerHeight),
      );

// Load logo image
      final ByteData imageData = await rootBundle.load('asset/credit_logo.png');
      final PdfBitmap logoImage = PdfBitmap(imageData.buffer.asUint8List());

// Draw logo on left within header with some padding
      final double logoWidth = 180;
      final double logoHeight = 40;
      page.graphics.drawImage(
        logoImage,
        Rect.fromLTWH(startX + 5, startY + 5, logoWidth, logoHeight),
      );
      final double infoStartX = startX + logoWidth + 10;
      page.graphics.drawString(
        "${modelData.company?.companyName ?? 'Company Name'}",
        fontBold,
        brush: blackBrush,
        bounds: Rect.fromLTWH(infoStartX, startY + 5, 250, 20),
      );
      page.graphics.drawString(
        "${modelData.company?.companyName ?? 'Company Name'}, ${modelData.company?.companyAddress ?? 'Address not available'}\n"
        "PAN No : ${modelData.company?.pan ?? 'PAN not available'} ,"
        "Email Id : ${modelData.company?.email ?? 'Email not available'},"
        "Phone No: ${modelData.company?.phone ?? 'Phone not available'},\n"
        "GSTN No : ${modelData.company?.gstNo ?? 'GSTN not available'} ,"
        "GSTN Type : ${modelData.company?.gstType ?? 'Type not available'} ",
        fontRegular,
        brush: blackBrush,
        bounds: Rect.fromLTWH(infoStartX, startY + 25, 250, 25),
      );
      const double titleWidth = 100;
      page.graphics.drawString(
        'AR Credit Memo',
        fontBold,
        brush: blackBrush,
        bounds: Rect.fromLTWH(startX - 50 + contentWidth - titleWidth - 5,
            startY + 10, titleWidth, 20),
      );

      // ** Load QR code image from URL **
      PdfBitmap? qrBitmap;
      if (modelData.qrCode.isNotEmpty) {
        try {
          final uri = Uri.parse(modelData.qrCode);
          final response = await http.get(uri);
          if (response.statusCode == 200) {
            final Uint8List qrBytes = response.bodyBytes;
            qrBitmap = PdfBitmap(qrBytes);
          } else {
            debugPrint('Error downloading QR image: ${response.statusCode}');
          }
        } catch (ex) {
          debugPrint('Error parsing or fetching QR code: $ex');
        }
      }

      if (qrBitmap != null) {
        final double qrSize = 45; // size of square
        final double squareSize = qrSize + 4; // extra padding for border
        // Square's top-right corner
        final double squareX = startX + contentWidth - squareSize - 5;
        final double squareY = startY + 5;
        page.graphics.drawRectangle(
          pen: blackPen,
          brush: PdfBrushes.white,
          bounds: Rect.fromLTWH(squareX, squareY, squareSize, squareSize),
        );

        // Draw QR image inside that square with small padding
        page.graphics.drawImage(
          qrBitmap,
          Rect.fromLTWH(squareX + 2, squareY + 2, qrSize, qrSize),
        );
      }

      /// ---------------------- Two-line Column Section ----------------------
      List<List<String>> twoLineColumns = [
        [
          'GSTN No   :  ${modelData.company?.gstNo ?? 'GSTN not available'}',
          'GSTN Type    :  ${modelData.company?.gstType ?? 'Type not available'}'
        ],
        [
          'Credit Memo Number',
          ' ${modelData.creditMemo?.number ?? 'Number not available'}'
        ],
        [
          'Credit Memo Date',
          '${modelData.creditMemo?.date ?? 'Date not available'}'
        ],
        [
          'Customer Ref No',
          '${modelData.creditMemo?.customerRefNo ?? 'Customer Ref No not available'}'
        ],
        [
          'Ack No : ${modelData.creditMemo?.ackNo ?? 'Ack No not available'}',
          'Ack Dt : ${modelData.creditMemo?.ackDate ?? 'Ack Date not available'}',
          'IRN No :${modelData.creditMemo?.irnNo ?? 'IRN No not available'}',
          ''
        ],
      ];

      int numCols = twoLineColumns.length;
      double colWidth = (pageWidth - 2 * margin) / numCols;
      double row2Y = startY + headerHeight;
      // Constants for gap2s
      double gap2BetweenTwoMainLines =
          10; // between line 1 and line 2 (for first 4 columns)
      double gap2BetweenLinesIn5thCol = 2; // gap2 between lines in 5th column
      double lineHeight =
          fontRegular.measureString('Sample').height; // base line height

      // Step 1: Calculate heights of each column box to find max height for row
      List<double> boxHeights = [];
      for (int i = 0; i < numCols; i++) {
        List<String> lines = twoLineColumns[i];
        if (i < 4) {
          // height for 2 lines + padding
          double boxHeight = lineHeight * 2 + gap2BetweenTwoMainLines + 20;
          boxHeights.add(boxHeight);
        } else {
          // height for multiple lines + padding
          double boxHeight =
              (lineHeight + gap2BetweenLinesIn5thCol) * lines.length + 10;
          boxHeights.add(boxHeight);
        }
      }
      // Step 2: Find max height to keep row uniform height
      double maxBoxHeight = boxHeights.reduce((a, b) => a > b ? a : b);
      // Calculate fixed Y for the first and second lines of first 4 columns
      double firstLineY = row2Y + 10; // small padding from top of box
      double secondLineY = firstLineY + lineHeight + gap2BetweenTwoMainLines;

      // Step 3: Draw the columns using maxBoxHeight to keep consistent height
      for (int i = 0; i < numCols; i++) {
        double colX = startX + i * colWidth;
        List<String> lines = twoLineColumns[i];
        // Draw rectangle with maxBoxHeight for all columns
        page.graphics.drawRectangle(
          pen: blackPen,
          bounds: Rect.fromLTWH(colX, row2Y, colWidth, maxBoxHeight),
        );
        PdfStringFormat format;

        if (i < 4) {
          PdfTextAlignment horizontalAlign = (i == 1 || i == 2 || i == 3)
              ? PdfTextAlignment.center
              : PdfTextAlignment.left;

          format = PdfStringFormat(
            alignment: horizontalAlign,
            wordWrap: PdfWordWrapType.word,
          );

          // Draw first line
          if (lines.isNotEmpty) {
            page.graphics.drawString(
              lines[0],
              fontRegular,
              brush: blackBrush,
              bounds: Rect.fromLTWH(
                colX + 5,
                firstLineY,
                colWidth - 10,
                lineHeight,
              ),
              format: format,
            );
          }

          // Draw second line if exists
          if (lines.length > 1) {
            page.graphics.drawString(
              lines[1],
              fontRegular,
              brush: blackBrush,
              bounds: Rect.fromLTWH(
                colX + 5,
                secondLineY,
                colWidth - 10,
                lineHeight,
              ),
              format: format,
            );
          }
        } else {
          // 5th column with multiple lines, use PdfTextElement to wrap long text
          format = PdfStringFormat(
            alignment: PdfTextAlignment.left,
            wordWrap: PdfWordWrapType.word,
          );
          String fullText = lines.join('\n');
          PdfTextElement textElement = PdfTextElement(
            text: fullText,
            font: fontRegular,
            brush: blackBrush,
          );
          // Draw wrapped text
          textElement.draw(
            page: page,
            bounds: Rect.fromLTWH(
                colX + 5, row2Y + 5, colWidth - 10, maxBoxHeight - 10),
          );
        }
      }
      // Common settings
      double lineSpacing = 10; // vertical space between lines

      // Lists of lines for each column in address section
      List<String> billingLines = [
        'Billing Address :',
        '${modelData.customerDetails?.billingAddress ?? "Address not available"}'
            '',
        'GST No  : ${modelData.customerDetails?.gstNo ?? "GST No not available"}'
      ];
      List<String> deliveryLines = [
        'Delivery Address :',
        '${modelData.customerDetails?.deliveryAddress ?? "Address not available"}'
            '',
        'E-way Bill No  : ${modelData.ewayBill?.number ?? "E-way Bill No not available"}',
        'E-way Bill Date  : ${modelData.ewayBill?.date ?? "E-way Bill Date not available"}'
      ];
      List<String> customerLines = [
        'Customer Code    : ${modelData.customerDetails?.customerCode ?? "Code not available"}',
        'Customer Name    : ${modelData.customerDetails?.customerName ?? "Name not available"}',
        'Original Ref No. : ${modelData.originalReference?.number ?? "Ref No not available"}',
        'Original Ref Date: ${modelData.originalReference?.date ?? "Ref Date not available"}',
      ];
      List<String> contactLines = [
        'Contact Details',
        'Name : ${modelData.contactDetails?.name ?? "Name not available"}',
        'Contact Number :${modelData.contactDetails?.contactNumber ?? "Number not available"}',
        'Email Id :${modelData.contactDetails?.emailId ?? "Email not available"}',
      ];

      // Calculate max number of lines among columns
      int maxLines = [
        billingLines.length,
        deliveryLines.length,
        customerLines.length,
        contactLines.length,
      ].reduce((curr, next) => curr > next ? curr : next);

      // Calculate box height based on max lines and spacing + padding
      double boxHeight = maxLines * lineSpacing + 6;

      // Define column widths and positions
      double addressWidth = (pageWidth - 2 * margin) / 4;
      double addressY = row2Y + maxBoxHeight;
      double startXPositions = startX;

      // Helper function to draw text lines inside a rectangle
      void drawTextLines(double x, double y, List<String> lines) {
        page.graphics.drawRectangle(
          pen: blackPen,
          bounds: Rect.fromLTWH(x, y, addressWidth, boxHeight),
        );
        for (int i = 0; i < lines.length; i++) {
          page.graphics.drawString(
            lines[i],
            fontRegular,
            brush: blackBrush,
            bounds: Rect.fromLTWH(x + 3, y + 3 + (i * lineSpacing),
                addressWidth - 6, lineSpacing),
          );
        }
      }

      // Draw each column
      drawTextLines(startXPositions, addressY, billingLines);
      drawTextLines(startXPositions + addressWidth, addressY, deliveryLines);
      drawTextLines(
          startXPositions + 2 * addressWidth, addressY, customerLines);
      drawTextLines(startXPositions + 3 * addressWidth, addressY, contactLines);

      /// ---------------------- Table Section ----------------------
      // Example table headers (9 columns)
      double currentY = addressY + boxHeight;
      final tableWidth = pageWidth - 2 * margin;

      // Define main columns (excluding tax splits for now)
      // We'll split CGST, SGST, IGST each into two subcolumns: Rate and Amount
      // So total columns: Sl.no, Description, HSN/SAC code, Unit Price, Total,
      // CGST Rate, CGST Amount, SGST Rate, SGST Amount, IGST Rate, IGST Amount, Line total
      // That's 12 columns in total

      // Widths of main columns (total sum should be tableWidth)
      // Distribute columns with some proportions (tweak as you like)
      final colWidths = [
        tableWidth * 0.05, // Sl.no
        tableWidth * 0.25, // Description
        tableWidth * 0.10, // HSN/SAC code
        tableWidth * 0.10, // Unit Price [INR]
        tableWidth * 0.10, // Total [INR]
        // CGST Rate and Amount split equally in 0.10
        tableWidth * 0.05, // CGST Rate
        tableWidth * 0.05, // CGST Amount
        // SGST Rate and Amount
        tableWidth * 0.05, // SGST Rate
        tableWidth * 0.05, // SGST Amount
        // IGST Rate and Amount
        tableWidth * 0.05, // IGST Rate
        tableWidth * 0.05, // IGST Amount
        tableWidth * 0.10, // Line total [INR]
      ];

      // Header row heights
      const double headerRowHeight = 10.0;
      const double headerSubRowHeight = 10.0;
      const double tableRowHeight = 20.0;

      // Table headers for first header row (spanning or merged cells for tax columns)
      final List<String> mainHeaders = [
        'Sl.no',
        'Description',
        'HSN/SAC code',
        'Unit Price [INR]',
        'Total [INR]',
        'CGST',
        '',
        'SGST',
        '',
        'IGST',
        '',
        'Line total [INR]'
      ];

      // Second header row, sub-columns under tax columns (empty for non-tax columns)
      final List<String> subHeaders = [
        '',
        '',
        '',
        '',
        '',
        'Rate',
        'Amount',
        'Rate',
        'Amount',
        'Rate',
        'Amount',
        ''
      ];

      // Draw first header row background
      page.graphics.drawRectangle(
        pen: blackPen,
        brush: PdfBrushes.lightGray,
        bounds: Rect.fromLTWH(startX, currentY, tableWidth, headerRowHeight),
      );

      // Draw second header row background
      page.graphics.drawRectangle(
        pen: blackPen,
        brush: PdfBrushes.lightGray,
        bounds: Rect.fromLTWH(
            startX, currentY + headerRowHeight, tableWidth, headerSubRowHeight),
      );

      // Draw first header row text and merged cells for tax columns
      double colX = startX;
      for (int i = 0; i < mainHeaders.length; i++) {
        double width = colWidths[i];

        // For tax columns that span two sub-columns, merge the two adjacent columns in the first header row
        if (mainHeaders[i] == 'CGST' ||
            mainHeaders[i] == 'SGST' ||
            mainHeaders[i] == 'IGST') {
          // Merge width of this column + next column
          double mergedWidth = width + colWidths[i + 1];

          page.graphics.drawRectangle(
            pen: blackPen,
            bounds: Rect.fromLTWH(colX, currentY, mergedWidth, headerRowHeight),
          );

          page.graphics.drawString(
            mainHeaders[i],
            fontHeader,
            brush: blackBrush,
            bounds: Rect.fromLTWH(colX, currentY, mergedWidth, headerRowHeight),
            format: PdfStringFormat(
              alignment: PdfTextAlignment.center,
              lineAlignment: PdfVerticalAlignment.middle,
            ),
          );
          colX += mergedWidth;
          i++; // Skip next column because merged
        } else {
          // Normal single cell
          page.graphics.drawRectangle(
            pen: blackPen,
            bounds: Rect.fromLTWH(colX, currentY, width, headerRowHeight),
          );
          page.graphics.drawString(
            mainHeaders[i],
            fontHeader,
            brush: blackBrush,
            bounds: Rect.fromLTWH(colX, currentY, width, headerRowHeight),
            format: PdfStringFormat(
              alignment: PdfTextAlignment.center,
              lineAlignment: PdfVerticalAlignment.middle,
            ),
          );
          colX += width;
        }
      }

      // Draw second header row (only for tax columns)
      colX = startX;
      for (int i = 0; i < subHeaders.length; i++) {
        double width = colWidths[i];

        // Only draw sub-header for CGST, SGST, IGST (columns 5–10)
        if (i >= 5 && i <= 10) {
          // Draw cell
          page.graphics.drawRectangle(
            pen: blackPen,
            bounds: Rect.fromLTWH(
                colX, currentY + headerRowHeight, width, headerSubRowHeight),
          );

          // Draw text if exists
          if (subHeaders[i].isNotEmpty) {
            page.graphics.drawString(
              subHeaders[i],
              fontHeader,
              brush: blackBrush,
              bounds: Rect.fromLTWH(
                  colX, currentY + headerRowHeight, width, headerSubRowHeight),
              format: PdfStringFormat(
                alignment: PdfTextAlignment.center,
                lineAlignment: PdfVerticalAlignment.middle,
              ),
            );
          }
        } else {
          // For non-tax columns, extend header cell to span both rows
          page.graphics.drawRectangle(
            pen: blackPen,
            brush: PdfBrushes.lightGray,
            bounds: Rect.fromLTWH(
                colX, currentY, width, headerRowHeight + headerSubRowHeight),
          );
          // Draw text
          page.graphics.drawString(
            mainHeaders[i],
            fontHeader,
            brush: blackBrush,
            bounds: Rect.fromLTWH(
                colX, currentY, width, headerRowHeight + headerSubRowHeight),
            format: PdfStringFormat(
              alignment: PdfTextAlignment.center,
              lineAlignment: PdfVerticalAlignment.middle,
            ),
          );
        }
        colX += width;
      }

      colX = startX;
      for (int i = 0; i < colWidths.length; i++) {
        // Only draw vertical lines before CGST (index 5), SGST (index 7), and IGST (index 9)
        if (i == 5 || i == 7 || i == 9 || i == 11) {
          page.graphics.drawLine(
            blackPen,
            Offset(colX, currentY),
            Offset(colX, currentY + headerRowHeight + headerSubRowHeight),
          );
        }

        colX += colWidths[i];
      }

// Always draw the final right border
      page.graphics.drawLine(
        blackPen,
        Offset(startX + tableWidth, currentY),
        Offset(startX + tableWidth,
            currentY + headerRowHeight + headerSubRowHeight),
      );

      // Last vertical line at end of table
      page.graphics.drawLine(
        blackPen,
        Offset(startX + tableWidth, currentY),
        Offset(startX + tableWidth,
            currentY + headerRowHeight + headerSubRowHeight),
      );

      // Data rows
      currentY += headerRowHeight + headerSubRowHeight;
      // Table data:
      // Order of fields must match columns:
      // Sl.no, Description, HSN/SAC code, Unit Price, Total,
      // CGST Rate, CGST Amount, SGST Rate, SGST Amount, IGST Rate, IGST Amount, Line total
      final tableData = <List<String>>[];

      for (int i = 0; i < modelData.items.length; i++) {
        final item = modelData.items[i];
        tableData.add([
          (i + 1).toString(), // Sl.no
          item.itemName, // Description
          item.itemCode, // HSN/SAC code
          item.unitPrice.toStringAsFixed(2), // Unit Price [INR]
          item.unitTotal.toStringAsFixed(2), // Total [INR]
          item.cgstRate.toStringAsFixed(2), // CGST Rate
          item.cgstAmount.toStringAsFixed(2), // CGST Amount
          item.sgstRate.toStringAsFixed(2), // SGST Rate
          item.sgstAmount.toStringAsFixed(2), // SGST Amount
          item.igstRate.toStringAsFixed(2), // IGST Rate
          item.igstAmount.toStringAsFixed(2), // IGST Amount
          item.lineTotal.toStringAsFixed(2), // Line total [INR
        ]);
      }

      for (var row in tableData) {
        // Draw background white + border
        page.graphics.drawRectangle(
          pen: blackPen,
          brush: PdfBrushes.white,
          bounds: Rect.fromLTWH(startX, currentY, tableWidth, tableRowHeight),
        );

        // Draw vertical grid lines for this row
        double colPos = startX;
        for (int i = 0; i < colWidths.length; i++) {
          page.graphics.drawLine(
            blackPen,
            Offset(colPos, currentY),
            Offset(colPos, currentY + tableRowHeight),
          );
          colPos += colWidths[i];
        }
        // Right border line
        page.graphics.drawLine(
          blackPen,
          Offset(startX + tableWidth, currentY),
          Offset(startX + tableWidth, currentY + tableRowHeight),
        );

        // Draw text per cell
        double cellX = startX;
        for (int i = 0; i < row.length; i++) {
          // Choose alignment per column index
          PdfTextAlignment alignment;
          if (i == 1) {
            alignment = PdfTextAlignment.left; // Description
          } else {
            alignment = PdfTextAlignment.right; // Others
          }

          page.graphics.drawString(
            row[i],
            fontRegular,
            brush: blackBrush,
            bounds: Rect.fromLTWH(
              cellX + 3,
              currentY + 3,
              colWidths[i] - 6,
              tableRowHeight - 6,
            ),
            format: PdfStringFormat(
              alignment: alignment,
              lineAlignment: PdfVerticalAlignment.middle,
            ),
          );
          cellX += colWidths[i];
        }
        currentY += tableRowHeight;
      }

      // Draw totals row
      page.graphics.drawRectangle(
        pen: blackPen,
        bounds: Rect.fromLTWH(startX, currentY, tableWidth, tableRowHeight),
      );

      double colPos = startX;
      for (int i = 0; i < colWidths.length; i++) {
        // Skip vertical lines after columns 6, 8, and 10
        if (i == 1 ||
            i == 2 ||
            i == 3 ||
            i == 4 ||
            i == 6 ||
            i == 8 ||
            i == 10) {
          colPos += colWidths[i];
          continue;
        }
        page.graphics.drawLine(
          blackPen,
          Offset(colPos, currentY),
          Offset(colPos, currentY + tableRowHeight),
        );
        colPos += colWidths[i];
      }

      // Right border line
      page.graphics.drawLine(
        blackPen,
        Offset(startX + tableWidth, currentY),
        Offset(startX + tableWidth, currentY + tableRowHeight),
      );

      // Totals Row: Custom merged layout
      page.graphics.drawRectangle(
        pen: blackPen,
        bounds: Rect.fromLTWH(startX, currentY, tableWidth, tableRowHeight),
      );

// Draw vertical lines where needed
      double colpox = startX;
      for (int i = 0; i < colWidths.length; i++) {
        if (i == 5 || i == 7 || i == 9 || i == 11) {
          page.graphics.drawLine(
            blackPen,
            Offset(colpox, currentY),
            Offset(colpox, currentY + tableRowHeight),
          );
        }
        colpox += colWidths[i];
      }

// Step 1: Merge columns 0 to 5 for the "Total" label + value
      double mergedTotalLabelWidth = 0;
      for (int i = 0; i <= 4; i++) {
        mergedTotalLabelWidth += colWidths[i];
      }

// Assume mergedTotalLabelWidth is sum of widths of two merged columns
      page.graphics.drawString(
        'Total',
        fontBold,
        brush: blackBrush,
        bounds: Rect.fromLTWH(
          startX + 5,
          currentY + 3,
          mergedTotalLabelWidth - 10,
          tableRowHeight - 6,
        ),
        format: PdfStringFormat(
          alignment: PdfTextAlignment.left,
          lineAlignment: PdfVerticalAlignment.middle,
        ),
      );
      page.graphics.drawString(
        '${modelData.summary?.subTotal ?? "0"}',
        fontBold,
        brush: blackBrush,
        bounds: Rect.fromLTWH(
          startX + 5,
          currentY + 3,
          mergedTotalLabelWidth - 10,
          tableRowHeight - 6,
        ),
        format: PdfStringFormat(
          alignment: PdfTextAlignment.right,
          lineAlignment: PdfVerticalAlignment.middle,
        ),
      );

      /// CGST (merge columns 5 and 6)
      double cgstMergedX = startX;
      for (int i = 0; i < 5; i++) {
        cgstMergedX += colWidths[i];
      }
      double cgstMergedWidth = colWidths[5] + colWidths[6];

      page.graphics.drawString(
        '${modelData.summary?.cgstTotal ?? "0"}',
        fontBold,
        brush: blackBrush,
        bounds: Rect.fromLTWH(
          cgstMergedX + 3,
          currentY + 3,
          cgstMergedWidth - 6,
          tableRowHeight - 6,
        ),
        format: PdfStringFormat(
          alignment: PdfTextAlignment.right,
          lineAlignment: PdfVerticalAlignment.middle,
        ),
      );

// SGST (merge columns 7 and 8)
      double sgstMergedX = startX;
      for (int i = 0; i < 7; i++) {
        sgstMergedX += colWidths[i];
      }
      double sgstMergedWidth = colWidths[7] + colWidths[8];
      page.graphics.drawString(
        '${modelData.summary?.sgstTotal ?? "0"}',
        fontBold,
        brush: blackBrush,
        bounds: Rect.fromLTWH(
          sgstMergedX + 3,
          currentY + 3,
          sgstMergedWidth - 6,
          tableRowHeight - 6,
        ),
        format: PdfStringFormat(
          alignment: PdfTextAlignment.right,
          lineAlignment: PdfVerticalAlignment.middle,
        ),
      );

// Calculate the starting X of the IGST Rate column (column 9)
      double igstRateX = startX;
      for (int i = 0; i < 9; i++) {
        igstRateX += colWidths[i];
      }
      double mergedWidth = colWidths[9] + colWidths[10];

// Draw the IGST Total text right-aligned in the merged cell, no border
      page.graphics.drawString(
        '${modelData.summary?.igstTotal ?? "0"}',
        fontBold,
        brush: blackBrush,
        bounds: Rect.fromLTWH(
          igstRateX + 3, // padding inside merged cell
          currentY + 3,
          mergedWidth - 6, // merged width minus padding on both sides
          tableRowHeight - 6,
        ),
        format: PdfStringFormat(
          alignment: PdfTextAlignment.right,
          lineAlignment: PdfVerticalAlignment.middle,
        ),
      );

// 5. Line Total in column 11
      double totalAmountX = startX;
      for (int i = 0; i <= 11; i++) {
        totalAmountX += colWidths[i];
      }
      page.graphics.drawString(
        '${modelData.summary?.grossTotal ?? "0"}',
        fontBold,
        brush: blackBrush,
        bounds: Rect.fromLTWH(
          totalAmountX - colWidths[11] + 3,
          currentY + 3,
          colWidths[11] - 6,
          tableRowHeight - 6,
        ),
        format: PdfStringFormat(
          alignment: PdfTextAlignment.right,
          lineAlignment: PdfVerticalAlignment.middle,
        ),
      );

// Move Y down after totals row
      currentY += tableRowHeight;

// Draw total value row above remark
      double totalRowHeight = 20;

// Draw the full rectangle for the total value row
      page.graphics.drawRectangle(
        pen: blackPen,
        bounds: Rect.fromLTWH(startX, currentY, tableWidth, totalRowHeight),
      );

// Draw total value (right-aligned)
      page.graphics.drawString(
        '${modelData.summary?.grossTotal ?? "0"}',
        fontBold,
        brush: blackBrush,
        bounds: Rect.fromLTWH(
          startX + 3,
          currentY + 3,
          tableWidth - 6,
          totalRowHeight - 6,
        ),
        format: PdfStringFormat(
          alignment: PdfTextAlignment.right,
          lineAlignment: PdfVerticalAlignment.middle,
        ),
      );

// ✅ Add vertical dividers at CGST, SGST, and Line Total
      final totalRowBottom = currentY + totalRowHeight;
      List<int> verticalDividerIndicess = [5, 7, 9, 11];
      for (int colIndex in verticalDividerIndicess) {
        double dividerX = startX;
        for (int i = 0; i < colIndex; i++) {
          dividerX += colWidths[i];
        }
        page.graphics.drawLine(
          blackPen,
          Offset(dividerX, currentY),
          Offset(dividerX, totalRowBottom),
        );
      }

// Move Y down after total row
      currentY += totalRowHeight;
// Draw remark row
      double remarkHeight = 20;

      page.graphics.drawRectangle(
        pen: blackPen,
        bounds: Rect.fromLTWH(startX, currentY, tableWidth, remarkHeight),
      );

// Draw remark text in bold on the left
      page.graphics.drawString(
        'Remarks : ${modelData.summary?.remarks ?? "No remarks"}',
        fontBold,
        brush: blackBrush,
        bounds: Rect.fromLTWH(
          startX + 3,
          currentY + 3,
          tableWidth - 6,
          remarkHeight - 6,
        ),
        format: PdfStringFormat(
          alignment: PdfTextAlignment.left,
          lineAlignment: PdfVerticalAlignment.middle,
        ),
      );

// Draw vertical dividers for the remark row at columns: 6, 8, 10, and 11
      final remarkBottom = currentY + remarkHeight;
      List<int> verticalDividerIndices = [5, 9, 11];
      for (int colIndex in verticalDividerIndices) {
        double dividerX = startX;
        for (int i = 0; i < colIndex; i++) {
          dividerX += colWidths[i];
        }
        page.graphics.drawLine(
          blackPen,
          Offset(dividerX, currentY),
          Offset(dividerX, remarkBottom),
        );
      }

// === Add Discount Details ===
// Calculate X for CGST column (assumed at index 6)
      double cgstX = startX + 20;
      for (int i = 0; i < 6; i++) {
        cgstX += colWidths[i];
      }

// Add "Discount 2%" text in CGST area, right-aligned
      page.graphics.drawString(
        'Discount Percent: ${modelData.summary?.discountPercent ?? "0"}%',
        fontRegular,
        brush: blackBrush,
        bounds: Rect.fromLTWH(
          cgstX,
          currentY + 3,
          colWidths[6] + colWidths[7],
          remarkHeight - 6,
        ),
        format: PdfStringFormat(
          alignment: PdfTextAlignment.right,
          lineAlignment: PdfVerticalAlignment.middle,
          // Removed textDirection
        ),
      );

// Calculate X for IGST column (assumed at index 9)
      double igstX = startX;
      for (int i = 0; i < 9; i++) {
        igstX += colWidths[i];
      }

// Add Discount Amount in IGST area (column 9+10)
      page.graphics.drawString(
        'Discount Amt',
        fontRegular, // <-- Changed to regular font
        brush: blackBrush,
        bounds: Rect.fromLTWH(
          igstX + 3,
          currentY + 3,
          colWidths[9] + colWidths[10] - 6,
          remarkHeight - 6,
        ),
        format: PdfStringFormat(
          alignment: PdfTextAlignment.right,
          lineAlignment: PdfVerticalAlignment.middle,
        ),
      );

// Calculate X for Line Total column (index 11)
      double lineTotalX = startX;
      for (int i = 0; i < 11; i++) {
        lineTotalX += colWidths[i];
      }

// Add text in Line Total column
      page.graphics.drawString(
        '${modelData.summary?.discountAmount ?? "0"}%',
        fontRegular,
        brush: blackBrush,
        bounds: Rect.fromLTWH(
          lineTotalX + 3,
          currentY + 3,
          colWidths[11] - 6,
          remarkHeight - 6,
        ),
        format: PdfStringFormat(
          alignment: PdfTextAlignment.right,
          lineAlignment: PdfVerticalAlignment.middle,
        ),
      );

// Move Y down for "Amount in Words"
      currentY += 20;
      double roundOffRowHeight = 20;

// ====== Draw outer rectangle for Round Off row ======
      page.graphics.drawRectangle(
        pen: blackPen,
        bounds: Rect.fromLTWH(startX, currentY, tableWidth, roundOffRowHeight),
      );

// ====== Column 10: "Round Off" Text ======
      double roundOffTextX = startX;
      for (int i = 0; i < 10; i++) {
        roundOffTextX += colWidths[i];
      }
      page.graphics.drawString(
        'Round-off',
        fontBold,
        brush: blackBrush,
        bounds: Rect.fromLTWH(
          roundOffTextX, // no +3 because center aligned is fine
          currentY + 3,
          colWidths[10] + 30,
          roundOffRowHeight - 6,
        ),
        format: PdfStringFormat(
          alignment: PdfTextAlignment.center,
          lineAlignment: PdfVerticalAlignment.middle,
        ),
      );

// ====== Column 11: Rounded Amount ======
      double roundOffAmountX = roundOffTextX + colWidths[10];

      page.graphics.drawString(
        '₹${modelData.summary?.roundOff ?? "0.00"}',
        fontRegular,
        brush: blackBrush,
        bounds: Rect.fromLTWH(
          roundOffAmountX, // Removed +3 here for right aligned text
          currentY + 3,
          colWidths[11] - 5, // keep width reduced for padding
          roundOffRowHeight - 6,
        ),
        format: PdfStringFormat(
          alignment: PdfTextAlignment.right,
          lineAlignment: PdfVerticalAlignment.middle,
        ),
      );

// Move Y down for next section
      currentY += roundOffRowHeight;
      double amountWordsHeight = 20;
// Draw the outer rectangle for the full row
      page.graphics.drawRectangle(
        pen: blackPen,
        bounds: Rect.fromLTWH(startX, currentY, tableWidth, amountWordsHeight),
      );

// ====== Left Half: "Amount In Words" ======
      page.graphics.drawString(
        'Amount In Words :  (INR) ${modelData.summary?.amountInWords ?? "Amount not available"}',
        fontBold,
        brush: blackBrush,
        bounds: Rect.fromLTWH(
          startX + 3,
          currentY + 3,
          tableWidth / 2 - 6,
          amountWordsHeight - 6,
        ),
        format: PdfStringFormat(
          alignment: PdfTextAlignment.left,
          lineAlignment: PdfVerticalAlignment.middle,
        ),
      );
// ====== Column 10: "Total" Label ======
      double totalTextX = startX;
      for (int i = 0; i < 10; i++) {
        totalTextX += colWidths[i];
      }
// Draw right-aligned "Total [INR]:" without padding on x-coordinate
      page.graphics.drawString(
        'Total [INR]:',
        fontBold,
        brush: blackBrush,
        bounds: Rect.fromLTWH(
          totalTextX, // No +3 padding for right-aligned text
          currentY + 3,
          colWidths[10] + colWidths[9], // Full width of column 10
          amountWordsHeight - 6,
        ),
        format: PdfStringFormat(
          alignment: PdfTextAlignment.center,
          lineAlignment: PdfVerticalAlignment.middle,
        ),
      );

// // ====== Column 11: Amount ======
      double totalAmount = totalTextX + colWidths[10];
      page.graphics.drawString(
        '₹${modelData.summary?.total ?? "0"}',
        fontRegular, // Changed from fontBold to fontRegular
        brush: blackBrush,
        bounds: Rect.fromLTWH(
          totalAmount + 3,
          currentY + 3,
          colWidths[11] - 6, // Last column only
          amountWordsHeight - 6,
        ),
        format: PdfStringFormat(
          alignment: PdfTextAlignment.right,
          lineAlignment: PdfVerticalAlignment.middle,
        ),
      );

// Move Y down for the line
      currentY += amountWordsHeight;

// ✅ Draw a horizontal line after the amount in words
      page.graphics.drawLine(
        blackPen,
        Offset(startX, currentY),
        Offset(startX + tableWidth, currentY),
      );

// Move Y down for signature rows
      currentY += 10;
      double signatureRowHeight = 20;
      page.graphics.drawString(
        "For Prabhu Steels ",
        fontBold,
        brush: blackBrush,
        bounds: Rect.fromLTWH(
          startX + 3,
          currentY,
          tableWidth - 6,
          signatureRowHeight - 6,
        ),
        format: PdfStringFormat(
          alignment: PdfTextAlignment.right,
          lineAlignment: PdfVerticalAlignment.middle,
        ),
      );

// Move Y down for next line
      currentY += signatureRowHeight;
      page.graphics.drawString(
        "Authorized Signatory",
        fontBold,
        brush: blackBrush,
        bounds: Rect.fromLTWH(
          startX + 3,
          currentY + 20,
          tableWidth - 6,
          signatureRowHeight - 6,
        ),
        format: PdfStringFormat(
          alignment: PdfTextAlignment.right,
          lineAlignment: PdfVerticalAlignment.middle,
        ),
      );

      // Save and open PDF
      final List<int> bytes = await document.save();
      document.dispose();
      final String dir = (await getApplicationDocumentsDirectory()).path;
      final String filePath = '$dir/credit_note.pdf';
      final File file = File(filePath);
      await file.writeAsBytes(bytes, flush: true);
      await OpenFile.open(filePath);
    } catch (e) {
      debugPrint("Error generating PDF: $e");
      rethrow;
    }
  }
}
