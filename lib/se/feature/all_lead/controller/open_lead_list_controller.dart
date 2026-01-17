import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/core/resources/repository.dart';
import 'package:prabhusteels/Se/feature/create_lead/model/model_leadlist.dart';

class OpenLeadListController extends GetxController {
  var filter = "Opened".obs;
  late final Repository _repository = Repository();
  RxList<Modelleadlist> leadList = <Modelleadlist>[].obs;
  List<Modelleadlist> allLeads = [];

  @override
 @override
  void onInit() {
    super.onInit();
    _getArguments();
  }

 @override
  void onReady() {
    super.onReady();
    getLeadList(null);
  }

  void _getArguments() {
    if (Get.arguments != null) {
      debugPrint("📦 Received arguments: ${Get.arguments}");
      filter.value = Get.arguments["type"] ?? "Opened";
      debugPrint("🔍 Filter set to: ${filter.value}");
    } else {
      debugPrint("⚠️ No arguments received — using default filter 'Opened'");
    }
  }

  Future<void> getLeadList(String? searchKey) async {
    try {
      final response = await _repository.getSearchOpen(
        searchkey: searchKey,
        status: filter.value,
      );
      leadList
        ..clear()
        ..assignAll(response);
    } catch (e) {
      debugPrint("❌ Error: $e");
    }
  }
}
