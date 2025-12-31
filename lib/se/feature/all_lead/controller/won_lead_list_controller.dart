import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/core/resources/repository.dart';
import 'package:prabhusteels/Se/feature/create_lead/model/model_leadlist.dart';

class WonLeadListController extends GetxController {
  var filter = "Opened".obs;
  late final Repository _repository = Repository();
  RxList<Modelleadlist> leadList = <Modelleadlist>[].obs;
  List<Modelleadlist> allLeads = [];

  @override
  void onReady() {
    super.onReady();
    debugPrint("🏁 WonLeadListController ready");
    _getArguments();
    getLeadList(null);
  }

  @override
  void onClose() {
    debugPrint("🧹 WonLeadListController disposed");
    Get.delete<WonLeadListController>();
    super.onClose();
  }

  void _getArguments() {
    if (Get.arguments != null) {
      debugPrint("calling the argument");
      filter.value = Get.arguments["type"] ?? "Opened";
      debugPrint("after filter${filter.value}");
    }
  }

  Future<void> getLeadList(String? searchKey) async {
    try {
      debugPrint(
          "🚀 Fetching leads | Filter: ${filter.value} | Search: $searchKey");
      var response = await _repository.getSearchWon(
        searchkey: searchKey,
        status: filter.value,
      );

      if (response.isEmpty) {
        debugPrint("⚠️ No leads found for ${filter.value}");
      } else {
        debugPrint("✅ Leads fetched: ${response.length}");
      }
      leadList.clear();
      leadList.refresh();
      leadList.value = response;
    } catch (e, stackTrace) {
      debugPrint("❌ Error while fetching leads: $e");
      debugPrint("📄 Stack trace: $stackTrace");
    }
  }
}
