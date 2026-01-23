import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/Dsm/repositorydsm.dart';
import 'package:prabhusteels/core/resources/repository.dart';
import 'package:prabhusteels/core/utils/app_enums.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_product.dart';
import 'package:prabhusteels/Dsm/feature/se_order_summary/model/model_dsm_seorder_summary.dart';

class dsmseordersummarycontrolller extends GetxController {
  late final _repository = DsmRepository();
  final Repository _serepository = Repository();
  RxString selectedMonth = ''.obs;
  RxString selectedYear = ''.obs;
  var filterValue = "1".obs;
  var Modeldsmorderreport = Modeldsmseorderreport().obs;
  var OrderList = <OrderReport>[].obs;
  var productTypeList = ProductType.values.obs;
  var selectedProduct = ProductModel().obs;
  var productsList = <ProductModel>[].obs;
  
  @override
  void onInit() {
    updateDate();
    getProducts();
    super.onInit();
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

  selectProductType(ProductModel value) {
    selectedProduct.value = value;
    getdsmseordersummaryreport();
    // Variables.selectedproduct=value;
  }

  getProducts() async {
    debugPrint("calling initially get products");
    try {
      final response = await _serepository.getProducts();
      productsList.value = response;
      if (productsList.value.isNotEmpty) {
        selectedProduct.value = productsList.value[0];
        getdsmseordersummaryreport();
      }
    } catch (e) {
      debugPrint("the error is $e");
    }
  }

  void updateDate() {
    final now = DateTime.now();
    selectedYear.value = now.year.toString();
    selectedMonth.value = DateFormat.MMMM().format(now);
  }

  selectMonthFunc(String month) {
    selectedMonth.value = month;
    getdsmseordersummaryreport();
  }

  selectYearFunc(String year) {
    selectedYear.value = year;
    getdsmseordersummaryreport();
  }

  filterFunction(String va) {
    filterValue.value = va;
    filterbyEmployeeId();
  }

  filterbyEmployeeId() {
    OrderList.value = Modeldsmorderreport.value.orderReport
            ?.where(
                (order) => order.employeeTypeId.toString() == filterValue.value)
            .toList() ??
        [];
    OrderList.refresh();
  }

  Future<void> getdsmseordersummaryreport() async {
    try {
      String monthCount = getMonthNumber(selectedMonth.value);
      final response = await _repository.Dsmseordersummaryreport(
          month: monthCount,
          year: selectedYear.value,
          productId: selectedProduct.value.productId.toString());
      debugPrint("Response : ${response}");
      Modeldsmorderreport.value = response;
      filterbyEmployeeId();
    } catch (e) {
      debugPrint("the error message : $e");
    }
  }
}
