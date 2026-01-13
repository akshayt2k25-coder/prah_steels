import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/Dealer/repositorydealer.dart';
import 'package:prabhusteels/Dealer/feature/credit_notes/pdf/pdfexport_invoice.dart';
import 'package:prabhusteels/Dealer/feature/credit_notes/pdf/pdfexport_creditnotes.dart';
import 'package:prabhusteels/Dealer/feature/credit_notes/model/model_download_invoice.dart';
import 'package:prabhusteels/Dealer/feature/credit_notes/model/model_credit_notes_download.dart';
import 'package:prabhusteels/Dealer/feature/credit_notes/model/model_credit_notes_detailed_view.dart';

class CreditnotedetailedviewController extends GetxController {
  final DealerRepository _repository = DealerRepository();
  String selectedId = '';
  String creditNoteNumber = '';
  String invoicenumber = '';
  String date = '';
  final Rx<Modeldealercreatenotedetailedview> creditNoteDetail =
      Modeldealercreatenotedetailedview().obs;
  final Rx<ModelCreditnotedownload> downloadedCreditNote =
      ModelCreditnotedownload().obs;
  final Rx<ModelInvoice> downloadedInvoice = ModelInvoice().obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    _initializeController();
  }

  Future<void> _initializeController() async {
    _getArguments();

    if (selectedId.isNotEmpty) {
      await fetchCreditNoteDetail(selectedId);
    }

    if (creditNoteNumber.isNotEmpty && date.isNotEmpty) {
      await downloadCreditNote(
        creditNoteNumber: creditNoteNumber,
        date: date,
      );
    }
    if (invoicenumber.isNotEmpty && date.isNotEmpty) {
      await downloadInvoice(
        invoiceNumber: invoicenumber,
        date: date,
      );
    }
  }

  void _getArguments() {
    debugPrint("Fetching arguments...");
    final args = Get.arguments;

    if (args != null) {
      selectedId = args["order_id"] ?? '';
      creditNoteNumber = args["credit_note_number"] ?? '';
      date = args["date"] ?? '';

      debugPrint(
        "Received arguments -> order_id: $selectedId, credit_note_number: $creditNoteNumber, date: $date",
      );
    } else {
      debugPrint("No arguments received!");
    }
  }

  /// Fetch detailed credit note view from repository
  Future<void> fetchCreditNoteDetail(String id) async {
    try {
      isLoading.value = true;
      debugPrint("Fetching credit note details for ID: $id");

      final response = await _repository.getDealerCreditNoteDetail(id);
      creditNoteDetail.value = response;
      invoicenumber = response.invoiceNumber.toString();

      debugPrint("Credit Note Detail fetched successfully.");
    } catch (e, stack) {
      debugPrint("Error fetching credit note details: $e");
      debugPrint(stack.toString());
      // Get.snackbar(
      //   "Error",
      //   "Unable to fetch credit note details.",
      //   backgroundColor: Colors.red,
      //   colorText: Colors.white,
      // );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> downloadCreditNote({
    required String creditNoteNumber,
    required String date,
  }) async {
    try {
      isLoading.value = true;
      debugPrint("Downloading credit note: $creditNoteNumber ($date)");

      final response = await _repository.downloadDealerCreditNote(
        creditNoteNo: creditNoteNumber,
        date: date,
      );

      downloadedCreditNote.value = response;
      debugPrint("Credit note downloaded successfully.");
    } catch (e, stack) {
      debugPrint("Error downloading credit note: $e");
      debugPrint(stack.toString());
      Get.snackbar(
        "Download Failed",
        "Unable to download the credit note. Please try again.",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> exportPdfCreditNote() async {
    try {
      debugPrint("Exporting credit note to PDF...");
      final generator = CreditNotesPdfGenerator();

      await generator.generatePdfAndOpen(
        modelData: downloadedCreditNote.value,
      );

      Get.snackbar(
        "Success",
        "Credit note exported and opened successfully!",
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e, stack) {
      debugPrint("PDF export failed: $e");
      debugPrint(stack.toString());
      Get.snackbar(
        "Export Failed",
        e.toString(),
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  Future<void> downloadInvoice({
    required String invoiceNumber,
    required String date,
  }) async {
    try {
      isLoading.value = true;
      debugPrint("Downloading invoice : $invoiceNumber ($date)");

      final response = await _repository.downloadInvoice(
        invoiceNumber: invoiceNumber,
        date: date,
      );

      downloadedInvoice.value = response;
      debugPrint("invoice downloaded successfully.");
    } catch (e, stack) {
      debugPrint("Error downloading invoice : $e");
      debugPrint(stack.toString());
      // Get.snackbar(
      //   "Download Failed",
      //   "Unable to download the credit note. Please try again.",
      //   backgroundColor: Colors.red,
      //   colorText: Colors.white,
      // );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> exportPdfInvoice() async {
  try {
    if (downloadedInvoice.value == null) {
      Get.snackbar(
        "Error",
        "Invoice data not available",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    final generator = InvoicePdfGenerator();

    await generator.generateInvoicePdf(
      modelData: downloadedInvoice.value!, 
    );

    Get.snackbar(
      "Success",
      "Invoice exported and opened successfully!",
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );
  } catch (e) {
    Get.snackbar(
      "Export Failed",
      e.toString(),
      backgroundColor: Colors.red,
      colorText: Colors.white,
    );
  }
}

}
