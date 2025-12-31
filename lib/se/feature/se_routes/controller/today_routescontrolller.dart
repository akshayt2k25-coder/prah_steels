import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/core/resources/repository.dart';
import 'package:prabhusteels/core/utils/app_dialogue.dart';
import 'package:prabhusteels/Se/feature/se_routes/model/model_todayrouteschedule.dart';

class TodayRoutescontrolller extends GetxController {
  late final _repository = Repository();
  String todayroutesdata = '';
  var filter = "all".obs;
  var customersList = <Customers>[].obs;
  var todayroutesschedule = Modeltodayrouteschedule().obs;
  @override
  void onInit() {
    _getArguments();
    getTodayroutesrouteschedule();
    super.onInit();
  }

  void _getArguments() {
    if (Get.arguments != null) {
      filter.value = Get.arguments["route_id"];
    }
  }

  Future<void> getTodayroutesrouteschedule() async {
    try {
      debugPrint("📍 Fetching today routes");
      final response = await _repository.Todayrouteschedule();
      debugPrint(response.toString());
      todayroutesschedule.value = response;

      customersList.assignAll(
        response.customers
                ?.where((customer) => customer.scheduled == true)
                .toList() ??
            [],
      );
      customersList.refresh();
    } catch (e) {
      debugPrint("❌ Route fetch error: $e");
    }
  }

  Future<void> changeroutestatus(
      {required int customerId, required String status}) async {
    try {
      final response = await _repository.changeroutestatus(
          customerId: customerId, status: status);
      if (response.data1) {
        AppDialog.showSnackBar('Success', response.data2);
        getTodayroutesrouteschedule();
      } else {
        AppDialog.showSnackBar('Error', "Week already resheduled");
      }
    } catch (e) {
      AppDialog.showSnackBar('Error', "Failed");
    }
  }
}
