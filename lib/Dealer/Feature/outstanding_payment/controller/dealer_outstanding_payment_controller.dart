import 'dart:async';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/Dealer/repositorydealer.dart';
import 'package:prabhusteels/Dealer/feature/outstanding_payment/model/model_dealer_outstanding_payment.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_product.dart';

class DealerOutstandingpaymentController extends GetxController {
  final DealerRepository _repository = DealerRepository();

  final RxList<ProductModel> productsList = <ProductModel>[].obs;
  final Rx<ProductModel> selectedProduct = ProductModel().obs;

  final RxList<Modeldealeroutstandingpayment> outstandingPaymentList =
      <Modeldealeroutstandingpayment>[].obs;
  final RxBool isLoading = false.obs;
  String outstandingRequestId = '';
  final RxBool isSearching = false.obs;

  Timer? _refreshTimer;

  @override
  void onInit() {
    getProducts();
    _startAutoRefresh();
    super.onInit();
  }

  Future<void> getProducts() async {
    try {
      isLoading.value = true;

      final response = await _repository.getProducts();
      productsList.assignAll(response);

      if (productsList.isNotEmpty) {
        selectedProduct.value = productsList.first;
        fetchDealerOutstandingPayments(
            null, selectedProduct.value.productId.toString());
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
    fetchDealerOutstandingPayments(
      null,
      value.productId?.toString(),
    );
  }

  /// Fetch dealer outstanding payment list
  Future<void> fetchDealerOutstandingPayments(
    String? searchkey,
    String? productId,
  ) async {
    try {
      isLoading.value = true;
      debugPrint("Fetching dealer outstanding payment list...");

      final response = await _repository.getDealerOutstandingPayments(
        searchkey: searchkey ?? "null",
        productId: productId,
      );
      outstandingPaymentList.assignAll(response);
      debugPrint(
        "Outstanding payment list fetched successfully. "
        "Successfully",
      );
    } catch (e, stackTrace) {
      debugPrint("Error fetching outstanding payments: $e");
      debugPrint(stackTrace.toString());
      // Get.snackbar(
      //   "Error",
      //   "Failed to load outstanding payments. Please try again.",
      //   backgroundColor: Colors.red,
      //   colorText: Colors.white,
      // );
    } finally {
      isLoading.value = false;
    }
  }

  void onSearchChanged(String value) {
    if (value.isEmpty) {
      isSearching.value = false;
      fetchDealerOutstandingPayments(
        null,
        selectedProduct.value.productId?.toString(),
      );
    } else {
      isSearching.value = true;
      fetchDealerOutstandingPayments(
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
          fetchDealerOutstandingPayments(
            null,
            selectedProduct.value.productId?.toString(),
          );
        }
      },
    );
  }

  Future<void> refreshPayments() async {
    await fetchDealerOutstandingPayments(
      null,
      selectedProduct.value.productId?.toString(),
    );
  }
}
