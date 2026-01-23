import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/Dsm/repositorydsm.dart';
import 'package:prabhusteels/Se/feature/target_achievement/model/model_target_achievement.dart';
import 'package:prabhusteels/Dsm/feature/se_lead_summary/model/model_dsm_selead_summary_for_individual.dart';

class Rsmseleadoverviewforindividualcontrolller extends GetxController {
  late final _repository = DsmRepository();
  String selecetdId = "";
  var filter = "Opened".obs;
  var appBarNAme = "".obs;
  var amount = "".obs;
  String selectedProductId = "";
  RxString selectedMonth = ''.obs;
  RxString selectedYear = ''.obs;
  RxList<Lead> leadList = <Lead>[].obs;
  var targetachievement = Rxn<ModelTargetAchievement>();
  var Modeldsmseleadreportforindividualreport =
      Modeldsmseleadreportforindividual().obs;

  @override
  void onInit() {
    super.onInit();
    _getArguments();
    getLeadIndividual();
  }

  void _getArguments() {
    debugPrint("calling");
    if (Get.arguments != null) {
      selecetdId = Get.arguments["id"];
      appBarNAme.value = Get.arguments["app_bar_name"];
      selectedMonth.value = Get.arguments["selected_month"] ?? "";
      selectedYear.value = Get.arguments["selected_year"] ?? "";
      selectedProductId = Get.arguments["productid"];
    }
  }

  selectMonthFunc(String month) {
    selectedMonth.value = month;
    getLeadIndividual();
  }

  selectYearFunc(String year) {
    selectedYear.value = year;
    getLeadIndividual();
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

  Future<void> getLeadIndividual() async {
    try {
      String monthCount = getMonthNumber(selectedMonth.value);
      final response = await _repository.getLeadIndividual(
          month: monthCount,
          year: selectedYear.value,
          selectedId: selecetdId,
          productId: selectedProductId);
      Modeldsmseleadreportforindividualreport.value = response;
      debugPrint("Response: ${response}");
      leadList.value = response.leads ?? [];
      filterLeadsByStatus(filter.value);
    } catch (e) {
      debugPrint("the error message :$e");
    }
  }

  slecteFilter(String key) {
    filter.value = key;
    filterLeadsByStatus(filter.value);
  }

  filterLeadsByStatus(String status) {
    debugPrint("status :$status");

    leadList.value =
        Modeldsmseleadreportforindividualreport.value.leads?.where((lead) {
              if (status == "Opened") {
                debugPrint("Lead status: ${lead.status}");
                return lead.status == "Opened" || lead.status == "Follow Up";
              } else {
                return lead.status?.toLowerCase() == status.toLowerCase();
              }
            }).toList() ??
            [];

    leadList.refresh();
  }
}
