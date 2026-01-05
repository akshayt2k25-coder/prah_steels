import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/Dsm/repositorydsm.dart';
import 'package:prabhusteels/Dsm/feature/se_activity_summary/model/model_dsm_seactivity_summary.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_product.dart';
import 'package:prabhusteels/core/constants/Variables.dart';
import 'package:prabhusteels/core/utils/app_enums.dart';

class dsmseactivitysummarycontrolller extends GetxController {
  late final _repository = DsmRepository();
   RxString selectedMonth = ''.obs;
  RxString selectedYear = ''.obs;
  var Modeldsmactivityreport = Modeldsmseactivityreport().obs;
   final RxList<ProductModel> productsList = <ProductModel>[].obs;
  var selecytedProduct = ProductType.tataTiscon.obs;
    final Rx<ProductModel> selectedProduct = ProductModel().obs;
  @override
  void onInit() {
    updateDate();
    getProducts();
 
    super.onInit();
  }
     void selectProductType(ProductModel value) {
    selectedProduct.value = value;
   getdsmseactivitysummaryreport(productId: selectedProduct.value.productId.toString());
  }

  String getMonthNumber(String monthName) {
    List<String> monthNames = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December'
    ];

    return (monthNames.indexOf(monthName) + 1).toString();
  }

  void updateDate() {
    final now = DateTime.now();
    selectedYear.value = now.year.toString();
    selectedMonth.value = DateFormat.MMMM().format(now);
  }


    Future<void> getProducts() async {
    debugPrint("📦 Fetching products...");
    try {
      final response = await _repository.getProducts();
      productsList.assignAll(response);

      if (productsList.isNotEmpty) {
        selectedProduct.value = productsList.first;
        await getdsmseactivitysummaryreport(
          productId: selectedProduct.value.productId.toString(),
        );
      }
    } catch (e) {
      debugPrint("❌ Product error: $e");
    }
  }

  selectMonthFunc(String month) {
    selectedMonth.value = month;
    getdsmseactivitysummaryreport(productId: selectedProduct.value.productId.toString());
  }

  selectYearFunc(String year) {
    selectedYear.value = year;
    getdsmseactivitysummaryreport(productId: selectedProduct.value.productId.toString());
  }

  Future<void> getdsmseactivitysummaryreport({required String productId}) async {
    try {
      String monthCount = getMonthNumber(selectedMonth.value);
      final response = await _repository.Dsmseactivitysummaryreport(
          month: monthCount, year: selectedYear.value,productId: productId);
      debugPrint("response: ${response}");
      Modeldsmactivityreport.value = response;
    } catch (e) {
      debugPrint("the error message : $e");
    }
  }
}
