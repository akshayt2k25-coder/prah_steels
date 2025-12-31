import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/Dealer/repositorydealer.dart';
import 'package:prabhusteels/core/utils/app_dialogue.dart';
import 'package:prabhusteels/Aso/features/dealer_order_request/model/model_dealer_order_status.dart';
import 'package:prabhusteels/Dealer/feature/order_requests/model/model_dealer_order_request_detailed_view.dart';

class DealersOrderRequestDetailedScreenController extends GetxController {
  final DealerRepository _repository = DealerRepository();

  // Observables
  final viewDealerOrderRequest = Modeldealerapporderrequestdetailedview().obs;
  final dealerOrderRequestStatus = ModelAsodealerorderrequestacceptreject().obs;
  final isLoading = false.obs;

  // Form and text controllers
  final TextEditingController reasonController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  // Variables
  String selectedId = '';

  @override
  void onInit() {
    super.onInit();
    _getArguments();
  }

  /// Fetch Get.arguments safely
  void _getArguments() {
    debugPrint("Fetching Get.arguments...");
    final args = Get.arguments;

    if (args != null && args["order_id"] != null) {
      selectedId = args["order_id"];
      debugPrint("Received Dealer Order ID: $selectedId");
      fetchDealerOrderDetailedScreen(selectedId);
    } else {
      debugPrint("⚠️ No 'order_id' found in Get.arguments");
    }
  }

  /// Fetch detailed order view
  Future<void> fetchDealerOrderDetailedScreen(String id) async {
    try {
      isLoading.value = true;
      debugPrint("📦 Fetching dealer order detailed screen for ID: $id");

      final response = await _repository.getDealerOrderRequestDetail(id);
      viewDealerOrderRequest.value = response;

      debugPrint("✅ Dealer order details fetched successfully.");
    } catch (e, stackTrace) {
      debugPrint("❌ Error fetching dealer order details: $e");
      debugPrint(stackTrace.toString());
      //AppDialog.showSnackBar('Error', 'Failed to load order details.');
    } finally {
      isLoading.value = false;
    }
  }

  /// Update dealer order status (Accept / Reject)
  Future<void> updateOrderStatus(String status, {String? reason}) async {
    if (selectedId.isEmpty) {
      AppDialog.showSnackBar('Error', 'Order ID is missing!');
      return;
    }

    try {
      isLoading.value = true;
      debugPrint("🔄 Updating order status to '$status' for ID: $selectedId");

      final response = await _repository.updateDealerOrderStatus(
        id: selectedId,
        status: status,
        reason: reason ?? reasonController.text,
      );

      if (response.data1) {
        Get.back();
        AppDialog.showSnackBar(
          'Success',
          status == "Accepted"
              ? "Order accepted successfully"
              : "Order rejected successfully",
        );
      } else {
        AppDialog.showSnackBar('Error', response.data2);
      }
    } catch (e, stackTrace) {
      debugPrint("❌ Error updating order status: $e");
      debugPrint(stackTrace.toString());
    //  AppDialog.showSnackBar('Error', 'Something went wrong.');
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    reasonController.dispose();
    super.onClose();
  }
}
