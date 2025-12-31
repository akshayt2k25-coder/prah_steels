import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/core/resources/repository.dart';
import 'package:prabhusteels/core/utils/app_dialogue.dart';
import 'package:prabhusteels/Se/feature/se_routes/model/modal_todayroutes.dart';
import 'package:prabhusteels/common_features/splash/controller/profile_controller.dart';

class AssignedRoutesController extends GetxController {
  late final _repository = Repository();
  var isBusy = false.obs;
  RxList<Modeltodayroutelist> todayroutesList = <Modeltodayroutelist>[].obs;
  late final _controller = Get.find<ProfileController>();

  @override
  void onInit() {
    super.onInit();
    getTodayrouteslist();
  }

  getTodayrouteslist() async {
    try {
      debugPrint("calling routes");
      var response = await _repository.Todayroutesget();
      debugPrint(response.toString());
      todayroutesList.value = response;
      debugPrint("calling today routes${todayroutesList.toString()}");
    } catch (_) {
    } finally {}
  }

  Future<void> routeReshedule() async {
    try {
      if (!isBusy.value) {
        isBusy.value = true;
        final response = await _repository.postRoute(
            todayroutes: todayroutesList.value,
            employeeId: _controller.user.value.id ?? 0);
        if (response.data1) {
          isBusy.value = false;
          AppDialog.showToast(response.data2);
        } else {
          AppDialog.showSnackBar('Failed', "Week already resheduled");
          isBusy.value = false;
        }
      }
    } catch (e) {
      isBusy.value = false;
      AppDialog.showSnackBar('Failed', "Week already resheduled");
    }
  }

  void updateAssignedDay(int index, String selectedDay) {
    int selectedDayIndex = _getDayIndex(
        selectedDay); // Convert day name to index (Monday = 1, ..., Sunday = 7)
    DateTime nextDate = _getNextDate(selectedDayIndex);
    int? existingIndex = todayroutesList.indexWhere(
      (route) => route.day == selectedDay,
    );
    if (existingIndex != -1 && existingIndex != index) {
      var location = todayroutesList[index].locations;
      var cusomer = todayroutesList[index].customers;
      var assignRouteId = todayroutesList[index].assignedRouteId;
      todayroutesList[index] = todayroutesList[index].copyWith(
          locations: todayroutesList[existingIndex].locations,
          customers: todayroutesList[existingIndex].customers,
          assignRouteId: todayroutesList[existingIndex].assignedRouteId);
      todayroutesList[existingIndex] = todayroutesList[existingIndex].copyWith(
          locations: location,
          customers: cusomer,
          assignRouteId: assignRouteId);
    } else {
      // Update normally if no swap is needed
      todayroutesList[index] = todayroutesList[index].copyWith(
        day: selectedDay,
        date: DateFormat('yyyy-MM-dd').format(nextDate),
      );
    }
  }

// Function to get day index from name
  int _getDayIndex(String day) {
    Map<String, int> daysMap = {
      "Monday": DateTime.monday,
      "Tuesday": DateTime.tuesday,
      "Wednesday": DateTime.wednesday,
      "Thursday": DateTime.thursday,
      "Friday": DateTime.friday,
      "Saturday": DateTime.saturday,
      "Sunday": DateTime.sunday,
    };
    return daysMap[day] ?? DateTime.monday; // Default to Monday if not found
  }

// Function to find the next occurrence of a selected day
  DateTime _getNextDate(int dayIndex) {
    DateTime now = DateTime.now();
    int daysUntilNext = (dayIndex - now.weekday + 7) % 7;
    if (daysUntilNext == 0)
      daysUntilNext = 7; // Ensure it's the next occurrence
    return now.add(Duration(days: daysUntilNext));
  }
}
