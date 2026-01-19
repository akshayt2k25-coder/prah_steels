import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/core/resources/repository.dart';
import 'package:prabhusteels/core/utils/app_dialogue.dart';
import 'package:prabhusteels/Se/feature/all_lead/model/model_view_lead.dart';
import 'package:prabhusteels/Se/feature/all_lead/model/model_lead_update.dart';
import 'package:prabhusteels/Se/feature/all_lead/controller/won_lead_list_controller.dart';
import 'package:prabhusteels/Se/feature/all_lead/view/won_lead_list_screen.dart';
import 'package:prabhusteels/Se/feature/all_lead/controller/open_lead_list_controller.dart';
import 'package:prabhusteels/Se/feature/all_lead/controller/open_lead_detailed_controller.dart';

class WonLeadDetailedPreviewController extends GetxController {
  final Repository _repository = Repository();

  final isEdit = false.obs;
  final status = 'Won'.obs;
  final customerName = ''.obs;

  var viewlead = Modelviewlead().obs;
  final leadUpdate = ModelLeadUpdate().obs;
  late final String selectedId;

  @override
  void onInit() {
    _getArguments();
    super.onInit();
  }

  void onClose() {
    debugPrint('🧹 WonLeadDetailedPreviewController disposed');

    if (Get.isRegistered<OpenLeadListController>()) {
      Get.delete<OpenLeadListController>();
    }

    if (Get.isRegistered<OpenLeadDeatiledController>()) {
      Get.delete<OpenLeadDeatiledController>();
    }

    super.onClose();
  }

  void _getArguments() {
    debugPrint('📥 Fetching navigation arguments');

    final args = Get.arguments;

    if (args == null) {
      debugPrint('⚠️ No arguments received');
      return;
    }

    isEdit.value = args['isEdit'] ?? false;
    selectedId = args['id'] ?? '';
    customerName.value = args['name'] ?? '';

    if (args.containsKey('data') && args['data'] != null) {
      leadUpdate.value = args['data'];
      debugPrint('✅ Lead data loaded from arguments');
    } else {
      leadUpdate.value = ModelLeadUpdate();
      debugPrint(' No lead data found, using empty model');
    }

    debugPrint('🆔 Lead ID: $selectedId');
    debugPrint(' Customer: ${customerName.value}');
    debugPrint(' Edit Mode: ${isEdit.value}');
  }

  Future<void> submit() async {
    debugPrint('📤 Submitting WON lead');
    debugPrint('🆔 Lead ID: $selectedId');

    try {
      final response = await _repository.upDateLead(
        id: selectedId,
        model: leadUpdate.value,
      );

      if (response.data1) {
        debugPrint('✅ Lead updated successfully');
        AppDialog.showSnackBar('Success', response.data2);

        if (Get.isRegistered<WonLeadListController>()) {
          Get.delete<WonLeadListController>();
        }
        Get.offAllNamed(
          WonLeadListScreen.routeName,
          arguments: {'type': 'Won'},
        );
      } else {
        debugPrint('❌ Lead update failed: ${response.data2}');
        AppDialog.showSnackBar('Error', response.data2);
      }
    } catch (e, stackTrace) {
      debugPrint('🔥 Exception while submitting lead');
      debugPrint(e.toString());
      debugPrint(stackTrace.toString());

      AppDialog.showSnackBar('Error', 'Something went wrong');
    }
  }
}
