import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/core/resources/repository.dart';
import 'package:prabhusteels/Se/feature/activity/model/activity_model.dart';

class ActivityController extends GetxController {
  final Repository _repository = Repository();

  RxList<Activity> activityList = <Activity>[].obs;
  RxBool isLoading = false.obs;
  RxString errorMessage = ''.obs;

  String leadRowDataFetched = '';

  @override
  void onInit() {
    super.onInit();
    getActivityList("");
  }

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

}
