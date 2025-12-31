import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/Dsm/repositorydsm.dart';
import 'package:prabhusteels/Dsm/feature/se_activity_summary/model/model_dsm_seactivity_summary.dart';
import 'package:prabhusteels/core/constants/Variables.dart';
import 'package:prabhusteels/core/utils/app_enums.dart';

class dsmseactivitysummarycontrolller extends GetxController {
  late final _repository = DsmRepository();
   RxString selectedMonth = ''.obs;
  RxString selectedYear = ''.obs;
  var Modeldsmactivityreport = Modeldsmseactivityreport().obs;
  var productTypeList = ProductType.values.obs;
  var selecytedProduct = ProductType.tataTiscon.obs;
  @override
  void onInit() {
    updateDate();
    getdsmseactivitysummaryreport();
    super.onInit();
  }
      selectProductType(ProductType value){
    selecytedProduct.value=value;
    Variables.selectedproduct=value;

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
    getdsmseactivitysummaryreport();
  }

  selectYearFunc(String year) {
    selectedYear.value = year;
    getdsmseactivitysummaryreport();
  }

  Future<void> getdsmseactivitysummaryreport() async {
    try {
      String monthCount = getMonthNumber(selectedMonth.value);
      final response = await _repository.Dsmseactivitysummaryreport(
          month: monthCount, year: selectedYear.value);
      debugPrint("response: ${response}");
      Modeldsmactivityreport.value = response;
    } catch (e) {
      debugPrint("the error message : $e");
    }
  }
}
