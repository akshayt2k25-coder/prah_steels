import 'dart:async';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/Aso/repositoryaso.dart';
import 'package:prabhusteels/core/widgets/error_message.dart';
import 'package:prabhusteels/Aso/features/outstanding_payment/model/model_outstandingpayment.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_product.dart';

class OutstandingpaymentController extends GetxController {
  final AsoRepository _repository = AsoRepository();

  final RxList<ProductModel> productsList = <ProductModel>[].obs;
  final Rx<ProductModel> selectedProduct = ProductModel().obs;

  final RxList<ModelAsooutstandingpayment> outstandingpaymentList =
      <ModelAsooutstandingpayment>[].obs;

  final RxBool isLoading = false.obs;
  final RxBool isSearching = false.obs;

  Timer? _refreshTimer;

  @override
  void onInit() {
    getProducts();
    _startAutoRefresh();
    super.onInit();
  }

  @override
  void onClose() {
    _refreshTimer?.cancel();
    super.onClose();
  }

  Future<void> getProducts() async {
    try {
      isLoading.value = true;

      final response = await _repository.getProducts();
      productsList.assignAll(response);

      if (productsList.isNotEmpty) {
        selectedProduct.value = productsList.first;
        getoutstandingpayment(null, selectedProduct.value.productId.toString());
      }
    } catch (e) {
      debugPrint("❌ getProducts Error: $e");
    } finally {
      isLoading.value = false;
    }
  }

  void selectProductType(ProductModel value) {
    selectedProduct.value = value;
    isSearching.value = false;
    getoutstandingpayment(
      null,
      value.productId?.toString(),
    );
  }

  Future<void> getoutstandingpayment(
    String? searchkey,
    String? productId,
  ) async {
    try {
      isLoading.value = true;

      final response = await _repository.getoutstandingpayment(
        searchkey: searchkey ?? "null",
        productId: productId,
      );

      outstandingpaymentList.assignAll(response);
    } catch (e) {
      String errorMsg = ErrorUtils.extractErrorMessage(e.toString());
    //  AppDialog.showSnackBar('Error', errorMsg);
    } finally {
      isLoading.value = false;
    }
  }

  void onSearchChanged(String value) {
    if (value.isEmpty) {
      isSearching.value = false;
      getoutstandingpayment(
        null,
        selectedProduct.value.productId?.toString(),
      );
    } else {
      isSearching.value = true;
      getoutstandingpayment(
        value,
        selectedProduct.value.productId?.toString(),
      );
    }
  }

  void _startAutoRefresh() {
    _refreshTimer?.cancel();

    _refreshTimer = Timer.periodic(
      const Duration(minutes: 10),
      (_) {
        if (!isSearching.value) {
          getoutstandingpayment(
            null,
            selectedProduct.value.productId?.toString(),
          );
        }
      },
    );
  }

  Future<void> refreshPayments() async {
    await getoutstandingpayment(
      null,
      selectedProduct.value.productId?.toString(),
    );
  }
}
