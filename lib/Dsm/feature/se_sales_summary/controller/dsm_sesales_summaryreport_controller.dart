import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/Dsm/repositorydsm.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_product.dart';
import 'package:prabhusteels/Dsm/feature/se_sales_summary/model/model_dsm_sesales_summary.dart';

class DsmSesalesSummaryreportController extends GetxController {
  late final _repository = DsmRepository();
  RxString selectedMonth = ''.obs;
  RxString selectedYear = ''.obs;
  var filterValue = "1".obs;
  var selectedProductid = ''.obs;
  var productsList = <ProductModel>[].obs;
  var selectedProduct = ProductModel().obs;
  var Modeldsmsalessummaryreport = Modeldsmsalessummary().obs;
  var salesReportList = <SalesReport>[].obs;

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

  void updateDate() {
    final now = DateTime.now();
    selectedYear.value = now.year.toString();
    selectedMonth.value = DateFormat.MMMM().format(now);
  }

  selectMonthFunc(String month) {
    selectedMonth.value = month;
    getDsmsalessummaryReport(
        productid: selectedProduct.value.productId.toString());
  }

  selectProductType(ProductModel value) {
    selectedProduct.value = value;
    getDsmsalessummaryReport(
        productid: selectedProduct.value.productId.toString());
  }

  selectYearFunc(String year) {
    selectedYear.value = year;
    getDsmsalessummaryReport(
        productid: selectedProduct.value.productId.toString());
  }

  filterFunction(String va) {
    filterValue.value = va;
    filterbyEmployeeId();
  }

  filterbyEmployeeId() {
    salesReportList.value = Modeldsmsalessummaryreport.value.salesReport
            ?.where(
                (sales) => sales.employeeTypeId.toString() == filterValue.value)
            .toList() ??
        [];
    salesReportList.refresh();
  }

  getProducts() async {
    debugPrint("calling initially get products");
    try {
      final response = await _repository.getProducts();
      productsList.value = response;
      if (productsList.isNotEmpty) {
        selectedProduct.value = productsList.first;
        selectedProductid.value = selectedProduct.value.productId.toString();
        getDsmsalessummaryReport(
            productid: selectedProduct.value.productId.toString());
      }
    } catch (e) {
      debugPrint("the error is $e");
    }
  }

  Future<void> getDsmsalessummaryReport({required String productid}) async {
    try {
      String monthCount = getMonthNumber(selectedMonth.value);
      final response = await _repository.getDsmsalessummaryReport(
          month: monthCount,
          year: selectedYear.value,
          productId: productid.toString());
      debugPrint("Response: ${response}");
      Modeldsmsalessummaryreport.value = response;
      filterbyEmployeeId();
      // salesReportList.value = Modeldsmsalessummaryreport.value.salesReport ?? [];
      // salesReportList.refresh();
    } catch (e) {
      debugPrint("the error message: $e");
    }
  }
}
