import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/Dsm/repositorydsm.dart';
import 'package:prabhusteels/Dsm/feature/se_lead_summary/model/model_dsm_selead_summary.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_product.dart';

class RsmseLeadReportcontrolller extends GetxController {
  late final _repository = DsmRepository();
  RxString selectedMonth = ''.obs;
  RxString selectedYear = ''.obs;
  var leadReportList = Modeldsmseleadreport().obs;
  var lisLeadReport = <LeadReport>[].obs;
  var isLoading = false.obs;

  var selectedProductid = ''.obs;
  var productsList = <ProductModel>[].obs;
  var selectedProduct = ProductModel().obs;

  // var filterValue = Variables.chooseType == "RSM" ? "1".obs : "3".obs;
  var filterValue = "1".obs;

  @override
  void onInit() async {
    super.onInit();
    updateDate();
    await getProducts();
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
    Dsmseleadsummaryreportge(
        productid: selectedProduct.value.productId.toString());
  }

  void updateDate() {
    final now = DateTime.now();
    selectedYear.value = now.year.toString();
    selectedMonth.value = DateFormat.MMMM().format(now);
  }

  selectMonthFunc(String month) {
    selectedMonth.value = month;
    Dsmseleadsummaryreportge(
        productid: selectedProduct.value.productId.toString());
  }

  selectYearFunc(String year) {
    selectedYear.value = year;
    Dsmseleadsummaryreportge(
        productid: selectedProduct.value.productId.toString());
  }

  filterFunction(String va) {
    filterValue.value = va;
    filterbyEmployeeId();
  }

  filterbyEmployeeId() {
    lisLeadReport.value = leadReportList.value.leadReport
            ?.where(
                (lead) => lead.employeeTypeId.toString() == filterValue.value)
            .toList() ??
        [];
    lisLeadReport.refresh();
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
      await Dsmseleadsummaryreportge(
          productid: selectedProduct.value.productId.toString());
    } catch (e) {
      debugPrint("the error is $e");
    } finally {
      isLoading(false);
    }
  }

  Future<void> Dsmseleadsummaryreportge({required String productid}) async {
    try {
      String monthCount = getMonthNumber(selectedMonth.value);
      final response = await _repository.Dsmseleadsummaryreport(
          month: monthCount,
          year: selectedYear.value,
          productid: productid.toString());
      debugPrint("response: ${response}");
      leadReportList.value = response;
      filterFunction(filterValue.value);
    } catch (e) {
      debugPrint("the error message :$e");
    }
  }
}
