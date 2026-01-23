import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/Dsm/repositorydsm.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_product.dart';
import 'package:prabhusteels/Dsm/feature/se_sales_summary/model/model_dsm_sesales_summary.dart';

class Rsmsesalessummarycontrolller extends GetxController {
  late final _repository = DsmRepository();
  RxString selectedMonth = ''.obs;
  RxString selectedYear = ''.obs;
  var isLoading = false.obs;
  var dataLoading = false.obs;
  var filterValue = "1".obs;
  var selectedProductid = ''.obs;
  var productsList = <ProductModel>[].obs;
  var selectedProduct = ProductModel().obs;
  var Modelrsmsalessummaryreport = Modeldsmsalessummary().obs;
  var salesReportList = <SalesReport>[].obs;
  
  @override
  void onInit() async {
    updateDate();
    await getProducts();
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

  void selectProductType(ProductModel value) {
    selectedProduct.value = value;
    getRsmsalesoverviewReport(
        productid: selectedProduct.value.productId.toString());
  }

  void updateDate() {
    final now = DateTime.now();
    selectedYear.value = now.year.toString();
    selectedMonth.value = DateFormat.MMMM().format(now);
  }

  selectMonthFunc(String month) {
    selectedMonth.value = month;
    getRsmsalesoverviewReport(
        productid: selectedProduct.value.productId.toString());
  }

  selectYearFunc(String year) {
    selectedYear.value = year;
    getRsmsalesoverviewReport(
        productid: selectedProduct.value.productId.toString());
  }

  filterFunction(String va) {
    filterValue.value = va;
    filterbyEmployeeId();
    getRsmsalesoverviewReport(
        productid: selectedProduct.value.productId.toString());
  }

  filterbyEmployeeId() {
    salesReportList.value = Modelrsmsalessummaryreport.value.salesReport
            ?.where(
                (sales) => sales.employeeTypeId.toString() == filterValue.value)
            .toList() ??
        [];
    salesReportList.refresh();
  }

  getProducts() async {
    debugPrint("calling initially get products");
    try {
      isLoading(true);
      final response = await _repository.getProducts();
      productsList.value = response;
      if (productsList.isNotEmpty) {
        selectedProduct.value = productsList.first;
        selectedProductid.value = selectedProduct.value.productId.toString();
      }
      await getRsmsalesoverviewReport(
          productid: selectedProduct.value.productId.toString());
    } catch (e) {
      debugPrint("the error is $e");
    } finally {
      isLoading(false);
    }
  }

  Future<void> getRsmsalesoverviewReport({required String productid}) async {
    try {
      dataLoading(true);
      String monthCount = getMonthNumber(selectedMonth.value);
      final response = await _repository.getDsmsalessummaryReport(
          month: monthCount,
          year: selectedYear.value,
          productId: productid.toString());
      debugPrint("Response: ${response}");
      Modelrsmsalessummaryreport.value = response;
      filterbyEmployeeId();
    } catch (e) {
      debugPrint("the error message :$e");
    } finally {
      dataLoading(false);
    }
  }
}
