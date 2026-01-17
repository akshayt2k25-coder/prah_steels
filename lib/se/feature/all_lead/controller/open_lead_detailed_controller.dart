import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/Se/feature/all_lead/controller/open_lead_list_controller.dart';
import 'package:prabhusteels/Se/feature/all_lead/view/open_lead_list_screen.dart';
import 'package:prabhusteels/core/utils/app_dialogue.dart';
import 'package:prabhusteels/core/resources/repository.dart';
import 'package:prabhusteels/Se/feature/home/screens/home_screen.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_dealer.dart';
import 'package:prabhusteels/Se/feature/all_lead/model/model_lead_update.dart';
import 'package:prabhusteels/Se/feature/all_lead/model/model_view_lead.dart';
import 'package:prabhusteels/Se/feature/all_lead/view/won_lead_detailed_screen.dart';
import 'package:prabhusteels/Se/feature/all_lead/view/lost_lead_detailed_screen.dart';
import 'package:prabhusteels/Se/feature/all_lead/controller/lost_lead_controller.dart';
import 'package:prabhusteels/Se/feature/all_lead/controller/won_lead_controller.dart';

class OpenLeadDeatiledController extends GetxController {
  final Repository _repo = Repository();

  late final String selectedId;
  late final String selectedViewId;
  // String selectedId = "".obs;
  //String selectedViewId = "".obs;
  bool isPassed = false;
  var customerName = "".obs;
  var createdate = "".obs;

  var totaldealvolume = 0.0;
  var wonvolume = 0.0;
  var lostvolume = 0.0;

  var dealerList = <DealerModel>[].obs;
  final selectedImage = <String>[].obs;

  var typeOfVisitList = <String>[].obs;
  var constructionTypeList = <String>[].obs;
  var stageOfConstructionList = <String>[].obs;
  var leadSourcesList = <String>[].obs;
  var leadScoreList = <String>[].obs;
  var leadStatusList = <String>[].obs;

  var selectedConstructionType = Rxn<String>();
  var selectedTypeOfVisit = Rxn<String>();
  var selectedLeadScore = Rxn<String>();
  var selectedLeadSource = Rxn<String>();
  var selectedLeadStatus = Rxn<String>();
  var selectedStageOfConstruction = Rxn<String>();

  DealerModel dealerModel = DealerModel();
  var viewLead = Modelviewlead().obs;

  final constructionTypeOtherController = TextEditingController();
  final sourceNameController = TextEditingController();
  final currentDealVolume = TextEditingController();
  final followUpDateController = TextEditingController();
  final reasonForChangeController = TextEditingController();
  final dealerController = TextEditingController();

  final ScrollController scrollController = ScrollController();

  // void scrollToKey(GlobalKey key) async {
  //   final context = key.currentContext;
  //   if (context != null) {
  //     await Future.delayed(const Duration(milliseconds: 100));
  //     await Scrollable.ensureVisible(
  //       context,
  //       duration: const Duration(milliseconds: 400),
  //       alignment: 0.2,
  //       curve: Curves.easeInOut,
  //     );
  //   }
  // }

  @override
  void onInit() {
    _getArguments();
    _initializeDropdowns();
    if (!isPassed) getViewLead();
    // getViewLead();
    super.onInit();
  }

  @override
  void onClose() {
    constructionTypeOtherController.dispose();
    sourceNameController.dispose();
    currentDealVolume.dispose();
    followUpDateController.dispose();
    reasonForChangeController.dispose();
    dealerController.dispose();
    scrollController.dispose();
    super.onClose();
  }

  void _getArguments() {
    final args = Get.arguments;
    if (args == null) {
      debugPrint("❌ No arguments received");
      return;
    }

    selectedId = args["id"].toString();
    selectedViewId = args["viewId"].toString();
    customerName.value = args["name"] ?? "";

    debugPrint("✅ Open Lead ID: $selectedId");
    debugPrint('🆔 View lead id: $selectedViewId');

    createdate.value = args["date"] ?? "";
    isPassed = args["passed"] ?? false;
    viewLead.value = args["data"] ?? Modelviewlead();
  }

  Future<void> getViewLead() async {
    try {
      final r = await _repo.getViewLead(selectedId);
      viewLead(r);
      customerName(r.customerName ?? "");
      selectedTypeOfVisit(r.typeOfVisit ?? "");
      selectedConstructionType(r.constructionType ?? "");
      constructionTypeOtherController.text = r.constructiontypename ?? "";
      selectedStageOfConstruction(r.stageOfConstruction ?? "");
      selectedLeadScore(r.leadScore ?? "");
      selectedLeadSource(r.leadSource ?? "");
      dealerController.text = r.dealers?.name ?? "";
      totaldealvolume = r.totalDealVolume?.toDouble() ?? 0;
      wonvolume = r.wonVolume?.toDouble() ?? 0;
      lostvolume = r.lostV?.toDouble() ?? 0;
      currentDealVolume.text = r.currentDealVolume.toString();
      debugPrint('Total Deal volume      : $totaldealvolume');
      debugPrint('Won Volume        : $wonvolume');
      debugPrint('Lost Volume       : $lostvolume');
      debugPrint('Current Deal Vol. : ${currentDealVolume.value}');
      selectedLeadStatus(r.status ?? "Opened");
    } catch (e) {
      debugPrint(" Error: $e");
    }
  }

  void _initializeDropdowns() {
    getTypeofvisit();
    getConstructiontype();
    getStageOfConstruction();
    getLeadSource();
    getLeadScore();
    getLeadStatus();
  }

  Future<void> getTypeofvisit() async {
    try {
      typeOfVisitList.assignAll(await _repo.getTypeofvisit());
    } catch (e) {
      debugPrint("TypeOfVisit Error: $e");
    }
  }

  Future<void> getConstructiontype() async {
    try {
      constructionTypeList.assignAll(await _repo.getConstructiontype());
    } catch (e) {
      debugPrint("ConstructionType Error: $e");
    }
  }

  Future<void> getStageOfConstruction() async {
    try {
      stageOfConstructionList.assignAll(await _repo.getStageOfConstruction());
    } catch (e) {
      debugPrint("StageOfConstruction Error: $e");
    }
  }

  Future<void> getLeadSource() async {
    try {
      leadSourcesList.assignAll(await _repo.getLeadSource());
    } catch (e) {
      debugPrint("LeadSource Error: $e");
    }
  }

  Future<void> getLeadScore() async {
    try {
      leadScoreList.assignAll(await _repo.getLeadScore());
    } catch (e) {
      debugPrint("LeadScore Error: $e");
    }
  }

  Future<void> getLeadStatus() async {
    try {
      leadStatusList.assignAll(await _repo.getLeadStatus());
    } catch (e) {
      debugPrint("LeadStatus Error: $e");
    }
  }

  void selectTypeOfVisit(String? value) => selectedTypeOfVisit(value);
  void selectConstructionType(String? value) => selectedConstructionType(value);
  void selectLeadScore(String? value) => selectedLeadScore(value);
  void selectLeadSource(String? value) => selectedLeadSource(value);
  void selectLeadStatus(String? value) => selectedLeadStatus(value);
  void selectStageOfConstruction(String? value) =>
      selectedStageOfConstruction(value);

  void dealerSelection(DealerModel model) {
    dealerModel = model;
    dealerController.text = model.dealerName ?? "";
  }

  addImages(va) {
    selectedImage.value = va;
  }

  deleteSelectedImage(int index) {
    selectedImage.removeAt(index);
  }

  Future<void> updateLead() async {
    try {
      String? followDate;
      if (followUpDateController.text.isNotEmpty) {
        followDate = DateFormat("yyyy-MM-dd").format(
            DateFormat("dd/MM/yyyy").parse(followUpDateController.text));
      }
      final data = _buildUpdateModel(followDate);
      final res = await _repo.upDateLead(id: selectedId, model: data);
      AppDialog.showSnackBar(res.data1 ? "Updated ✅" : "Failed ❌", res.data2);
      if (res.data1) {
        if (Get.isRegistered<OpenLeadListController>()) {
          Get.delete<OpenLeadListController>(force: true);
        }
        Get.offNamed(OpenLeadListScreen.routeName);
      }
    } catch (e) {
      AppDialog.showSnackBar("Error", e.toString());
    }
  }

  ModelLeadUpdate _buildUpdateModel(String? followDate) {
    return ModelLeadUpdate(
      typeOfVisit: selectedTypeOfVisit.value,
      constructionType: selectedConstructionType.value,
      constructiontypename:
          selectedConstructionType.value?.toString().toLowerCase() ==
                  "other (specify)"
              ? constructionTypeOtherController.text
              : null,
      stageOfConstruction: selectedStageOfConstruction.value,
      leadScore: selectedLeadScore.value,
      leadSource: selectedLeadSource.value,
      sourceName: sourceNameController.text,
      dealerid: dealerModel.dealerId,
      totalDealVolume: (viewLead.value.totalDealVolume != null &&
              viewLead.value.totalDealVolume != 0)
          ? num.tryParse(viewLead.value.totalDealVolume.toString())
          : num.tryParse(currentDealVolume.value.text),
      totalQuantity: num.tryParse(currentDealVolume.text) ?? 0,
      status: selectedLeadStatus.value,
      followUpDate: followDate,
      followReason: reasonForChangeController.text,
    );
  }

  void continuePress() {
    // /// ✅ STEP 1: DROPDOWN FIELD VALIDATIONS WITH AUTO SCROLL
    // if (selectedTypeOfVisit.value == null) {
    //   scrollToKey(TypeofvisitKey);
    //   Get.snackbar("Required", "Please select Type of Visit");
    //   return;
    // }

    // if (selectedConstructionType.value == null) {
    //   scrollToKey(ConstructiontypeKey);
    //   Get.snackbar("Required", "Please select Construction Type");
    //   return;
    // }

    // if (selectedStageOfConstruction.value == null) {
    //   scrollToKey(StageofconstructionKey);
    //   Get.snackbar("Required", "Please select Stage of Construction");
    //   return;
    // }

    // if (selectedLeadScore.value == null) {
    //   scrollToKey(LeadScoreKey);
    //   Get.snackbar("Required", "Please select Lead Score");
    //   return;
    // }

    // if (selectedLeadSource.value == null) {
    //   scrollToKey(LeadSourceKey);
    //   Get.snackbar("Required", "Please select Lead Source");
    //   return;
    // }

    // if (formKey.currentState?.validate() == true) {
    /// ✅ STEP 2: TOTAL DEAL VOLUME VALIDATION
    final num totalDeal = num.tryParse(currentDealVolume.value.text) ?? 0;
    if (totalDeal <= 0) {
      Get.snackbar(
        "Error",
        "Total deal volume must be greater than zero",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.withOpacity(0.8),
        colorText: Colors.white,
        margin: const EdgeInsets.all(12),
        duration: const Duration(seconds: 2),
      );
      return; // ✅ STOP EXECUTION HERE
    }
    if (selectedLeadStatus.value == "Follow Up") {
      updateLead();
    } else if (selectedLeadStatus.value == "Won") {
      if (Get.isRegistered<WonLeadController>()) {
        Get.delete<WonLeadController>(force: true);
      }
      Get.toNamed(WonLeaddetailedScreen.routeName, arguments: {
        "isEdit": false,
        "id": selectedId,
        "name": customerName.value,
        "data": ModelLeadUpdate(
          typeOfVisit: selectedTypeOfVisit.value,
          constructionType: selectedConstructionType.value,
          constructiontypename:
              selectedConstructionType.value?.toString().toLowerCase() ==
                      "other (specify)"
                  ? constructionTypeOtherController.text
                  : null,
          stageOfConstruction: selectedStageOfConstruction.value,
          leadScore: selectedLeadScore.value,
          leadSource: selectedLeadSource.value,
          sourceName: sourceNameController.text,
          dealerid: dealerModel.dealerId,
          attachment: selectedImage,
          totalDealVolume: (viewLead.value.totalDealVolume != null &&
                  viewLead.value.totalDealVolume != 0)
              ? num.tryParse(viewLead.value.totalDealVolume.toString())
              : num.tryParse(currentDealVolume.value.text),
          curentdealvolume: num.tryParse(currentDealVolume.value.toString()),
          totalQuantity: num.tryParse(currentDealVolume.value.text),
          volume: num.tryParse(wonvolume.toString()),
          status: selectedLeadStatus.value,
        ),
      });
    } else if (selectedLeadStatus.value == "Lost") {
      if (Get.isRegistered<LeadLostController>()) {
        Get.delete<LeadLostController>(force: true);
      }
      Get.toNamed(LostLeaddetailedScreen.routeName, arguments: {
        "isEdit": false,
        "id": selectedId,
        "name": customerName.value,
        "data": ModelLeadUpdate(
          typeOfVisit: selectedTypeOfVisit.value,
          constructionType: selectedConstructionType.value,
          constructiontypename:
              selectedConstructionType.value?.toString().toLowerCase() ==
                      "other (specify)"
                  ? constructionTypeOtherController.text
                  : null,
          stageOfConstruction: selectedStageOfConstruction.value,
          leadScore: selectedLeadScore.value,
          leadSource: selectedLeadSource.value,
          sourceName: sourceNameController.text,
          dealerid: dealerModel.dealerId,
          totalDealVolume: (viewLead.value.totalDealVolume != null &&
                  viewLead.value.totalDealVolume != 0)
              ? num.tryParse(viewLead.value.totalDealVolume.toString())
              : num.tryParse(currentDealVolume.value.text),
          curentdealvolume: num.tryParse(currentDealVolume.value.text),
          totalQuantity: num.tryParse(currentDealVolume.value.text),
          status: selectedLeadStatus.value,
        ),
      });
    } else {
      Get.offNamed(LostLeaddetailedScreen.routeName, arguments: {
        "isEdit": false,
        "id": selectedId,
        "name": customerName.value,
        "data": ModelLeadUpdate(
          typeOfVisit: selectedTypeOfVisit.value,
          constructionType: selectedConstructionType.value,
          constructiontypename:
              selectedConstructionType.value?.toString().toLowerCase() ==
                      "other (specify)"
                  ? constructionTypeOtherController.text.toLowerCase()
                  : null,
          stageOfConstruction: selectedStageOfConstruction.value,
          leadScore: selectedLeadScore.value,
          leadSource: selectedLeadSource.value,
          sourceName: sourceNameController.text,
          dealerid: dealerModel.dealerId,
          totalDealVolume: (viewLead.value.totalDealVolume != null &&
                  viewLead.value.totalDealVolume != 0)
              ? num.tryParse(viewLead.value.totalDealVolume.toString())
              : num.tryParse(currentDealVolume.value.text),
          totalQuantity: num.tryParse(currentDealVolume.value.text),
          status: selectedLeadStatus.value,
        ),
      });
    }
  }
  //}
}
