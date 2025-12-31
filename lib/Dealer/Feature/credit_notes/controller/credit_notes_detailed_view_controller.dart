import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/Dealer/repositorydealer.dart';
import 'package:prabhusteels/Dealer/feature/credit_notes/pdf/pdfexport_creditnotes.dart';
import 'package:prabhusteels/Dealer/feature/credit_notes/model/model_download_invoice.dart';
import 'package:prabhusteels/Dealer/feature/credit_notes/model/model_credit_notes_detailed_view.dart';
import 'package:prabhusteels/Dealer/feature/credit_notes/model/model_credit_notes_download.dart';

class CreditnotedetailedviewController extends GetxController {
  final DealerRepository _repository = DealerRepository();

  // Arguments
  String selectedId = '';
  String creditNoteNumber = '';
  String date = '';

  // Observables
  final Rx<Modeldealercreatenotedetailedview> creditNoteDetail =
      Modeldealercreatenotedetailedview().obs;
  final Rx<ModelCreditnotedownload> downloadedCreditNote =
      ModelCreditnotedownload().obs;

  final RxList<GstInvoiceModel> InvoicemodelList = <GstInvoiceModel>[].obs;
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

      debugPrint("Credit Note Detail fetched successfully.");
    } catch (e, stack) {
      debugPrint("Error fetching credit note details: $e");
      debugPrint(stack.toString());
      Get.snackbar(
        "Error",
        "Unable to fetch credit note details.",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// Download specific credit note (for PDF generation)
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

  /// Export and open PDF for the downloaded credit note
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

  // Download specific credit note (for PDF generation)
  Future<void> downloadInvoice({
    required String creditNoteNumber,
    required String date,
  }) async {
    try {
      isLoading.value = true;
      debugPrint("Downloading credit note: $creditNoteNumber ($date)");

      final response = await _repository.downloadInvoice(
        creditNoteNo: creditNoteNumber,
        date: date,
      );

     // InvoicemodelList.value = response;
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
}
