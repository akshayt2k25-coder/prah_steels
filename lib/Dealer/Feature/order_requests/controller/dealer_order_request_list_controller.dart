import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:prabhusteels/Dealer/repositorydealer.dart';
import 'package:prabhusteels/Aso/features/dealer_order_request/model/model_dealer_order_request.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_product.dart';

class DealerappOrderRequestListController extends GetxController {
  final DealerRepository _repository = DealerRepository();

  // Observables
  final RxList<ModelAsodealerorderlist> orderList =
      <ModelAsodealerorderlist>[].obs;
  final RxBool isSearch = false.obs;
  final RxBool isLoading = false.obs;
 var selectedProduct = ProductModel().obs;
  var productsList = <ProductModel>[].obs;
  @override
  void onInit() {
    super.onInit();
    getProducts();
  }
  getProducts() async {
    debugPrint("calling initially get products");
    try {
      final response = await _repository.getProducts();
      productsList.value = response;
      if (productsList.isNotEmpty) {
        selectedProduct.value = productsList.first;
        fetchDealerOrderList( selectedProduct.value.productId.toString());
      }
    } catch (e) {
      debugPrint("the error is $e");
    }
  }
   selectProductType(ProductModel value) {
    selectedProduct.value = value;
     fetchDealerOrderList( selectedProduct.value.productId.toString());
  }
  /// Fetch dealer order request list from repository
  Future<void> fetchDealerOrderList(String productId) async {
    try {
      isLoading.value = true;
      debugPrint("Fetching dealer order request list...");

      final response = await _repository.getDealerOrderRequestList(productId);
      orderList.assignAll(response);

      debugPrint("Dealer order list fetched successfully. "
          "Total orders: ${orderList.length}");
    } catch (e, stackTrace) {
      debugPrint("Error fetching dealer order list: $e");
      debugPrint(stackTrace.toString());
      // Get.snackbar(
      //   "Error",
      //   "Failed to fetch dealer orders. Please try again.",
      //   backgroundColor: Colors.red,
      //   colorText: Colors.white,
      // );
    } finally {
      isLoading.value = false;
    }
  }
}
