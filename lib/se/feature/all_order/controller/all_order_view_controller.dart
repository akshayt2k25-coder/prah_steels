import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/core/resources/repository.dart';
import 'package:prabhusteels/Se/feature/all_order/model/model_vieworder.dart';

class AllorderViewController extends GetxController {

  final Repository _repository = Repository();

  final vieworder = Vieworder().obs;
  final isDirect = true.obs;
  final isLoading = false.obs;

  late final String selectedId;

  @override
  void onInit() {
    super.onInit();
    _getArguments();
  }

  void _getArguments() {
    debugPrint("Getting arguments...");
    if (Get.arguments != null) {
      selectedId = Get.arguments["order_id"] ?? '';
      isDirect.value = Get.arguments["is_direct"] ?? true;

      if (selectedId.isNotEmpty) {
        viewOrderList(selectedId);
      } else {
        debugPrint("⚠️ selectedId is empty — skipping API call.");
      }
    } else {
      debugPrint("⚠️ No arguments found.");
    }
  }

  Future<void> viewOrderList(String id) async {
    isLoading.value = true;
    try {
      final response = await _repository.Vieworderlist(id);
      if (response != null) {
        vieworder.value = response;
        debugPrint("✅ Order data updated for ID: $id");
      } else {
        debugPrint("⚠️ Response was null for ID: $id");
      }
    } catch (e, stack) {
      debugPrint("❌ Error fetching order list: $e");
      debugPrintStack(stackTrace: stack);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> refreshOrder() async {
    if (selectedId.isNotEmpty) {
      await viewOrderList(selectedId);
    }
  }
}
