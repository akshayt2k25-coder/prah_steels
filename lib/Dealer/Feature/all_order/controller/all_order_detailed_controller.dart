import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:prabhusteels/Dealer/repositorydealer.dart';
import 'package:prabhusteels/Dealer/feature/all_order/model/model_dealer_all_order_detailed_screen.dart';

class DealerAllOrderViewController extends GetxController {
  final DealerRepository _repository = DealerRepository();

  // Observables
  final Rx<Modeldealerallorderdetailedscreen> dealerViewOrder =
      Modeldealerallorderdetailedscreen().obs;
  final RxBool isLoading = false.obs;

  // Arguments
  String selectedOrderId = '';

  @override
  void onInit() {
    super.onInit();
    _initializeController();
  }

  /// Initialize controller logic
  Future<void> _initializeController() async {
    _getArguments();
    if (selectedOrderId.isNotEmpty) {
      await fetchDealerOrderDetails(selectedOrderId);
    }
  }

  /// Retrieve arguments from Get.arguments
  void _getArguments() {
    debugPrint("Fetching Get.arguments for DealerAllOrderViewController...");
    final args = Get.arguments;

    if (args != null && args["order_id"] != null) {
      selectedOrderId = args["order_id"];
      debugPrint("Received dealer order ID: $selectedOrderId");
    } else {
      debugPrint("⚠️ No order_id received in arguments!");
    }
  }

  /// Fetch order details from repository
  Future<void> fetchDealerOrderDetails(String id) async {
    try {
      isLoading.value = true;
      debugPrint("Fetching dealer order details for ID: $id");

      final response = await _repository.getDealerAllOrderDetails(id);
      dealerViewOrder.value = response;

      debugPrint("✅ Dealer order details fetched successfully.");
    } catch (e, stackTrace) {
      debugPrint("❌ Error fetching dealer order details: $e");
      debugPrint(stackTrace.toString());
      Get.snackbar(
        "Error",
        "Failed to load order details. Please try again.",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }
}
