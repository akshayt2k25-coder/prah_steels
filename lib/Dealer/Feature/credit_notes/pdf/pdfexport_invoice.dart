import 'dart:io';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart';
import 'package:prabhusteels/Dealer/feature/credit_notes/model/model_download_invoice.dart';

class InvoicePdfGenerator {
  Future<void> generateInvoicePdf({required ModelInvoice modelData}) async {
    try {
      final PdfDocument document = PdfDocument();
      document.pageSettings.orientation = PdfPageOrientation.landscape;
      document.pageSettings.size = PdfPageSize.a4;
      final PdfPage page = document.pages.add();
      final PdfGraphics graphics = page.graphics;
      final Size pageSize = page.getClientSize();
      const double margin = 15;
      final double pageWidth = pageSize.width;
      final PdfFont titleFont = PdfStandardFont(PdfFontFamily.helvetica, 12,
          style: PdfFontStyle.bold);
      final PdfFont eInvoiceFont = PdfStandardFont(PdfFontFamily.helvetica, 12,
          style: PdfFontStyle.bold);
      final PdfFont fontRegular = PdfStandardFont(PdfFontFamily.helvetica, 6);
      final PdfFont fontBold =
          PdfStandardFont(PdfFontFamily.helvetica, 6, style: PdfFontStyle.bold);
      final PdfBrush blackBrush = PdfBrushes.black;
      const double borderMargin = 10;

      graphics.drawRectangle(
        pen: PdfPen(PdfColor(0, 0, 0), width: 1),
        bounds: Rect.fromLTWH(
          borderMargin,
          borderMargin,
          pageSize.width - 2 * borderMargin,
          pageSize.height - 2 * borderMargin,
        ),
      );

      const String invoiceTitle = 'Tax Invoice';
      final Size invoiceTitleSize = titleFont.measureString(invoiceTitle);
      final double centerX = (pageSize.width - invoiceTitleSize.width) / 2;
      final double yPosition = 20;

      graphics.drawString(
        invoiceTitle,
        titleFont,
        brush: blackBrush,
        bounds: Rect.fromLTWH(
          centerX,
          yPosition,
          invoiceTitleSize.width,
          invoiceTitleSize.height,
        ),
      );

// e-Invoice Text and QR
      const String eInvoiceText = 'e-Invoice';
      final Size eInvoiceTextSize = eInvoiceFont.measureString(eInvoiceText);

// Simulate QR code area
      const double qrSize = 100;
      final double qrX = pageWidth - qrSize - margin - 20;
      final double eInvoiceX = qrX + (qrSize - eInvoiceTextSize.width) / 2;

// e-Invoice text centered above QR
      graphics.drawString(
        eInvoiceText,
        eInvoiceFont,
        brush: blackBrush,
        bounds: Rect.fromLTWH(eInvoiceX, yPosition, eInvoiceTextSize.width,
            eInvoiceTextSize.height),
      );

// Calculate QR position
      final double qrY = yPosition + eInvoiceTextSize.height + 5;

// ✅ Generate and draw QR Code at the correct position (replacing rectangle)
      final Uint8List qrData = await _generateQrCodeImage(
        "${modelData.invoice?.qrCode}",
      );
      final PdfBitmap qrBitmap = PdfBitmap(qrData);

      graphics.drawImage(
        qrBitmap,
        Rect.fromLTWH(qrX, qrY, qrSize, qrSize),
      );

// Continue with Ack No, etc.
      const double leftMargin = 20;
      double infoY = yPosition + invoiceTitleSize.height;
      const double lineSpacing = 12;

      graphics.drawString(
        'Ack No: ${modelData.invoice?.ackNo}',
        fontRegular,
        brush: blackBrush,
        bounds: Rect.fromLTWH(leftMargin, infoY, pageWidth - 2 * margin, 10),
      );

      infoY += lineSpacing;
      graphics.drawString(
        'Ack Dt: ${modelData.invoice?.ackDt}',
        fontRegular,
        brush: blackBrush,
        bounds: Rect.fromLTWH(leftMargin, infoY, pageWidth - 2 * margin, 10),
      );

      infoY += lineSpacing;
      graphics.drawString(
        'IRN No: ${modelData.invoice?.irnNo}',
        fontRegular,
        brush: blackBrush,
        bounds: Rect.fromLTWH(leftMargin, infoY, pageWidth - 2 * margin, 10),
      );

// Load Logo
      final ByteData imageData = await rootBundle.load('asset/credit_logo.png');
      final PdfBitmap logoImage = PdfBitmap(imageData.buffer.asUint8List());
      const double logoWidth = 130;
      const double logoHeight = 30;

// Draw logo next to Tax Invoice
      graphics.drawImage(
        logoImage,
        Rect.fromLTWH(15, yPosition + 65, logoWidth, logoHeight),
      );
// -- Additional Info: Address Block --
      final double addressY = yPosition + logoHeight + 70;
      final double infoStartX = margin;

// Initial Y position
      double currentY = addressY;

// Line spacing
      const double lineHeight = 10;

      void drawLabelValue(String label, String value) {
        const double labelWidth = 30;
        final double valueWidth = pageWidth - infoStartX - labelWidth;

        // Draw the label (fixed width, single line)
        graphics.drawString(
          label,
          fontBold,
          brush: blackBrush,
          bounds: Rect.fromLTWH(infoStartX, currentY, labelWidth, lineHeight),
        );

        // Measure value string height using font.measureString
        final Size valueSize = fontRegular.measureString(value,
            format: PdfStringFormat(wordWrap: PdfWordWrapType.word));
        final double valueHeight = valueSize.height;
        graphics.drawString(
          value,
          fontRegular,
          brush: blackBrush,
          bounds: Rect.fromLTWH(
              infoStartX + labelWidth, currentY, valueWidth, valueHeight),
        );

        // Move currentY down by the maximum of label height and value height
        currentY += valueHeight > lineHeight ? valueHeight : lineHeight;
      }

      drawLabelValue('Reg. Add. -', '${modelData.invoice?.companyAddress}');
      graphics.drawString(
        'PAN No : ${modelData.invoice?.companyPan} ,Email Id : ${modelData.invoice?.companyEmail} , Phone No: ${modelData.invoice?.companyPh}',
        fontRegular,
        brush: blackBrush,
        bounds: Rect.fromLTWH(15, currentY, pageWidth, lineHeight),
      );
      currentY += lineHeight;

      drawLabelValue('Branch 1:',
          'C/o Aruna Promoters Private Limited, 2/676, Godown Road, Cheranalloor Ernakulam, Kerala, 682034');
      drawLabelValue('Branch 2:',
          '13/1106, NIDA, Pudussery Central Village, Opp. Pepsico India Holding Pvt. Ltd.,Kanjikode, Palakkad, Kerala, 678621');
      drawLabelValue('Branch 3:',
          'SY NO.352, Prabhu Steels, Vidyanagar Neerchal Mundayathadka Road, Near To Bela');

// Define a vertical start Y coordinate for the 3 columns (after last drawn content)
      double startY = currentY + 20; // Add some padding after the last block

// Column widths for three columns
      final double colWidth = (pageWidth - 2 * borderMargin) / 3;
      final double col1X = borderMargin;
      final double col2X = borderMargin + colWidth;
      final double col3X = borderMargin + 2 * colWidth;
      final double lineHeightX = fontRegular.measureString('Sample').height;
      final double spacingY = 5;

// Define padding inside each column rectangle
      const double paddingHorizontal = 8;
      const double paddingVertical = 6;

// Adjust column X positions for rectangles (start inside main rectangle with margin + padding)
      final double rectCol1X = col1X + paddingHorizontal;
      final double rectCol2X = col2X + paddingHorizontal;
      final double rectCol3X = col3X + paddingHorizontal;

// Adjust column widths to account for padding on both sides
      final double rectColWidth = colWidth - 2 * paddingHorizontal;

// Adjust Y for text inside columns to add vertical padding
      double textCol1Y = startY + paddingVertical;
      double textCol2Y = startY + paddingVertical;
      double textCol3Y = startY + paddingVertical;

// ---- Column 1 ----
// Row 1
      page.graphics.drawString(
        'GSTN No Ref No : ${modelData.invoice?.companyGst}',
        fontRegular,
        brush: blackBrush,
        bounds: Rect.fromLTWH(rectCol1X, textCol1Y, rectColWidth, lineHeightX),
      );
      textCol1Y += lineHeightX + spacingY;

// Row 2
      page.graphics.drawString(
        'PAN No : ${modelData.invoice?.companyPan}',
        fontRegular,
        brush: blackBrush,
        bounds: Rect.fromLTWH(rectCol1X, textCol1Y, rectColWidth, lineHeightX),
      );
      textCol1Y += lineHeightX + spacingY;

// Row 3: split into two sub-columns inside padding
      final double subColWidth = rectColWidth / 2;

      page.graphics.drawString(
        'State Code : ${modelData.invoice?.companyState}',
        fontRegular,
        brush: blackBrush,
        bounds: Rect.fromLTWH(rectCol1X, textCol1Y, subColWidth, lineHeightX),
      );

      page.graphics.drawString(
        'Code : ${modelData.invoice?.companyStateCode}',
        fontRegular,
        brush: blackBrush,
        bounds: Rect.fromLTWH(
            rectCol1X + subColWidth, textCol1Y, subColWidth, lineHeightX),
      );
      textCol1Y += lineHeightX + spacingY;

// ---- Column 2 ----
      final Size invoiceNumSize = fontRegular.measureString('Invoice Number');
      const double spaceBetween = 40;

// Row 1 labels
      page.graphics.drawString(
        'Invoice Number',
        fontRegular,
        brush: blackBrush,
        bounds: Rect.fromLTWH(
            rectCol2X, textCol2Y, invoiceNumSize.width, lineHeightX),
      );
      page.graphics.drawString(
        'Invoice Date',
        fontRegular,
        brush: blackBrush,
        bounds: Rect.fromLTWH(
            rectCol2X + invoiceNumSize.width + spaceBetween,
            textCol2Y,
            rectColWidth - invoiceNumSize.width - spaceBetween,
            lineHeightX),
      );

// Row 2 values
      textCol2Y += lineHeightX + 2;

      page.graphics.drawString(
        "${modelData.invoice?.invoiceNumber}",
        fontRegular,
        brush: blackBrush,
        bounds: Rect.fromLTWH(
            rectCol2X, textCol2Y, invoiceNumSize.width + 10, lineHeightX),
      );
      page.graphics.drawString(
        "${modelData.invoice?.invoiceDate}",
        fontRegular,
        brush: blackBrush,
        bounds: Rect.fromLTWH(
            rectCol2X + invoiceNumSize.width + spaceBetween,
            textCol2Y,
            rectColWidth - invoiceNumSize.width - spaceBetween,
            lineHeightX),
      );
      textCol2Y += lineHeightX + spacingY;

// ---- Column 3 ----
      page.graphics.drawString(
        'Ref Date : ${modelData.invoice?.refDate}',
        fontRegular,
        brush: blackBrush,
        bounds: Rect.fromLTWH(rectCol3X, textCol3Y, rectColWidth, lineHeightX),
      );
      textCol3Y += lineHeightX + spacingY;

      page.graphics.drawString(
        'Ref Date : ${modelData.invoice?.refDate}',
        fontRegular,
        brush: blackBrush,
        bounds: Rect.fromLTWH(rectCol3X, textCol3Y, rectColWidth, lineHeightX),
      );
      textCol3Y += lineHeightX + spacingY;

// Calculate heights for rectangles including vertical padding
      final double col1Height = textCol1Y - startY + paddingVertical;
      final double col2Height = textCol2Y - startY + paddingVertical;
      final double col3Height = textCol3Y - startY + paddingVertical;

      final double rectHeight =
          [col1Height, col2Height, col3Height].reduce((a, b) => a > b ? a : b);

// Draw rectangles inside main rectangle around columns with padding space
      page.graphics.drawRectangle(
        pen: PdfPen(PdfColor(0, 0, 0), width: 1),
        bounds: Rect.fromLTWH(col1X, startY, colWidth, rectHeight),
      );

      page.graphics.drawRectangle(
        pen: PdfPen(PdfColor(0, 0, 0), width: 1),
        bounds: Rect.fromLTWH(col2X, startY, colWidth, rectHeight),
      );

      page.graphics.drawRectangle(
        pen: PdfPen(PdfColor(0, 0, 0), width: 1),
        bounds: Rect.fromLTWH(col3X, startY, colWidth, rectHeight),
      );

// --- New Three Column Section: Billing / Delivery / Customer Code ---
//const double sectionSpacingY = 20;
      double newStartY = startY + rectHeight;

// Adjust Y for text inside the new columns
      double textCol1Y2 = newStartY + paddingVertical;
      double textCol2Y2 = newStartY + paddingVertical;
      double textCol3Y2 = newStartY + paddingVertical;

      final PdfFont fontBoldaddress = PdfStandardFont(
          PdfFontFamily.helvetica, 10,
          style: PdfFontStyle.bold);

      final double lineHeightAddressBold =
          fontBoldaddress.measureString('Sample').height;

      page.graphics.drawString(
        'Billing Address :',
        fontRegular,
        brush: blackBrush,
        bounds: Rect.fromLTWH(
            rectCol1X, textCol1Y2, rectColWidth, lineHeightAddressBold),
      );
      textCol1Y2 += lineHeightAddressBold + spacingY;

      page.graphics.drawString(
        "${modelData.invoice?.customerName}",
        fontRegular,
        brush: blackBrush,
        bounds: Rect.fromLTWH(rectCol1X, textCol1Y2, rectColWidth, lineHeightX),
      );
      textCol1Y2 += lineHeightX + spacingY;

      page.graphics.drawString(
        ' "${modelData.invoice?.billingAddress}",',
        fontRegular,
        brush: blackBrush,
        bounds:
            Rect.fromLTWH(rectCol1X, textCol1Y2, rectColWidth, 2 * lineHeightX),
      );
      textCol1Y2 += 2 * lineHeightX + spacingY;

      page.graphics.drawString(
        'Mobile No : 8714141442',
        fontRegular,
        brush: blackBrush,
        bounds: Rect.fromLTWH(rectCol1X, textCol1Y2, rectColWidth, lineHeightX),
      );
      textCol1Y2 += lineHeightX + spacingY;

      page.graphics.drawString(
        'GST No : 32ABCFM4581H1ZD',
        fontRegular,
        brush: blackBrush,
        bounds: Rect.fromLTWH(rectCol1X, textCol1Y2, rectColWidth, lineHeightX),
      );
      textCol1Y2 += lineHeightX + spacingY;

      page.graphics.drawString(
        'PAN No :',
        fontRegular,
        brush: blackBrush,
        bounds: Rect.fromLTWH(rectCol1X, textCol1Y2, rectColWidth, lineHeightX),
      );
      textCol1Y2 += lineHeightX + spacingY;

// --- Column 2: Delivery Address ---
      page.graphics.drawString(
        'Delivery Address:',
        fontRegular,
        brush: blackBrush,
        bounds: Rect.fromLTWH(rectCol2X, textCol2Y2, rectColWidth, lineHeightX),
      );
      textCol2Y2 += lineHeightX + spacingY;

      page.graphics.drawString(
        "${modelData.invoice?.customerName}",
        fontRegular,
        brush: blackBrush,
        bounds: Rect.fromLTWH(rectCol2X, textCol2Y2, rectColWidth, lineHeightX),
      );
      textCol2Y2 += lineHeightX + spacingY;

      page.graphics.drawString(
        ' "${modelData.invoice?.shippingAddress}",',
        fontRegular,
        brush: blackBrush,
        bounds:
            Rect.fromLTWH(rectCol2X, textCol2Y2, rectColWidth, 2 * lineHeightX),
      );
      textCol2Y2 += 2 * lineHeightX + spacingY;

      page.graphics.drawString(
        'EwayBill No : ${modelData.invoice?.ewayBillNumber}',
        fontRegular,
        brush: blackBrush,
        bounds: Rect.fromLTWH(rectCol2X, textCol2Y2, rectColWidth, lineHeightX),
      );
      textCol2Y2 += lineHeightX + spacingY;

      page.graphics.drawString(
        'E-Way Bill Date : ${modelData.invoice?.ewayBillDate}',
        fontRegular,
        brush: blackBrush,
        bounds: Rect.fromLTWH(rectCol2X, textCol2Y2, rectColWidth, lineHeightX),
      );
      textCol2Y2 += lineHeightX + spacingY;

// --- Column 3: Customer Code & Vehicle ---
      page.graphics.drawString(
        'Customer Code : ${modelData.invoice?.customerCode}',
        fontRegular,
        brush: blackBrush,
        bounds: Rect.fromLTWH(rectCol3X, textCol3Y2, rectColWidth, lineHeightX),
      );
      textCol3Y2 += lineHeightX + spacingY;

      page.graphics.drawString(
        'Vehicle Number: ${modelData.invoice?.vehicleNo}',
        fontRegular,
        brush: blackBrush,
        bounds: Rect.fromLTWH(rectCol3X, textCol3Y2, rectColWidth, lineHeightX),
      );
      textCol3Y2 += lineHeightX + spacingY;

      page.graphics.drawString(
        'Transporter Name : ${modelData.invoice?.transporterName}',
        fontRegular,
        brush: blackBrush,
        bounds: Rect.fromLTWH(rectCol3X, textCol3Y2, rectColWidth, lineHeightX),
      );
      textCol3Y2 += lineHeightX + spacingY;

      page.graphics.drawString(
        'Driver Number : ${modelData.invoice?.driverNumber}',
        fontRegular,
        brush: blackBrush,
        bounds: Rect.fromLTWH(rectCol3X, textCol3Y2, rectColWidth, lineHeightX),
      );
      textCol3Y2 += lineHeightX + spacingY;

      page.graphics.drawString(
        'Payment Due Date : ${modelData.invoice?.paymentDueDate}',
        fontRegular,
        brush: blackBrush,
        bounds: Rect.fromLTWH(rectCol3X, textCol3Y2, rectColWidth, lineHeightX),
      );
      textCol3Y2 += lineHeightX + spacingY;

      page.graphics.drawString(
        'Payment Terms  : ${modelData.invoice?.paymentTerm}',
        fontRegular,
        brush: blackBrush,
        bounds: Rect.fromLTWH(rectCol3X, textCol3Y2, rectColWidth, lineHeightX),
      );
      textCol3Y2 += lineHeightX + spacingY;

      page.graphics.drawString(
        'Shipping Terms : ${modelData.invoice?.shippingTerms}',
        fontRegular,
        brush: blackBrush,
        bounds: Rect.fromLTWH(rectCol3X, textCol3Y2, rectColWidth, lineHeightX),
      );
      textCol3Y2 += lineHeightX + spacingY;
      page.graphics.drawString(
        'Segment : ${modelData.invoice?.segment}',
        fontRegular,
        brush: blackBrush,
        bounds: Rect.fromLTWH(rectCol3X, textCol3Y2, rectColWidth, lineHeightX),
      );
      textCol3Y2 += lineHeightX + spacingY;

// --- Calculate height and draw rectangles for this new row ---
      final double col1H2 = textCol1Y2 - newStartY + paddingVertical;
      final double col2H2 = textCol2Y2 - newStartY + paddingVertical;
      final double col3H2 = textCol3Y2 - newStartY + paddingVertical;

      final double secondRectHeight =
          [col1H2, col2H2, col3H2].reduce((a, b) => a > b ? a : b);

// Draw rectangles
      page.graphics.drawRectangle(
        pen: PdfPen(PdfColor(0, 0, 0), width: 1),
        bounds: Rect.fromLTWH(col1X, newStartY, colWidth, secondRectHeight),
      );

      page.graphics.drawRectangle(
        pen: PdfPen(PdfColor(0, 0, 0), width: 1),
        bounds: Rect.fromLTWH(col2X, newStartY, colWidth, secondRectHeight),
      );

      page.graphics.drawRectangle(
        pen: PdfPen(PdfColor(0, 0, 0), width: 1),
        bounds: Rect.fromLTWH(col3X, newStartY, colWidth, secondRectHeight),
      );

      await _drawItemsTableSection(
        modelData,
        page,
        pageSize.width,
        newStartY + secondRectHeight,
        fontRegular,
        fontBold,
      );

      final List<int> bytes = await document.save();
      document.dispose();
      final String path = (await getApplicationDocumentsDirectory()).path;
      final File file = File('$path/Invoice.pdf');
      await file.writeAsBytes(bytes);
      debugPrint("✅ PDF saved at: $path/Invoice.pdf");
      await OpenFile.open(file.path);
    } catch (e) {
      debugPrint("Error generating PDF: $e");
      rethrow;
    }
  }

// ✅ Helper function to generate QR code image
  Future<Uint8List> _generateQrCodeImage(String data) async {
    final qrValidationResult = QrValidator.validate(
      data: data,
      version: QrVersions.auto,
      errorCorrectionLevel: QrErrorCorrectLevel.H,
    );

    final qrCode = qrValidationResult.qrCode!;
    final painter = QrPainter.withQr(
      qr: qrCode,
      color: const Color(0xFF000000),
      emptyColor: const Color(0xFFFFFFFF),
      gapless: true,
    );

    final image = await painter.toImage(100);
    final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
    return byteData!.buffer.asUint8List();
  }

  Future<void> _drawItemsTableSection(
    ModelInvoice modelData,
    PdfPage page,
    double pageWidth,
    double newStartY,
    PdfFont fontRegular,
    PdfFont fontBold,
  ) async {
    final PdfGraphics graphics = page.graphics;

    // ✅ Safe items list from API
    final List<InvoiceItem> items = modelData.items ?? [];

    const double margin = 10;
    const double rowHeight = 18;
    const double headerHeight = 20;
    const double cellPadding = 4;

    final PdfBrush blackBrush = PdfBrushes.black;
    final PdfPen borderPen = PdfPen(PdfColor(0, 0, 0), width: 0.5);
    final List<double> colWidths = [
      30, // Sl No
      130, // ItemCode / Description
      50, // No Pieces
      60, // HSN / SAC Code
      40, // Qty
      40, // UOM
      70, // Unit Price
      75, // Total
    ];

    // Column starting X positions
    List<double> colX = [margin];
    for (int i = 0; i < colWidths.length - 1; i++) {
      colX.add(colX[i] + colWidths[i]);
    }

    double currentY = newStartY;

    // Header labels
    final List<String> headers = [
      'Sl No',
      'ItemCode / Description',
      'No Pieces',
      'HSN / SAC Code',
      'Qty',
      'UOM',
      'Unit Price [INR]',
      'Total INR',
    ];

    // Draw header
    for (int i = 0; i < headers.length; i++) {
      graphics.drawRectangle(
        pen: borderPen,
        bounds: Rect.fromLTWH(colX[i], currentY, colWidths[i], headerHeight),
      );
      graphics.drawString(
        headers[i],
        fontBold,
        brush: blackBrush,
        bounds: Rect.fromLTWH(
          colX[i] + cellPadding,
          currentY + cellPadding,
          colWidths[i] - 2 * cellPadding,
          headerHeight - 2 * cellPadding,
        ),
        format: PdfStringFormat(
          alignment: PdfTextAlignment.center,
          lineAlignment: PdfVerticalAlignment.middle,
        ),
      );
    }

    currentY += headerHeight;

    // // Example item data
    // final List<Map<String, dynamic>> items = [
    //   {
    //     'slNo': '1',
    //     'description': 'TMT Steel Bar 12mm',
    //     'pieces': '25',
    //     'hsn': '7214',
    //     'qty': 100.0,
    //     'uom': 'Kg',
    //     'unitPrice': 55.5,
    //   },
    //   {
    //     'slNo': '2',
    //     'description': 'TMT Steel Bar 16mm',
    //     'pieces': '15',
    //     'hsn': '7214',
    //     'qty': 75.0,
    //     'uom': 'Kg',
    //     'unitPrice': 60.0,
    //   },
    // ];

    double totalQty = 0;
    double totalAmount = 0;

    for (int i = 0; i < items.length; i++) {
      final item = items[i];

      final double qty = item.quantity ?? 0;
      final double rate = item.unitPrice ?? 0;
      final double amount = item.lineTotal ?? (qty * rate);

      totalQty += qty;
      totalAmount += amount;
      final List<String> rowValues = [
        (i + 1).toString(),
        '${item.itemCode ?? ''}\n${item.description ?? ''}',
        '-', // No of pieces not in API
        item.hsnCode ?? '',
        qty.toStringAsFixed(2),
        item.uom ?? '',
        rate.toStringAsFixed(2),
        amount.toStringAsFixed(2),
      ];
      // final List<String> rowValues = [
      //   item['slNo'].toString(),
      //   item['description'],
      //   item['pieces'],
      //   item['hsn'],
      //   item['qty'].toStringAsFixed(2),
      //   item['uom'],
      //   item['unitPrice'].toStringAsFixed(2),
      //   itemTotal.toStringAsFixed(2),
      // ];

      for (int j = 0; j < rowValues.length; j++) {
        graphics.drawRectangle(
          pen: borderPen,
          bounds: Rect.fromLTWH(colX[j], currentY, colWidths[j], rowHeight),
        );

        // Column alignment rules
        PdfTextAlignment alignment;
        if (j == 0 || j == 2 || j == 3 || j == 5) {
          alignment = PdfTextAlignment.center;
        } else if (j == 1) {
          alignment = PdfTextAlignment.left;
        } else {
          alignment = PdfTextAlignment.right;
        }

        graphics.drawString(
          rowValues[j],
          fontRegular,
          brush: blackBrush,
          bounds: Rect.fromLTWH(
            colX[j] + cellPadding,
            currentY + cellPadding,
            colWidths[j] - 2 * cellPadding,
            rowHeight - 2 * cellPadding,
          ),
          format: PdfStringFormat(
            alignment: alignment,
            lineAlignment: PdfVerticalAlignment.middle,
          ),
        );
      }

      currentY += rowHeight;
    }

    // Draw total row borders
    for (int j = 0; j < colWidths.length; j++) {
      graphics.drawRectangle(
        pen: borderPen,
        bounds: Rect.fromLTWH(colX[j], currentY, colWidths[j], rowHeight),
      );
    }

// Merge first two columns (0 and 1)
    final double mergedTotalWidth = colWidths[0] + colWidths[1];

// Draw merged cell (no vertical line between col 0 and 1)
    graphics.drawRectangle(
      pen: borderPen,
      bounds: Rect.fromLTWH(colX[0], currentY, mergedTotalWidth, rowHeight),
    );

// Skip drawing individual rectangles for col 0 and col 1 to avoid divider
// But continue drawing the rest from col 2 onwards:
    for (int j = 2; j < colWidths.length; j++) {
      graphics.drawRectangle(
        pen: borderPen,
        bounds: Rect.fromLTWH(colX[j], currentY, colWidths[j], rowHeight),
      );
    }

// Draw the "TOTAL" label centered across merged cell
    graphics.drawString(
      'TOTAL',
      fontBold,
      brush: blackBrush,
      bounds: Rect.fromLTWH(
        colX[0] + cellPadding,
        currentY + cellPadding,
        mergedTotalWidth - 2 * cellPadding,
        rowHeight - 2 * cellPadding,
      ),
      format: PdfStringFormat(
        alignment: PdfTextAlignment.left,
        lineAlignment: PdfVerticalAlignment.middle,
      ),
    );

    // Total Quantity
    graphics.drawString(
      totalQty.toStringAsFixed(2),
      fontBold,
      brush: blackBrush,
      bounds: Rect.fromLTWH(
        colX[4] + cellPadding,
        currentY + cellPadding,
        colWidths[4] - 2 * cellPadding,
        rowHeight - 2 * cellPadding,
      ),
      format: PdfStringFormat(
        alignment: PdfTextAlignment.right,
        lineAlignment: PdfVerticalAlignment.middle,
      ),
    );

    // Total Amount
    graphics.drawString(
      totalAmount.toStringAsFixed(2),
      fontBold,
      brush: blackBrush,
      bounds: Rect.fromLTWH(
        colX[7] + cellPadding,
        currentY + cellPadding,
        colWidths[7] - 2 * cellPadding,
        rowHeight - 2 * cellPadding,
      ),
      format: PdfStringFormat(
        alignment: PdfTextAlignment.right,
        lineAlignment: PdfVerticalAlignment.middle,
      ),
    );

    // Add spacing after total row
    currentY += rowHeight + 10;

    const double sectionWidth = 200;

    // Constants for layout
    const double rightSectionWidth = 200; // Width of right side summary block
    const double rightSectionX =
        margin + sectionWidth + 150; // 40 pts gap2 after left block
    double rightSectionY = currentY;
// Adjust Y to align roughly to top of remarks/terms block

// Data for right section summary lines (label and value)
    final List<List<String>> rightSummaryLines = [
      ['Freight', '00'],
      ['Discount', '00'],
      ['Payable Amount', '00'],
      ['Against Invoice', '0.00'],
      ['CGST @9%', '0.00'],
      ['SGST @9%', '0.00'],
      ['IGST @0%', '0.00'],
      ['TCS', '0.00'],
    ];

// Draw each label-value pair in two columns, left label and right aligned value
    for (var line in rightSummaryLines) {
      // Draw label
      graphics.drawString(
        line[0],
        fontRegular,
        brush: blackBrush,
        bounds: Rect.fromLTWH(
          rightSectionX,
          rightSectionY,
          rightSectionWidth / 2,
          rowHeight,
        ),
      );

      // Draw value aligned right side
      graphics.drawString(
        line[1],
        fontRegular,
        brush: blackBrush,
        bounds: Rect.fromLTWH(
          rightSectionX + 40,
          rightSectionY,
          rightSectionWidth / 2 - 10, // padding from edge
          rowHeight,
        ),
        format: PdfStringFormat(alignment: PdfTextAlignment.right),
      );

      rightSectionY += rowHeight * 0.6; // spacing between lines
    }

    graphics.drawLine(
      PdfPen(PdfColor(0, 0, 0), width: 0.5),
      Offset(rightSectionX, rightSectionY),
      Offset(rightSectionX + rightSectionWidth, rightSectionY),
    );

    rightSectionY += 5;

// Draw Tax Invoice Total (bold)
    graphics.drawString(
      'Tax Invoice Total',
      fontBold,
      brush: blackBrush,
      bounds: Rect.fromLTWH(
        rightSectionX,
        rightSectionY,
        rightSectionWidth / 2,
        rowHeight,
      ),
    );

    graphics.drawString(
      '214,110.02',
      fontBold,
      brush: blackBrush,
      bounds: Rect.fromLTWH(
        rightSectionX + rightSectionWidth / 2,
        rightSectionY,
        rightSectionWidth / 2 - 10,
        rowHeight,
      ),
      format: PdfStringFormat(alignment: PdfTextAlignment.right),
    );

    rightSectionY += rowHeight * 0.7;

// Draw 194Q TDS CREDIT and Round-off
    final List<List<String>> additionalLines = [
      ['194Q TDS CREDIT', '0.00'],
      ['Round-off Discount', '0.00'],
    ];

// Draw these lines
    for (var line in additionalLines) {
      graphics.drawString(
        line[0],
        fontRegular,
        brush: blackBrush,
        bounds: Rect.fromLTWH(
          rightSectionX,
          rightSectionY,
          rightSectionWidth / 2,
          rowHeight,
        ),
      );

      graphics.drawString(
        line[1],
        fontRegular,
        brush: blackBrush,
        bounds: Rect.fromLTWH(
          rightSectionX + rightSectionWidth / 2,
          rightSectionY,
          rightSectionWidth / 2 - 10,
          rowHeight,
        ),
        format: PdfStringFormat(alignment: PdfTextAlignment.right),
      );

      rightSectionY += rowHeight * 0.7;
    }

    graphics.drawLine(
      PdfPen(PdfColor(0, 0, 0), width: 0.5),
      Offset(rightSectionX, rightSectionY),
      Offset(rightSectionX + rightSectionWidth, rightSectionY),
    );

    rightSectionY += 5;

// Final Payable Amount and Against Invoice block
    graphics.drawString(
      'Payable Amount',
      fontBold,
      brush: blackBrush,
      bounds: Rect.fromLTWH(
        rightSectionX,
        rightSectionY,
        rightSectionWidth / 2,
        rowHeight,
      ),
    );

    graphics.drawString(
      '0.00',
      fontBold,
      brush: blackBrush,
      bounds: Rect.fromLTWH(
        rightSectionX + rightSectionWidth / 2,
        rightSectionY,
        rightSectionWidth / 2 - 10,
        rowHeight,
      ),
      format: PdfStringFormat(alignment: PdfTextAlignment.right),
    );

    rightSectionY += 10;

    graphics.drawString(
      'Against Invoice',
      fontBold,
      brush: blackBrush,
      bounds: Rect.fromLTWH(
        rightSectionX,
        rightSectionY,
        rightSectionWidth,
        rowHeight,
      ),
    );

// Remarks title
    graphics.drawString(
      'Remarks : ${modelData.invoice?.remarks}',
      fontBold,
      brush: blackBrush,
      bounds: Rect.fromLTWH(
        margin + 10,
        currentY,
        sectionWidth,
        rowHeight,
      ),
    );
    currentY += rowHeight;

// Terms & Conditions title
    graphics.drawString(
      'Terms and Conditions :',
      fontBold,
      brush: blackBrush,
      bounds: Rect.fromLTWH(
        margin + 10,
        currentY,
        sectionWidth,
        rowHeight,
      ),
    );
    currentY += rowHeight;

// Terms list
    final List<String> termsLines = [
      '1. Goods under this Invoice are supplied on your Account and Risk.',
      '2. The amount of this invoice should be paid on the due date, else Interest @18% per annum and applicable GST will be charged from the date of Invoice till the actual payment.',
      '3. 194Q TDS Credit mentioned in invoice is to be remitted in our PAN and TDS Certificates must be shared on a quarterly basis, or else interest will be charged @18% per annum and applicable GST will apply on the due amount.',
    ];

    for (int i = 0; i < termsLines.length; i++) {
      final line = termsLines[i];

      graphics.drawString(
        line,
        fontRegular,
        brush: blackBrush,
        bounds: Rect.fromLTWH(
          margin + 10,
          currentY,
          sectionWidth,
          40, // Fixed height for each text box (you can increase if needed)
        ),
      );

      // Adjust vertical space after each term differently
      if (i == 0) {
        // After Term 1, moderate space
        currentY += rowHeight * 0.7;
      } else if (i == 1) {
        // After Term 2, more space
        currentY += rowHeight * 1.5;
      } else if (i == 2) {
        // After Term 3, even more space or normal space (adjust as needed)
        currentY += rowHeight * 1.5;
      }
    }

    // Add spacing before this section
    currentY += 70;

// Rectangle dimensions
    final double rectHeight = 30;
    final double rectWidth = pageWidth - 2 * margin;

// Draw rectangle border
    graphics.drawRectangle(
      pen: PdfPen(PdfColor(0, 0, 0), width: 1),
      bounds: Rect.fromLTWH(margin, currentY, rectWidth, rectHeight),
    );

// Padding inside rectangle
    const double padding = 10;
    double innerY = currentY + padding;

// Draw "Amount Payable In Words" label and value
    graphics.drawString(
      'Amount Payable In Words :(INR) Two lakhs Fourteen Thousand One Hundred Ten only',
      fontBold,
      brush: PdfBrushes.black,
      bounds:
          Rect.fromLTWH(margin + padding, innerY, rectWidth - 2 * padding, 20),
    );

    innerY += 40;
// Bank Details label
    graphics.drawString(
      'Bank Details:',
      fontBold,
      brush: PdfBrushes.black,
      bounds:
          Rect.fromLTWH(margin + padding, innerY, rectWidth - 2 * padding, 20),
    );

    innerY += 15;

// Bank details lines (replace these placeholders with your actual data)
    final List<String> bankDetailsLabels = [
      'Branch :',
      'IFSC :',
      'A/C No. :',
      'Bank Name :',
      'Account Name :',
    ];

// Example placeholder values, replace with your actual bank info variables
    final List<String> bankDetailsValues = [
      'MG Road Branch',
      'HDFC0001234',
      '123456789012345',
      'HDFC Bank',
      'ABC Enterprises',
    ];

// Draw bank details labels and values in two columns
    for (int i = 0; i < bankDetailsLabels.length; i++) {
      graphics.drawString(
        bankDetailsLabels[i],
        fontBold,
        brush: PdfBrushes.black,
        bounds: Rect.fromLTWH(margin + padding, innerY, 50, 10),
      );

      graphics.drawString(
        bankDetailsValues[i],
        fontRegular,
        brush: PdfBrushes.black,
        bounds: Rect.fromLTWH(
            margin + padding + 50, innerY, rectWidth - 110 - 2 * padding, 10),
      );

      innerY += 10; // line spacing
    }
// After your bank details loop, innerY points just below the last bank detail line

// Adjust vertical start of right block to align roughly with first bank detail line
    final double rightBlockWidth =
        100; // width reserved on right side inside rectangle
    final double rightBlockX = margin + rectWidth - rightBlockWidth - padding;

// Set vertical position aligned with first bank detail label line (you can tweak this value)
    final double rightBlockStartY = innerY -
        (bankDetailsLabels.length * 10) -
        10; // 10 extra padding above bank details

// Draw the right side text block (two lines) vertically spaced
    graphics.drawString(
      'For Prabhu Steels',
      fontBold,
      brush: PdfBrushes.black,
      bounds: Rect.fromLTRB(rightBlockX, rightBlockStartY, rightBlockWidth, 20),
    );

    graphics.drawString(
      'Authorised Signatory',
      fontBold,
      brush: PdfBrushes.black,
      bounds: Rect.fromLTRB(
          rightBlockX, rightBlockStartY + 30, rightBlockWidth, 10),
    );
  }
}
