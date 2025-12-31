import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/core/resources/repository.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_product.dart';
import 'package:prabhusteels/Se/feature/influencer_visit/model/model_Influencervisit_list.dart';

class InfluencerVisitListController extends GetxController {
  late final _repository = Repository();
  var filter = "open-list".obs;
  var status = "Opened".obs;
  List<ModelInfluencerList> dataList = [];
  RxList<ModelInfluencerList> influencervisitList = <ModelInfluencerList>[].obs;
  var productsList = <ProductModel>[].obs;
  var selectedProduct = ProductModel().obs;
  var isBusy = false.obs;
  @override
  void onInit() {
    getProducts();
    getinfluencervisit();
    super.onInit();
  }

  getProducts() async {
    debugPrint("calling initially get products");
    try {
      final response = await _repository.getProducts();
      productsList.value = response;
      if (productsList.isNotEmpty) {
        selectedProduct.value = productsList.first;
      }
    } catch (e) {
      debugPrint("the error is $e");
    }
  }

  void getinfluencervisit({String? id}) async {
    try {
      if (!isBusy.value) isBusy(true);
      debugPrint("Calling influencer visit list API...");
      var response = await _repository.getinfluencervisitlist(
          status: filter.value, id: id);
      influencervisitList.value = response;
    } catch (e) {
      debugPrint("The error is $e");
    } finally {
      isBusy(false);
    }
  }

  void searchinfluencervisit(
      {required String searchkey, required String status, String? id}) async {
    try {
      if (!isBusy.value) isBusy(true);
      debugPrint("Calling influencer visit list API...");
      var response = await _repository.searchinfluencervisitlist(
          search: searchkey, status: status, id: id);
      influencervisitList.value = response;
    } catch (e) {
      debugPrint("The error is $e");
    } finally {
      isBusy(false);
    }
  }

  selectedFilter(String key) {
    filter.value = key;
    getinfluencervisit(id: selectedProduct.value.productId.toString());
  }

  selectProductType(ProductModel value) {
    selectedProduct.value = value;
    getinfluencervisit(id: selectedProduct.value.productId.toString());
  }

  void filterLeadsByStatus(String status) {
    debugPrint("Filtering for status: $status");
    influencervisitList.value =
        dataList.where((influencer) => influencer.status == status).toList();
    debugPrint("Filtered list count: ${influencervisitList.length}");
  }
}
