import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/core/resources/repository.dart';
import 'package:prabhusteels/Se/feature/create_lead/model/model_leadlist.dart';

class LostLeadsListController extends GetxController {
  var filter = "Opened".obs;
  late final Repository _repository = Repository();
  RxList<Modelleadlist> leadList = <Modelleadlist>[].obs;
  List<Modelleadlist> allLeads = [];

  @override
  void onReady() {
    super.onReady();
    debugPrint("🏁 LostLeadsController initialized");
    _getArguments();
    getLeadList(null);
  }

  @override
  void onClose() {
    debugPrint("🧹 LostLeadsController disposed");
    Get.delete<LostLeadsListController>();
    super.onClose();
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
      debugPrint(
          "🚀 Fetching Lost Leads | Filter: ${filter.value} | Search: $searchKey");

      var response = await _repository.getSearcLost(
        searchkey: searchKey,
        status: filter.value,
      );

      if (response.isEmpty) {
        debugPrint("⚠️ No lost leads found for filter '${filter.value}'");
      } else {
        leadList.clear();
        leadList.refresh();
        leadList.value = response;
        debugPrint("✅ Lost leads fetched successfully: ${response.length}");
      }
    } catch (e, stackTrace) {
      debugPrint("❌ Error fetching lost leads: $e");
      debugPrint("📄 StackTrace: $stackTrace");
    }
  }
}
