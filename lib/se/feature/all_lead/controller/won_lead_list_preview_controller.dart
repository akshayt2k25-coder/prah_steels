import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/Se/feature/all_lead/model/model_lead_update.dart';
import 'package:prabhusteels/core/resources/repository.dart';
import 'package:prabhusteels/Se/feature/all_lead/model/model_view_lead.dart';

class WonLeadListPreviewController extends GetxController {
  final Repository _repository = Repository();
  String selectedId = "";
  var customerName = "".obs;
  var currentDealVolume = 0.0.obs;
  var viewLead = Modelviewlead().obs;
  var PreviewLead = ModelLeadUpdate().obs;
  @override
  void onInit() {
    super.onInit();
    debugPrint("🏁 LeadWonPreviewController initialized");
    _getArguments();
  }

  @override
  void onClose() {
    debugPrint("🧹 LeadWonPreviewController disposed");
    super.onClose();
  }

  void _getArguments() {
    final args = Get.arguments;
    if (args != null) {
      selectedId = args["id"]?.toString() ?? "0";
      // is = args["is_edit"]??false;
      customerName.value = args["name"]?.toString() ?? "";
      if (args["data"] != null && args["data"] is ModelLeadUpdate) {
        PreviewLead.value = args["data"] as ModelLeadUpdate;
      } else {
        PreviewLead.value = ModelLeadUpdate();
      }
      debugPrint("📦 PreviewLead: ${PreviewLead.value.toJson()}");

      debugPrint("📦 Received arguments: $args");
      debugPrint(
          "🔍 Selected Lead ID: $selectedId | Customer: ${customerName.value}");

      getViewLead();
    } else {
      debugPrint("⚠️ No arguments found — cannot fetch lead preview.");
    }
  }

  Future<void> getViewLead() async {
    if (selectedId.isEmpty || selectedId == "0") {
      debugPrint("⚠️ Invalid Lead ID. Skipping API call.");
      return;
    }

    try {
      debugPrint("🚀 Fetching lead details for ID: $selectedId");

      final response = await _repository.getViewLead(selectedId);

      if (response == null) {
        debugPrint("⚠️ No response received from getViewLead()");
        return;
      }

      viewLead.value = response;

      debugPrint("✅ Lead data loaded successfully for ${customerName.value}");
      debugPrint("🧾 Lead details: ${viewLead.value}");

      // final total = (viewLead.value.totalDealVolume ?? 0).toDouble();
      // final won = (viewLead.value.wonVolume ?? 0).toDouble();
      // final lost = (viewLead.value.lostV ?? 0).toDouble();
      //currentDealVolume.value = total - (won + lost);
     currentDealVolume.value = viewLead.value.currentDealVolume?.toDouble() ?? 0;
      // debugPrint(
      //     "📊 Total: $total | Won: $won | Lost: $lost | Current: ${currentDealVolume.value}");
    } catch (e, stackTrace) {
      debugPrint("❌ Error fetching lead details: $e");
      debugPrint("📄 StackTrace: $stackTrace");
    }
  }
}
