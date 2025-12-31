import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/core/resources/repository.dart';
import 'package:prabhusteels/core/utils/app_dialogue.dart';
import 'package:prabhusteels/Se/feature/home/screens/home_screen.dart';
import 'package:prabhusteels/Se/feature/dealer_visit/model/model_brand.dart';
import 'package:prabhusteels/Se/feature/all_lead/model/model_view_lead.dart';
import 'package:prabhusteels/Se/feature/all_lead/model/model_lead_update.dart';
import 'package:prabhusteels/Se/feature/dealer_visit/model/competitor_model.dart';
import 'package:prabhusteels/Se/feature/all_lead/controller/open_lead_list_controller.dart';
import 'package:prabhusteels/Se/feature/all_lead/view/lost_lead_detailed_preview_screen.dart';

class LeadLostController extends GetxController {
  final _repository = Repository();

  var selectedid = '';
  var customerName = ''.obs;
  var isEdit = false.obs;
  var consumerMeetConducted = ''.obs;
  var ringTestConducted = ''.obs;
  var furtherRequirement = ''.obs;
  var totalvolume = ''.obs;
  var currentDealVolume = 0.0.obs;

  var showConsumerMeetError = false.obs;
  var showRingTestError = false.obs;
  var showFurtherRequirementError = false.obs;

  final formKey = GlobalKey<FormState>();

  var brand = Rxn<ModelBrand>();
  var brandList = <ModelBrand>[].obs;
  var selectdCompetitor = Rxn<CompetitorModel>();
  var CompetitorList = <CompetitorModel>[].obs;

  final lostVolume = TextEditingController().obs;
  final reason = TextEditingController().obs;
  final previousQuantity = TextEditingController().obs;
  final otherBrand = TextEditingController().obs;
  final otherCompetitor = TextEditingController().obs;
  final furtherVolume = TextEditingController().obs;

  var viewlead = Modelviewlead().obs;
  var leadupdate = ModelLeadUpdate().obs;

  @override
  void onInit() {
    _getArguments();
    getBrand();
    getCompetitor();
    getViewLead();
    super.onInit();
  }

  void _getArguments() {
    if (Get.arguments != null) {
      isEdit.value = Get.arguments["isEdit"] ?? false;
      selectedid = Get.arguments["id"] ?? "";
      customerName.value = Get.arguments["name"] ?? "";
      debugPrint("selected id : $selectedid");
      if (Get.arguments.containsKey("data") && Get.arguments["data"] != null) {
        leadupdate.value = Get.arguments["data"];
      } else {
        leadupdate.value = ModelLeadUpdate();
      }
    }
  }

  bool validateLostForm() {
    bool isValid = true;

    // Checkbox validations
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
        (furtherVolume.value.text.isEmpty ||
            double.tryParse(furtherVolume.value.text) == null)) {
      isValid = false;
    }

    if (!formKey.currentState!.validate()) {
      isValid = false;
    }

    return isValid;
  }

  void getViewLead() async {
    try {
      debugPrint("calling Lead view");
      var response = await _repository.getViewLead(selectedid);
      viewlead.value = response;
      final updateQty =
          num.tryParse(leadupdate.value.totalVolume.toString()) ?? 0;
      totalvolume.value = (updateQty).toString();
      final totalDealVolumeCal = viewlead.value.totalVolume ?? 0;
      final wonVolumeCal = viewlead.value.wonVolume ?? 0;
      final lostVolumeCal = viewlead.value.lostV ?? 0;
      // Save to observable
      currentDealVolume.value =
          (totalDealVolumeCal - (wonVolumeCal + lostVolumeCal)).toDouble();
      debugPrint("view lead response: $viewlead");
    } catch (e) {
      debugPrint("The error is here: $e");
    }
  }

  void getBrand({String? searchkey}) async {
    try {
      var response = await _repository.getbrand();
      brandList.value = response;
    } catch (_) {
      debugPrint(_.toString());
    } finally {}
  }

  void getCompetitor({String? searchkey}) async {
    try {
      var response = await _repository.getCompetitor();
      CompetitorList.value = response;
    } catch (_) {
      debugPrint(_.toString());
    } finally {}
  }

  BrandSelection(ModelBrand va) {
    brand.value = va;
  }

  competitorSelection(CompetitorModel va) {
    selectdCompetitor.value = va;
  }

  Future<void> upDateLead() async {
    debugPrint("selected lost id : $selectedid");
    try {
      final response = await _repository.upDateLead(
        id: selectedid,
        model: leadupdate.value.copyWith(
          lostDetails: LostDetails(
              lostVolume: num.tryParse(lostVolume.value.text),
              lostToCompetitor: selectdCompetitor.value?.name,
              otherCompetitor: otherCompetitor.value.text,
              reasonForLost: reason.value.text),
          previousBrand: brand.value?.name,
          brandName: otherBrand.value.text,
          previousBrandQuantity: num.tryParse(previousQuantity.value.text),
          customerMeet: consumerMeetConducted.value,
          ringTest: ringTestConducted.value,
          furtherRequirement: furtherRequirement.value,
          furtherVolume: num.tryParse(furtherVolume.value.text),
          totalVolume: num.tryParse(totalvolume.value.toLowerCase()),
        ),
      );
      if (response.data1) {
        AppDialog.showSnackBar('Success', response.data2);
        if (Get.isRegistered<OpenLeadListController>()) {
          Get.delete<OpenLeadListController>();
        }
        if (Get.isRegistered<LeadLostController>()) {
          Get.delete<LeadLostController>();
        }
        Get.toNamed(HomeScreen.routeName, arguments: {"type": "Lost"});
      } else {
        AppDialog.showSnackBar('error', response.data2);
      }
    } catch (e) {
      AppDialog.showSnackBar('Success', e.toString());
    }
  }

  void continuePress() {
    if (formKey.currentState?.validate() == true) {
      upDateLead();
    }
  }

  gotoPreview() {
    if (formKey.currentState?.validate() == true) {
      Get.toNamed(LostLeaddetailedPreviewScreen.routeName, arguments: {
        // "data":leadupdate.value
      });
    }
  }
}
