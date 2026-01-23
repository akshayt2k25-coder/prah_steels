import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/core/resources/repository.dart';
import 'package:prabhusteels/core/utils/app_dialogue.dart';
import 'package:prabhusteels/Se/feature/dealer_visit/model/model_brand.dart';
import 'package:prabhusteels/Se/feature/all_lead/model/model_view_lead.dart';
import 'package:prabhusteels/Se/feature/all_lead/model/model_lead_update.dart';
import 'package:prabhusteels/Se/feature/dealer_visit/model/competitor_model.dart';
import 'package:prabhusteels/Se/feature/all_lead/controller/lost_lead_list_controller.dart';
import 'package:prabhusteels/Se/feature/all_lead/view/lost_lead_list_screen.dart';
import 'package:prabhusteels/Se/feature/all_lead/view/lost_lead_detailed_preview_screen.dart';

class LeadLostController extends GetxController {
  final Repository _repository = Repository();

  late final String selectedId;
  var customerName = ''.obs;
  var isEdit = false.obs;
  var isBusy = false.obs;

  var consumerMeetConducted = ''.obs;
  var ringTestConducted = ''.obs;
  var furtherRequirement = ''.obs;

  var totalDealVolume = ''.obs;
  var currentDealVolume = 0.0.obs;

  var showConsumerMeetError = false.obs;
  var showRingTestError = false.obs;
  var showFurtherRequirementError = false.obs;

  final formKey = GlobalKey<FormState>();

  var brand = Rxn<ModelBrand>();
  var brandList = <ModelBrand>[].obs;

  var selectedCompetitor = Rxn<CompetitorModel>();
  var competitorList = <CompetitorModel>[].obs;

  final lostVolumeController = TextEditingController();
  final reasonController = TextEditingController();
  final previousQuantityController = TextEditingController();
  final otherBrandController = TextEditingController();
  final otherCompetitorController = TextEditingController();
  final furtherVolumeController = TextEditingController();

  var viewlead = Modelviewlead().obs;
  var leadUpdate = ModelLeadUpdate().obs;

  @override
  void onInit() {
    _readArguments();
    _loadInitialData();
    super.onInit();
  }

  @override
  void onClose() {
    lostVolumeController.dispose();
    reasonController.dispose();
    previousQuantityController.dispose();
    otherBrandController.dispose();
    otherCompetitorController.dispose();
    furtherVolumeController.dispose();
    super.onClose();
  }

  void _readArguments() {
    final args = Get.arguments;

    if (args == null) {
      debugPrint('❌ LeadLostController: No arguments received');
      return;
    }

    selectedId = args['id'] ?? '';
    customerName.value = args['name'] ?? '';
    isEdit.value = args['isEdit'] ?? false;
    if (Get.arguments.containsKey("data") && Get.arguments["data"] != null) {
      leadUpdate.value = Get.arguments["data"];
    } else {
      leadUpdate.value = ModelLeadUpdate();
    }
    debugPrint(" 🆔 lost lead id : $selectedId");
  }

  void _loadInitialData() {
    getBrand();
    getCompetitor();

    if (selectedId.isNotEmpty) {
      getViewLead();
    }
  }

  Future<void> getViewLead() async {
    try {
      debugPrint('🔍 Fetching Lead → ID: ${selectedId}');
      final response = await _repository.getViewLead(selectedId);

      viewlead.value = response;

      final updateQty =
          num.tryParse(leadUpdate.value.totalDealVolume.toString()) ?? 0;

      totalDealVolume.value = updateQty.toString();
      currentDealVolume.value = response.currentDealVolume?.toDouble() ?? 0;

      debugPrint(' Lead Loaded → ${response.customerName}');
    } catch (e) {
      debugPrint(' getViewLead Error → $e');
    }
  }

  Future<void> getBrand() async {
    try {
      brandList.assignAll(await _repository.getbrand());
      debugPrint(' Brands Loaded: ${brandList.length}');
    } catch (e) {
      debugPrint(' Brand Error → $e');
    }
  }

  Future<void> getCompetitor() async {
    try {
      competitorList.assignAll(await _repository.getCompetitor());
      debugPrint('✅ Competitors Loaded: ${competitorList.length}');
    } catch (e) {
      debugPrint('❌ Competitor Error → $e');
    }
  }

  void selectBrand(ModelBrand value) => brand.value = value;
  void selectCompetitor(CompetitorModel value) =>
      selectedCompetitor.value = value;

  Future<void> upDateLead() async {
    try {
      if (!isBusy.value) {
        isBusy(true);
        final response = await _repository.upDateLead(
          id: selectedId,
          model: leadUpdate.value.copyWith(
            totalDealVolume: num.tryParse(totalDealVolume.value),
            lostDetails: LostDetails(
              lostVolume: num.tryParse(lostVolumeController.text),
              lostToCompetitor: selectedCompetitor.value?.name,
              otherCompetitor: otherCompetitorController.text,
              reasonForLost: reasonController.text,
            ),
            previousBrand: brand.value?.name,
            brandName: otherBrandController.text,
            previousBrandQuantity:
                num.tryParse(previousQuantityController.text),
            customerMeet: consumerMeetConducted.value,
            ringTest: ringTestConducted.value,
            furtherRequirement: furtherRequirement.value,
            furtherVolume: num.tryParse(furtherVolumeController.text),
          ),
        );

        if (response.data1) {
          AppDialog.showSnackBar('Success', response.data2);

          if (Get.isRegistered<LostLeadsListController>()) {
            Get.delete<LostLeadsListController>(force: true);
          }
          Get.toNamed(LostLeadListScreen.routeName,
              arguments: {"type": "Lost"});
        } else {
          AppDialog.showSnackBar('error', response.data2);
        }
      }
    } catch (e) {
      AppDialog.showSnackBar('Success', e.toString());
    } finally {
      isBusy(false);
    }
  }

  void continuePress() {
    if (formKey.currentState?.validate() == true) {
      upDateLead();
    }
  }

  gotoPreview() {
    if (formKey.currentState?.validate() == true) {
      Get.toNamed(LostLeaddetailedPreviewScreen.routeName, arguments: {});
    }
  }

  bool validateLostForm() {
    bool isValid = true;
    if (consumerMeetConducted.value.isEmpty) {
      showConsumerMeetError.value = true;
      isValid = false;
    } else {
      showConsumerMeetError.value = false;
    }

    if (ringTestConducted.value.isEmpty) {
      showRingTestError.value = true;
      isValid = false;
    } else {
      showRingTestError.value = false;
    }

    if (furtherRequirement.value.isEmpty) {
      showFurtherRequirementError.value = true;
      isValid = false;
    } else {
      showFurtherRequirementError.value = false;
    }

    // Validate further volume if needed
    if (furtherRequirement.value == "Yes" &&
        (furtherVolumeController.value.text.isEmpty ||
            double.tryParse(furtherVolumeController.value.text) == null)) {
      isValid = false;
    }

    if (!formKey.currentState!.validate()) {
      isValid = false;
    }

    return isValid;
  }
}
