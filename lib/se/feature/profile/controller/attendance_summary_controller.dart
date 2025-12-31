import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/Se/feature/profile/controller/attendancesummary_sfgrid_controller.dart';
import 'package:prabhusteels/core/resources/repository.dart';
import 'package:prabhusteels/Se/feature/profile/model/model_getattendancesummary.dart';

class AttendanceSummaryController extends GetxController {
  final Repository _repository = Repository();

  final TextEditingController fromDateController = TextEditingController();
  final TextEditingController toDateController = TextEditingController();

  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;
  final RxList<ModelGetAttendanceSummary> attendanceSummaryList =
      <ModelGetAttendanceSummary>[].obs;
  AttendanceSummarySfGrid? sfdata;

  @override
  void onInit() async {
    super.onInit();
    _initializeDefaultDates();
    await getAttendanceSummary();
  }

  void _initializeDefaultDates() {
    final now = DateTime.now();
    final firstDayOfMonth = DateTime(now.year, now.month, 1);
    final dateFormat = DateFormat('dd/MM/yyyy');

    if (fromDateController.text.isEmpty) {
      fromDateController.text = dateFormat.format(firstDayOfMonth);
    }
    if (toDateController.text.isEmpty) {
      toDateController.text = dateFormat.format(now);
    }
  }

  Future<void> getAttendanceSummary() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final response = await _repository.getattendancesummary(
        fromDate: fromDateController.text,
        toDate: toDateController.text,
      );

      attendanceSummaryList.assignAll(response);
      sfdata = AttendanceSummarySfGrid(dataitems: attendanceSummaryList);
    } catch (e) {
      errorMessage.value = e.toString();
      debugPrint("❌ Error fetching attendance summary: $e");
    } finally {
      isLoading.value = false;
    }
  }

  void updateFromDate(DateTime date) async {
    fromDateController.text = DateFormat('dd/MM/yyyy').format(date);
      await getAttendanceSummary();
  }

  void updateToDate(DateTime date) async {
    toDateController.text = DateFormat('dd/MM/yyyy').format(date);
    await   getAttendanceSummary();
  }
}
