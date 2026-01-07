import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/Dsm/repositorydsm.dart';
import 'package:prabhusteels/Dsm/feature/se_sales_summary/model/model_dsm_sesales_summary_for_individual.dart';

class SesalesIndividualcontrolller extends GetxController {
  late final _repository = DsmRepository();
  var amount = "".obs;
  String selecetdId = "";
  String selectedProductId = "";
  var appBarName = "".obs;
  RxString selectedMonth = ''.obs;
  RxString selectedYear = ''.obs;
  var Modeldsmsalessummaryforindividualreport =
      Modeldsmsalessummaryforindividual().obs;

  @override
  void onInit() {
    super.onInit();
    _getArguments();
    // updateDate();
    getSeReportSalesExecutive(
      productid: selectedProductId
    );
  }

  void _getArguments() {
    debugPrint("calling");
    if (Get.arguments != null) {
      selectedMonth.value=Get.arguments["month"];
      selectedYear.value=Get.arguments["year"];
      selectedProductId = Get.arguments["productid"];
      selecetdId = Get.arguments["id"];
      appBarName.value = Get.arguments["app_bar_name"];
      amount.value = Get.arguments["amount"];
    }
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
    getSeReportSalesExecutive(
      productid: selectedProductId
    );
  }

  selectYearFunc(String year) {
    selectedYear.value = year;
    getSeReportSalesExecutive(
      productid: selectedProductId
    );
  }

  Future<void> getSeReportSalesExecutive({required String productid}) async {
    try {
      String monthCount = getMonthNumber(selectedMonth.value);
      final response = await _repository.getSeReportSalesExecutive(
          selectedId: selecetdId,
          month: monthCount,
          year: selectedYear.value,
          productid: selectedProductId);
      debugPrint("Response: ${response}");
      Modeldsmsalessummaryforindividualreport.value = response;
    } catch (e) {
      debugPrint("the error message : $e");
    }
  }
}
