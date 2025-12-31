import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_product.dart';
import 'package:prabhusteels/Sm/repositorysm.dart';
import 'package:prabhusteels/Sm/features/manage_order_approvals/model/model_manage_order_approvals.dart';

class ManageOrderApprovalsController extends GetxController {
  final SmRepository _repository = SmRepository();

  final RxList<Modelmanageorderapprovalslist> orderApprovals =
      <Modelmanageorderapprovalslist>[].obs;

  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  final RxList<ProductModel> productsList = <ProductModel>[].obs;
  final Rx<ProductModel> selectedProduct = ProductModel().obs;

  @override
  void onReady() {
    super.onReady();
    getProducts();
  }

  Future<void> getProducts() async {
    debugPrint("📦 Fetching products...");
    try {
      final response = await _repository.getProducts();
      productsList.assignAll(response);

      if (productsList.isNotEmpty) {
        selectedProduct.value = productsList.first;
        await fetchManageOrderApprovals(
          selectedProduct.value.productId.toString(),
        );
      }
    } catch (e) {
      debugPrint("❌ Product fetch error: $e");
      errorMessage("Failed to load products");
    }
  }

  /// Select product filter
  void selectProductType(ProductModel value) {
    orderApprovals.clear();
    if (selectedProduct.value.productId == value.productId) return;
    selectedProduct.value = value;
    fetchManageOrderApprovals(value.productId.toString());
  }

  /// Refresh orders (Pull-to-refresh / After Accept-Reject)
  Future<void> refreshOrders() async {
    orderApprovals.clear();
    if (selectedProduct.value.productId == null) return;

    await fetchManageOrderApprovals(
      selectedProduct.value.productId.toString(),
    );
  }

  /// Fetch manage order approvals
  Future<void> fetchManageOrderApprovals(String productId) async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      debugPrint("🔄 Fetching manage order approvals...");
      final response = await _repository.getmanageorderapprovals(
        productId: productId,
      );
      orderApprovals.assignAll(response);
      debugPrint(
        "✅ Manage order approvals fetched. Total: ${orderApprovals.length}",
      );
    } catch (e, stack) {
      debugPrint("❌ Error fetching approvals: $e");
      debugPrint(stack.toString());
      errorMessage.value = "Failed to load order approvals";
    } finally {
      isLoading.value = false;
    }
  }
}
