import 'dart:async';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/core/resources/repository.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_product.dart';
import 'package:prabhusteels/Se/feature/all_order/model/model_orderlist.dart';

class AllorderController extends GetxController {
  final Repository _repository = Repository();

  String orderId = '';
  final RxBool isBusy = false.obs;
  final RxBool isSearch = false.obs;

  final RxList<ProductModel> productsList = <ProductModel>[].obs;
  final Rx<ProductModel> selectedProduct = ProductModel().obs;

  final RxList<Orderlist> orderList = <Orderlist>[].obs;
  final RxList<OrderSeachModel> orderSearchList = <OrderSeachModel>[].obs;

  Timer? _refreshTimer; 

  @override
  void onInit() {
    super.onInit();
    _getArguments();
    getProducts();
    _startAutoRefresh(); // 👈 start auto refresh
  }

  @override
  void onClose() {
    _refreshTimer?.cancel(); // 👈 stop timer
    super.onClose();
  }


  void _getArguments() {
    final args = Get.arguments;
    if (args != null) {
      orderId = args["order_id"] ?? "";
      isSearch.value = args["search"] ?? false;
    }
  }

  Future<void> getProducts() async {
    debugPrint("📦 Fetching products...");
    try {
      final response = await _repository.getProducts();
      productsList.assignAll(response);

      if (productsList.isNotEmpty) {
        selectedProduct.value = productsList.first;
        await fetchAllOrders(
          productId: selectedProduct.value.productId.toString(),
        );
      }
    } catch (e) {
      debugPrint("❌ Product error: $e");
    }
  }

  void selectProductType(ProductModel value) {
    selectedProduct.value = value;
    fetchAllOrders(
      productId: value.productId.toString(),
    );
  }


  Future<void> fetchAllOrders({
    String? searchKey,
    String? productId,
  }) async {
    try {
      isBusy(true);
      final response = await _repository.Allorderlist(
        searchkey: searchKey,
        productId: productId,
      );
      orderList.assignAll(response);
    } catch (e, st) {
      debugPrint("❌ Order fetch error: $e");
      debugPrint("$st");
    } finally {
      isBusy(false);
    }
  }

  Future<void> onSearchChanged(String value) async {
    try {
      isBusy(true);
      final response = await _repository.onChangeFunction(value);
      orderSearchList.assignAll(response ?? []);
    } catch (e, st) {
      debugPrint("❌ Search error: $e");
      debugPrint("$st");
    } finally {
      isBusy(false);
    }
  }

  void _startAutoRefresh() {
    _refreshTimer?.cancel();

    _refreshTimer = Timer.periodic(
      const Duration(minutes: 10),
      (timer) {
        if (isSearch.value) return;
        if (selectedProduct.value.productId != null) {
          fetchAllOrders(
            productId: selectedProduct.value.productId.toString(),
          );
        }
      },
    );
  }

  Future<void> refreshOrders() async {
    await fetchAllOrders(
      productId: selectedProduct.value.productId?.toString(),
    );
  }

  void clearData() {
    orderList.clear();
    orderSearchList.clear();
  }
}
