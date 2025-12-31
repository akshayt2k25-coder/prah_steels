import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/Aso/repositoryaso.dart';
import 'package:prabhusteels/Aso/features/dealer_order_request/model/model_dealer_order_request.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_product.dart';
import 'package:prabhusteels/core/utils/app_dialogue.dart';
import 'package:prabhusteels/core/widgets/error_message.dart';

class OrderRequestListController extends GetxController {
  final AsoRepository _repository = AsoRepository();
  final RxList<ModelAsodealerorderlist> orderList =
      <ModelAsodealerorderlist>[].obs;
  final RxBool isSearch = false.obs;
  String orderRequestId = '';
 var selectedProduct = ProductModel().obs;
  var productsList = <ProductModel>[].obs;
  @override
  void onInit() {
    super.onInit();
    getProducts();
    _getArguments();
    // getDealerOrderList();
  }
  getProducts() async {
    debugPrint("calling initially get products");
    try {
      final response = await _repository.getProducts();
      productsList.value = response;
      if (productsList.isNotEmpty) {
        selectedProduct.value = productsList.first;
        getDealerOrderList( selectedProduct.value.productId.toString());
      }
    } catch (e) {
      debugPrint("the error is $e");
    }
  }
  @override
  void onReady() {
    super.onReady();
  }

  void _getArguments() {
    debugPrint(
        "🔹 [OrderRequestListController] Getting navigation arguments...");
    if (Get.arguments != null) {
      orderRequestId = Get.arguments["order_id"] ?? '';
      debugPrint("✅ Received dealer order ID: $orderRequestId");
    } else {
      debugPrint("⚠️ No navigation arguments received.");
    }
  }
 selectProductType(ProductModel value) {
    selectedProduct.value = value;
     getDealerOrderList( selectedProduct.value.productId.toString());
  }
  Future<void> getDealerOrderList(String productId) async {
    debugPrint("🔄 Fetching dealer order request list...");
    try {
      final response = await _repository.getDealerorderlist(productId);

      if (response.isEmpty) {
        debugPrint("ℹ️ Dealer order list is empty.");
      } else {
        debugPrint(
            "✅ Dealer order list fetched successfully. Count: ${response.length}");
      }

      orderList.assignAll(response);
      debugPrint(
          "📋 Updated orderList in controller with ${orderList.length} items.");
    } catch (e) {
      String errorMsg = ErrorUtils.extractErrorMessage(e.toString());
      AppDialog.showSnackBar('Error', errorMsg);
    }
  }
}
