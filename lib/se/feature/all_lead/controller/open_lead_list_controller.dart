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
  void onReady() {
    super.onReady();
    debugPrint("🏁 AllLeadsController initialized");
    _getArguments();
    getLeadList(null);
  }

  @override
  void onClose() {
    debugPrint("🧹 OpenLeadListController disposed");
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
      final response = await _repository.getSearchOpen(
        searchkey: searchKey,
        status: filter.value,
      );
      leadList
        ..clear()
        ..assignAll(response); // ✅ clean refresh
      //  leadList.assignAll(response); // ✅ fixes ID mismatch
    } catch (e) {
      debugPrint("❌ Error: $e");
    }
  }

  // Future<void> getLeadList(String? searchKey) async {
  //   try {
  //     debugPrint("🚀 Fetching Leads | Filter: ${filter.value}");

  //     var response = await _repository.getSearchOpen(
  //       searchkey: searchKey,
  //       status: filter.value,
  //     );

  //     leadList.value = response;
  //     debugPrint("✅ Leads fetched: ${response.length}");
  //   } catch (e, s) {
  //     debugPrint("❌ Error: $e");
  //     debugPrint("$s");
  //   }
  // }
}
