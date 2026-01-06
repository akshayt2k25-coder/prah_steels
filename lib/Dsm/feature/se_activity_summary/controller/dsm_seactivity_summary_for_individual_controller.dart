import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/Dsm/repositorydsm.dart';
import 'package:prabhusteels/Dsm/feature/se_activity_summary/model/model_dsm_seactivity_for_individual.dart';

class dsmseactivitysummaryforindividualcontrolller extends GetxController {
  late final _repository = DsmRepository();
  var appBarName = "".obs;
  String productId = "";
  String selectedemployeeid = '';
  var selectedtotalactivty = "".obs;
  RxString selectedMonth = ''.obs;
  RxString selectedYear = ''.obs;
  var Modeldsmactivityreportforindividualreport =
      Modeldsmseactivityreportforindividual().obs;
  @override
  void onInit() {
    _getArguments();
    viewdsmseactivitysummaryforindividualreport();
    super.onInit();
  }

  void _getArguments() {
    debugPrint("calling");
    if (Get.arguments != null) {
      selectedemployeeid = Get.arguments["employee_id"];
      productId = Get.arguments["product_id"] ?? "";
      appBarName.value = Get.arguments["app_bar_name"];
      
      selectedYear.value = Get.arguments["selected_year"] ?? "";
      selectedMonth.value = Get.arguments["selected_month"] ?? "";
      selectedtotalactivty.value = Get.arguments["total_activity"];
      viewdsmseactivitysummaryforindividualreport();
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


  selectMonthFunc(String month) {
    selectedMonth.value = month;
    viewdsmseactivitysummaryforindividualreport();
  }

  selectYearFunc(String year) {
    selectedYear.value = year;
    viewdsmseactivitysummaryforindividualreport();
  }

  Future<void> viewdsmseactivitysummaryforindividualreport() async {
    try {
      String monthCount = getMonthNumber(selectedMonth.value);
      final response =
          await _repository.dsmseactivitysummaryforindividualscreen(
              month: monthCount,
              year: selectedYear.value,
              productId: productId,
              selectedId: selectedemployeeid);
      debugPrint("Response : ${response}");
      Modeldsmactivityreportforindividualreport.value = response;
    } catch (e) {
      debugPrint("the error message : $e");
    }
  }
}
