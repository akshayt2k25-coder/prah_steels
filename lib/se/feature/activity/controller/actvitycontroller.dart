import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/core/resources/repository.dart';
import 'package:prabhusteels/Se/feature/activity/model/activity_model.dart';

class ActivityController extends GetxController {
  final Repository _repository = Repository();

  /// Reactive state variables
  RxList<Activity> activityList = <Activity>[].obs;
  RxBool isLoading = false.obs;
  RxString errorMessage = ''.obs;

  //Modelleadlist? selectedLead;
  String leadRowDataFetched = '';

  @override
  void onInit() {
    super.onInit();
    getActivityList("");
  }

  /// Fetch activity list from repository
  Future<void> getActivityList(String? searchey) async {
    try {
      isLoading.value = true;
      debugPrint("Fetching activity list...");

      final response = await _repository.listActivity(searchey);

      activityList.assignAll(response);
      debugPrint("✅ Activity list fetched: ${activityList.length} items");
    } catch (e) {
      errorMessage.value = "Error fetching activity list: $e";
      debugPrint("❌ $e");
    } finally {
      isLoading.value = false;
    }
  }

  // // /// Optional: Select a lead and perform additional logic
  // void selectLead(Modelleadlist lead) {
  //   selectedLead = lead;
  //   leadRowDataFetched = lead.toString();
  //   update(); // call if using GetBuilder
  // }

  // /// Optional: Refresh list manually
  // Future<void> refreshActivityList() async {
  //   await getActivityList();
  // }
}
