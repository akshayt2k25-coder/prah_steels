import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/Dealer/repositorydealer.dart';
import 'package:prabhusteels/Dealer/feature/credit_notes/model/model_credit_notes.dart';
import 'package:prabhusteels/Dealer/feature/credit_notes/model/model_credit_notes_download.dart';
import 'package:prabhusteels/Dealer/feature/credit_notes/pdf/pdfexport_creditnotes.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_product.dart';

class CreditnoteController extends GetxController {
  final DealerRepository _repository = DealerRepository();

  String orderId = '';
  String creditNoteNumber = '';
  String date = '';
  var isLoading = false.obs;

  final RxList<Modeldealercreatenote> creditNotesList =
      <Modeldealercreatenote>[].obs;
  final Rx<ModelCreditnotedownload> downloadedCreditNote =
      ModelCreditnotedownload().obs;
  final RxList<ProductModel> productsList = <ProductModel>[].obs;
  final Rx<ProductModel> selectedProduct = ProductModel().obs;

  @override
  void onInit() {
    super.onInit();
    getProducts();
  }

  Future<void> getProducts() async {
    debugPrint("📦 Fetching products...");
    try {
      final response = await _repository.getProducts();
      productsList.assignAll(response);

      if (productsList.isNotEmpty) {
        selectedProduct.value = productsList.first;
        await fetchCreditNotes(
          selectedProduct.value.productId.toString(),
        );
      }
    } catch (e) {
      debugPrint("❌ Product error: $e");
    }
  }

  Future<void> fetchCreditNotes(String producId) async {
    try {
      isLoading(true);
      debugPrint("Fetching credit notes...");
      final response = await _repository.getCreditNotes(producId);
      creditNotesList.assignAll(response);
      debugPrint(
          "Credit notes fetched successfully: ${creditNotesList.length}");
    } catch (e, stackTrace) {
      debugPrint("Error fetching credit notes: $e");
      debugPrint(stackTrace.toString());
    } finally {
      isLoading(false);
    }
  }

  Future<void> downloadCreditNote({
    required String creditNoteNumber,
    required String date,
  }) async {
    try {
      debugPrint("Downloading credit note: $creditNoteNumber ($date)");
      final response = await _repository.downloadDealerCreditNote(
        creditNoteNo: creditNoteNumber,
        date: date,
      );
      downloadedCreditNote.value = response;
      debugPrint("Credit note download success: ${downloadedCreditNote.value}");
    } catch (e) {
      debugPrint("Error downloading credit note: $e");
    }
  }

  void selectProductType(ProductModel value) {
    selectedProduct.value = value;
    fetchCreditNotes(
      value.productId.toString(),
    );
  }


  Future<void> createCreditNotePdf({
    required String creditNoteNumber,
    required String date,
  }) async {
    try {
      debugPrint("Generating PDF for Credit Note: $creditNoteNumber");
      await downloadCreditNote(
        creditNoteNumber: creditNoteNumber,
        date: date,
      );
      await _exportPdf();
    } catch (e) {
      debugPrint("Error creating PDF: $e");
      Get.snackbar(
        "Error",
        "Failed to generate PDF. Please try again.",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  Future<void> _exportPdf() async {
    try {
      final generator = CreditNotesPdfGenerator();
      await generator.generatePdfAndOpen(
        modelData: downloadedCreditNote.value,
      );

      Get.snackbar(
        "Success",
        "Credit note exported successfully!",
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      debugPrint("PDF export failed: $e");
      Get.snackbar(
        "Export Failed",
        e.toString(),
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }
}
