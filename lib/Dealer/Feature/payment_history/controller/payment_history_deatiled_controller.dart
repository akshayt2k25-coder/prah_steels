import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/Dealer/repositorydealer.dart';
import 'package:prabhusteels/Dealer/feature/payment_history/model/payment_history_view_model.dart';

class PaymentMentHistoryViewController extends GetxController {
  late final DealerRepository _repository = DealerRepository();
  final Rx<ModelPaymentHistorydetailedview> viewOrder =
      ModelPaymentHistorydetailedview().obs;
  String selectedId = '';
  String productId = '';

  @override
  void onInit() {
    super.onInit();
    _getArguments();
  }

  void _getArguments() {
    debugPrint("📥 Getting arguments...");
    if (Get.arguments != null && Get.arguments["order_id"] != null) {
      selectedId = Get.arguments["order_id"];
      productId = Get.arguments["product_id"];
      debugPrint("✅ Received order_id: $selectedId");
      viewOrderPaymentList(selectedId,productId);
    } else {
      debugPrint("⚠️ No order_id found in arguments");
    }
  }

  Future<void> viewOrderPaymentList(String id, String productId) async {
    try {
      debugPrint("🔍 Fetching payment history for Order ID: $id");
      final response = await _repository.viewPaymentOrderList(id,productId);

      if (response != null) {
        viewOrder.value = response;
        debugPrint("✅ Payment history fetched successfully");
        debugPrint("📄 Response Data: ${response.toString()}");
      } else {
        debugPrint("⚠️ Received null response from repository");
      }
    } catch (e, stack) {
      debugPrint("❌ Error fetching payment history: $e");
      debugPrint("📜 Stack trace: $stack");
    }
  }
}
