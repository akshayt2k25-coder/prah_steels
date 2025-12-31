import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/core/utils/common_function.dart';
import 'package:prabhusteels/core/resources/repository.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_product.dart';
import 'package:prabhusteels/Se/feature/target_achievement/model/model_target_achievement.dart';

class TargetAchievementController extends GetxController {
  final Repository _repository = Repository();

  final Rxn<ModelTargetAchievement> targetAchievement =
      Rxn<ModelTargetAchievement>();

  final RxString selectedMonth = DateFormat('MMMM').format(DateTime.now()).obs;
  final RxString selectedYear = DateTime.now().year.toString().obs;

  var productsList = <ProductModel>[].obs;
  var selectedProduct = ProductModel().obs;

  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    getProducts();
  }

  Future<void> getProducts() async {
    try {
      isLoading.value = true;

      final response = await _repository.getProducts();
      productsList.assignAll(response);

      if (productsList.isNotEmpty) {
        selectedProduct.value = productsList.first;
        _loadTargetAchievement();
      }
    } catch (e) {
      debugPrint("❌ getProducts Error: $e");
    } finally {
      isLoading.value = false;
    }
  }

  void selectProductType(ProductModel value) {
    selectedProduct.value = value;
    _loadTargetAchievement();
  }

  void changeMonth(String value) {
    selectedMonth.value = value;
    _loadTargetAchievement();
  }

  void changeYear(String value) {
    selectedYear.value = value;
    _loadTargetAchievement();
  }

  Future<void> _loadTargetAchievement() async {
    if (selectedProduct.value == null) return;

    try {
      isLoading.value = true;

      final monthNumeric = getMonthNumericValue(selectedMonth.value).toString();

      final response = await _repository.TargetAchievementget(
        monthNumeric,
        selectedYear.value,
        selectedProduct.value!.productCode ?? "",
      );

      targetAchievement.value = response;
    } catch (e) {
      debugPrint("❌ Target Achievement Error: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
