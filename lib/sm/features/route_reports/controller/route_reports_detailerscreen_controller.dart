import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/Sm/repositorysm.dart';
import 'package:prabhusteels/Sm/features/route_reports/model/model_route_reports_detailedscreen.dart';

class Routereportoverviewdetailedscreencontrolller extends GetxController {
  late final _repository = SmRepository();
  RxString selectedMonth = ''.obs;
  RxString selectedYear = ''.obs;
  var dataModel = Modelsmroutereportdetails().obs;
  var filterValue = "2".obs;
  var appBArName = "".obs;
  var id = "";

  @override
  void onInit() {
    super.onInit();
    getArguments();
    getRouteReportDetails();
  }

  void getArguments() {
    debugPrint("calling");
    if (Get.arguments != null) {
      id = Get.arguments["id"];
      appBArName.value = Get.arguments["app_bar_name"];
      getRouteReportDetails();
    }
  }

  Future<void> getRouteReportDetails() async {
    try {
      final response = await _repository.getrouteReportsdetails(id: id);
      dataModel.value = response;
    } catch (e) {
      debugPrint("the error isHere$e");
    }
  }
}
