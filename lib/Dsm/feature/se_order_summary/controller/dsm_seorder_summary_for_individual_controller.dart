import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/Dsm/repositorydsm.dart';
import 'package:prabhusteels/Dsm/feature/se_order_summary/model/model_dsm_seorder_summary_for_individual.dart';

class dsmseordersummaryforindividualcontrolller extends GetxController {
  late final _repository = DsmRepository();
  RxString selectedMonth = ''.obs;
  RxString selectedYear = ''.obs;
  var appBarName = "".obs;
  String selectedemployeeid = '';
  var selectedtotalorder = "".obs;
  var filterValue = "Accounts Approved".obs;
  var ordersList = <Order>[].obs;
  String? productId;
  var Modeldsmseorderreportforindividualreport =
      Modeldsmseorderreportforindividual().obs;
  @override
  void onInit() {
    updateDate();
    _getArguments();
    viewdsmseordersummaryforindividual();
    super.onInit();
  }

  void _getArguments() {
    debugPrint("calling");
    if (Get.arguments != null) {
      selectedemployeeid = Get.arguments["employee_id"];
      appBarName.value = Get.arguments["app_bar_name"];
      selectedMonth.value=Get.arguments["month"];
      selectedYear.value=Get.arguments["year"];
      selectedtotalorder.value = Get.arguments["total_order"];
      productId = Get.arguments["product_id"];
      viewdsmseordersummaryforindividual();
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
    viewdsmseordersummaryforindividual();
  }

  selectYearFunc(String year) {
    selectedYear.value = year;
    viewdsmseordersummaryforindividual();
  }

  filterFunction(String va) {
    filterValue.value = va;
    filterbyEmployeeId();
  }

  filterbyEmployeeId() {
    ordersList.value = Modeldsmseorderreportforindividualreport.value.orders
            ?.where((order) => order.status.toString() == filterValue.value)
            .toList() ??
        [];
    ordersList.refresh();
    debugPrint("filter value : ${ordersList}");
  }

  Future<void> viewdsmseordersummaryforindividual() async {
    try {
      String monthCount = getMonthNumber(selectedMonth.value);
      var response = await _repository.dsmseordersummaryforindividualscreen(
          month: monthCount,
          year: selectedYear.value,
          producId: productId ?? "",
          selectedId: selectedemployeeid);
      debugPrint("Response : ${response}");
      Modeldsmseorderreportforindividualreport.value = response;
      ordersList.value =
          Modeldsmseorderreportforindividualreport.value.orders?.toList() ?? [];
      filterbyEmployeeId();
    } catch (e) {
      debugPrint("the error message : $e");
    } finally {}
  }
}
