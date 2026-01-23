import 'dart:async';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:prabhusteels/core/resources/repository.dart';
import 'package:prabhusteels/core/utils/app_dialogue.dart';
import 'package:prabhusteels/Se/feature/profile/model/model_punchin.dart';
import 'package:prabhusteels/Se/feature/profile/model/model_punchout.dart';
import 'package:prabhusteels/Se/feature/profile/model/model_getattendance.dart';

class TimeTrackController extends GetxController {

  var isLoading = true.obs;
  var isBusy = false.obs;

  var durationTime = "00:00:00".obs;
  var leaveTypes = <String>[].obs;
  var Selectedleavetype = Rxn<String>();
  var punchin = Rxn<ModelPunchin>();
  var punchout = Rxn<ModelPunchout>();
  var modelgetattendance = Rxn<Modeltodayattendance>();
  final selectedImage = <String>[].obs;

  final StartingodometerController = TextEditingController();
  final EndingOdometerController = TextEditingController();
  final RemarksController = TextEditingController();
  final ApplyleaveRemarksController = TextEditingController();

  Timer? _timer;
  Position? position;
  late final _repository = Repository();

  @override
  void onInit() async {
    super.onInit();
    debugPrint("🔹 TimeTrackController initialized");
    clear();
    await _getCurrentLocation();
    await getattendance();
    await leave_type();
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
    debugPrint("🧹 TimeTrackController closed");
  }

  void clear() {
    durationTime.value = "00:00:00";
    modelgetattendance.value = Modeltodayattendance();
    StartingodometerController.clear();
    EndingOdometerController.clear();
    RemarksController.clear();
    ApplyleaveRemarksController.clear();
    selectedImage.clear();
  }


  Future<void> _getCurrentLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      await Geolocator.openLocationSettings();
      return;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) return;
    }
    if (permission == LocationPermission.deniedForever) return;

    position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
    debugPrint("📍 Location: ${position?.latitude}, ${position?.longitude}");
  }

  Future<void> getattendance() async {
    try {
      isLoading.value = true;
      debugPrint("📘 Fetching attendance...");
      var response = await _repository.getattendance();

      if (response.data1) {
        modelgetattendance.value = response.data2;
        calculateDurationInHours(
          modelgetattendance.value?.punchIn ?? "",
          modelgetattendance.value?.punchOut ?? "",
          modelgetattendance.value?.totalActiveHours ?? "",
        );
      } else {
        modelgetattendance.value = Modeltodayattendance();
      }
    } catch (e) {
      debugPrint("❌ Error fetching attendance: $e");
    } finally {
      isLoading.value = false;
    }
  }


  Future<void> getpunchin() async {
    if (isBusy.value) return;
    // if (selectedImage == null || selectedImage.isEmpty) {
    //   Get.snackbar(
    //     "ERROR",
    //     "Attachment is required",
    //     snackPosition: SnackPosition.BOTTOM,
    //     duration: const Duration(seconds: 3),
    //   );
    //   return;
    // }
    isBusy.value = true;

    try {
      var response = await _repository.Punchin(
        position?.latitude.toString(),
        position?.longitude.toString(),
        durationTime.value,
        double.tryParse(StartingodometerController.text) ?? 0.0,
        RemarksController.text,
        selectedImage,
      );

      if (response.data1) {
        punchin.value = response.data2;
        await getattendance();
        Get.back();
        RemarksController.clear();
        selectedImage.clear();
        Get.snackbar(
          "Punch In",
          "Punch In Successfully",
          snackPosition: SnackPosition.BOTTOM,
          duration: const Duration(seconds: 2),
        );
      } else {
        AppDialog.showToast(response.data2, isError: true);
        Get.snackbar(
          "Punch In Failed",
          response.data2.toString(),
          snackPosition: SnackPosition.BOTTOM,
          duration: const Duration(seconds: 3),
        );
      }
    } catch (e) {
      debugPrint("❌ Punch-in error: $e");
      Get.snackbar(
        "Punch In Error",
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 3),
      );
    } finally {
      isBusy.value = false;
    }
  }


  Future<void> getpunchout() async {
    if (isBusy.value) return;
    // if (selectedImage == null || selectedImage.isEmpty) {
    //   Get.snackbar(
    //     "ERROR",
    //     "Ending attachment is required",
    //     snackPosition: SnackPosition.BOTTOM,
    //     duration: const Duration(seconds: 3),
    //   );
    //   return;
    // }
    isBusy.value = true;
    try {
      var response = await _repository.Punchout(
        durationTime.value,
        double.tryParse(EndingOdometerController.text) ?? 0.0,
        RemarksController.text,
        selectedImage,
      );
      if (response.data1) {
        punchout.value = response.data2;
        await getattendance();
        Get.back();
        RemarksController.clear();
        selectedImage.clear();
        Get.snackbar(
          "Punch Out",
          "Punch Out Successfully",
          snackPosition: SnackPosition.BOTTOM,
          duration: const Duration(seconds: 2),
        );
      } else {
        AppDialog.showToast(response.data2, isError: true);
        final msg = response.data2 is Map<String, dynamic>
            ? (response.data2["message"]?.toString() ?? "Something went wrong")
            : response.data2.toString();
        Get.snackbar(
          "Punch Out Failed",
          msg,
          snackPosition: SnackPosition.BOTTOM,
          duration: const Duration(seconds: 3),
        );
      }
    } catch (e) {
      debugPrint("❌ Punch-out error: $e");
      Get.snackbar(
        "Punch Out Error",
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 3),
      );
    } finally {
      isBusy.value = false;
    }
  }


  Future<void> leave_type() async {
    try {
      debugPrint("🟡 Fetching leave types...");
      var response = await _repository.leavetype();
      leaveTypes.value = response;
      if (leaveTypes.isNotEmpty) {
        Selectedleavetype.value = leaveTypes.value.first;
      }
    } catch (e) {
      debugPrint("❌ Error fetching leave types: $e");
    }
  }


  Future<void> applyleave() async {
    debugPrint("🟢 Applying leave...");
    String leaveDate = DateFormat('yyyy-MM-dd').format(DateTime.now());

    try {
      final response = await _repository.entryleave(
        leaveType: Selectedleavetype.value ?? '',
        leaveDate: leaveDate,
        remark: ApplyleaveRemarksController.text,
        latitude: position?.latitude.toString() ?? '',
        longitude: position?.longitude.toString() ?? '',
      );

      if (response.data1) {
        Get.back();
        Get.snackbar(
          "Success",
          response.data2,
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
        ApplyleaveRemarksController.clear();
      } else {
        Get.snackbar(
          "Failed",
          response.data2,
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        "Error",
        "An unexpected error occurred: $e",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  addImages(va) {
    selectedImage.value = va;
  }

  deleteSelectedImage(int index) {
    selectedImage.removeAt(index);
  }

 
  void calculateDurationInHours(
      String punchIn, String? punchOut, String? totalActiveHours) {
    _timer?.cancel();
    try {
      if (punchIn.isEmpty) return;

      Duration previousDuration =
          _parseDuration(totalActiveHours ?? "00:00:00");

      if (punchOut != null && punchOut.isNotEmpty) {
        durationTime.value = totalActiveHours ?? "00:00:00";
      } else {
        _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
          previousDuration += const Duration(seconds: 1);
          durationTime.value = _formatDuration(previousDuration);
        });
      }
    } catch (e) {
      durationTime.value = "Invalid time";
    }
  }

  Duration _parseDuration(String time) {
    List<String> parts = time.split(":");
    if (parts.length == 3) {
      return Duration(
        hours: int.parse(parts[0]),
        minutes: int.parse(parts[1]),
        seconds: int.parse(parts[2]),
      );
    }
    return Duration.zero;
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, "0");
    return "${twoDigits(duration.inHours)}:"
        "${twoDigits(duration.inMinutes.remainder(60))}:"
        "${twoDigits(duration.inSeconds.remainder(60))}";
  }
}
