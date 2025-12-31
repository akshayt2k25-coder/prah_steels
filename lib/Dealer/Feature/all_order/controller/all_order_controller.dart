import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/Dealer/repositorydealer.dart';
import 'package:prabhusteels/Dealer/feature/all_order/model/model_dealer_all_order_list.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_product.dart';

class DealerAllOrderListController extends GetxController {
  final DealerRepository _repository = DealerRepository();

  // Observables
  final RxList<Modeldealerallorderlist> dealerAllOrderList =
      <Modeldealerallorderlist>[].obs;

  final RxBool isSearch = false.obs;
  final RxBool isLoading = false.obs;
  var productsList = <ProductModel>[].obs;
  var selectedProduct = ProductModel().obs;

  // Arguments
  late final String dealerAppAllOrderId;

  @override
  void onInit() {
    super.onInit();
    getProducts();
    fetchDealerAllOrders();
  }

  getProducts() async {
    debugPrint("calling initially get products");
    try {
      final response = await _repository.getProducts();
      productsList.value = response;
      if (productsList.isNotEmpty) {
        selectedProduct.value = productsList.first;
        fetchDealerAllOrders(
            productId: selectedProduct.value.productId.toString());
      }
    } catch (e) {
      debugPrint("the error is $e");
    }
  }

  selectProductType(ProductModel value) {
    selectedProduct.value = value;
    fetchDealerAllOrders(productId: selectedProduct.value.productId.toString());
  }

  /// ✅ Fetch all dealer orders
  Future<void> fetchDealerAllOrders({String? productId}) async {
    isLoading.value = true;
    try {
      debugPrint("📡 Fetching dealer all order list...");

      final orders = await _repository.getDealerAllOrder(
        productId: productId,
      );
      dealerAllOrderList.assignAll(orders);

      debugPrint("✅ Dealer orders fetched: ${orders.length}");
    } catch (e, stack) {
      debugPrint("❌ Error fetching dealer orders → $e");
      debugPrint(stack.toString());
      _showErrorSnackbar(
        "Failed to load dealer orders. Please try again.",
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// ✅ Show Snackbar for Errors
  void _showErrorSnackbar(String message) {
    Get.snackbar(
      "Error",
      message,
      backgroundColor: Colors.redAccent,
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
    );
  }
}
