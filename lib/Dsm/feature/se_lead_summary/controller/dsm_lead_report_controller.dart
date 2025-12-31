import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/Dsm/repositorydsm.dart';
import 'package:prabhusteels/core/constants/Variables.dart';
import 'package:prabhusteels/core/utils/app_enums.dart';
import 'package:prabhusteels/Dsm/feature/se_lead_summary/model/model_dsm_selead_summary.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_product.dart';

class dsmsLeadReportcontrolller extends GetxController {
  late final _repository = DsmRepository();
  RxString selectedMonth = ''.obs;
  RxString selectedYear = ''.obs;
  var selectedProductid = ''.obs;
  var filterValue = "1".obs;
  var Modeldsmleadreport = Modeldsmseleadreport().obs;
  var leadReportList = <LeadReport>[].obs;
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
    dsmseleadsummaryreport();
  }

  void updateDate() {
    final now = DateTime.now();
    selectedYear.value = now.year.toString();
    selectedMonth.value = DateFormat.MMMM().format(now);
  }

  selectMonthFunc(String month) {
    selectedMonth.value = month;
    dsmseleadsummaryreport();
  }

  selectYearFunc(String year) {
    selectedYear.value = year;
    dsmseleadsummaryreport();
  }

  filterFunction(String va) {
    filterValue.value = va;
    filterbyEmployeeId();
  }

  filterbyEmployeeId() {
    leadReportList.value = Modeldsmleadreport.value.leadReport
            ?.where(
                (lead) => lead.employeeTypeId.toString() == filterValue.value)
            .toList() ??
        [];
    leadReportList.refresh();
  }

  getProducts() async {
    debugPrint("calling initially get products");
    try {
      final response = await _repository.getProducts();
      productsList.value = response;
      if (productsList.isNotEmpty) {
        selectedProduct.value = productsList.first;
        selectedProductid.value = selectedProduct.value.productId.toString();
        dsmseleadsummaryreport();
      }
    } catch (e) {
      debugPrint("the error is $e");
    }
  }

  Future<void> dsmseleadsummaryreport() async {
    try {
      String monthCount = getMonthNumber(selectedMonth.value);
      final response = await _repository.Dsmseleadsummaryreport(
          month: monthCount,
          year: selectedYear.value,
          productid: selectedProduct.value.productId.toString());
      debugPrint("Response : ${response}");
      Modeldsmleadreport.value = response;
      filterbyEmployeeId();
    } catch (e) {
      debugPrint("the error message : $e");
    }
  }
}
