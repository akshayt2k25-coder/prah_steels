import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/Dealer/repositorydealer.dart';
import 'package:prabhusteels/Dealer/feature/outstanding_payment/model/model_dealer_outstanding_detailed_view.dart';

class DealerOutstandingPaymentDetailedScreenController extends GetxController {
  final DealerRepository _repository = DealerRepository();

  // Observables
  final Rx<Modeldealeroutstandingpaymentdetailedview> outstandingPaymentDetail =
      Modeldealeroutstandingpaymentdetailedview().obs;
  final RxBool isLoading = false.obs;

  // Controllers
  final TextEditingController committedDateController = TextEditingController();
  final TextEditingController amountController = TextEditingController();

  // Form key
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  // Arguments
  String outstandingRequestId = '';

  @override
  void onInit() {
    super.onInit();
    _initializeController();
  }

  /// Initializes the controller by clearing fields and fetching data
  Future<void> _initializeController() async {
    clearFields();
    _getArguments();

    if (outstandingRequestId.isNotEmpty) {
      await fetchOutstandingPaymentDetail(outstandingRequestId);
    }
  }

  /// Clears input controllers
  void clearFields() {
    committedDateController.clear();
    amountController.clear();
  }

  /// Retrieves arguments from previous screen
  void _getArguments() {
    debugPrint("Fetching Get.arguments for Outstanding Detail...");
    final args = Get.arguments;

    if (args != null) {
      outstandingRequestId = args["order_id"] ?? '';
      debugPrint("Received outstanding order ID: $outstandingRequestId");
    } else {
      debugPrint(
          "No arguments received in DealerOutstandingPaymentDetailedScreenController");
    }
  }

  /// Fetches outstanding payment detailed data
  Future<void> fetchOutstandingPaymentDetail(String id) async {
    try {
      isLoading.value = true;
      debugPrint("Fetching outstanding payment details for ID: $id");

      final response = await _repository.getOutstandingPaymentDetails(id);
      outstandingPaymentDetail.value = response;

      debugPrint("Outstanding payment detail fetched successfully.");
    } catch (e, stackTrace) {
      debugPrint("Error fetching outstanding payment detail: $e");
      debugPrint(stackTrace.toString());
      Get.snackbar(
        "Error",
        "Failed to load outstanding payment details. Please try again.",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    committedDateController.dispose();
    amountController.dispose();
    super.onClose();
  }
}
