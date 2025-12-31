import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/Dealer/repositorydealer.dart';
import 'package:prabhusteels/Dealer/feature/payment_history/model/payment_history_list_model.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_product.dart';

class PaymentHistoryListController extends GetxController {
  late final DealerRepository _repository = DealerRepository();
  var isLoading = false.obs;
  final RxString filter = "All".obs;
  final RxList<PaymentHistoryListModel> filterList =
      <PaymentHistoryListModel>[].obs;
  List<PaymentHistoryListModel> dataList = [];
  final RxList<ProductModel> productsList = <ProductModel>[].obs;
  final Rx<ProductModel> selectedProduct = ProductModel().obs;
  @override
  void onInit() {
    super.onInit();
    getProducts();
  }

  void selectFilter(String key) {
    filter.value = key;
    _filterByStatus(filter.value);
  }

  Future<void> getProducts() async {
    debugPrint("📦 Fetching products...");
    try {
      final response = await _repository.getProducts();
      productsList.assignAll(response);

      if (productsList.isNotEmpty) {
        selectedProduct.value = productsList.first;
        await getPaymentHistory(
          selectedProduct.value.productId.toString(),
        );
      }
    } catch (e) {
      debugPrint("❌ Product error: $e");
    }
  }

  void selectProductType(ProductModel value) {
    selectedProduct.value = value;
    getPaymentHistory(
      value.productId.toString(),
    );
  }

  /// Filters dataList based on paymentTerms or shows all if "All" selected
  void _filterByStatus(String status) {
    debugPrint("🔍 Filtering by status: $status");

    if (status == 'All') {
      filterList.value = List.from(dataList);
      debugPrint("✅ Showing all records: ${filterList.length}");
    } else {
      final filtered = dataList
          .where((item) => (item.paymentTerms ?? '').trim() == status)
          .toList();

      filterList.value = filtered;
      debugPrint("✅ Filtered records: ${filtered.length}");
    }

    filterList.refresh();
  }

  Future<void> getPaymentHistory(String producId) async {
    try {
      isLoading(true);
      debugPrint("📦 Fetching dealer payment history...");
      final response = await _repository.getPaymentHistory(productId: producId);
      dataList = response;
      _filterByStatus(filter.value);
    } catch (e, stack) {
      debugPrint("❌ Error fetching payment history: $e");
      debugPrint("📜 Stack trace: $stack");
    } finally {
      isLoading(false);
    }
  }
}
