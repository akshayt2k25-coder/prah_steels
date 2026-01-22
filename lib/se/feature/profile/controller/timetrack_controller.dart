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
  // Reactive variables
  var isLoading = true.obs;
  var isBusy = false.obs;

  var durationTime = "00:00:00".obs;
  var leaveTypes = <String>[].obs;
  var Selectedleavetype = Rxn<String>();
  var punchin = Rxn<ModelPunchin>();
  var punchout = Rxn<ModelPunchout>();
  var modelgetattendance = Rxn<Modeltodayattendance>();
  final selectedImage = <String>[].obs;

  // Controllers
  final StartingodometerController = TextEditingController();
  final EndingOdometerController = TextEditingController();
  final RemarksController = TextEditingController();
  final ApplyleaveRemarksController = TextEditingController();

  // Other variables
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

  // ---------------------------
  // LOCATION
  // ---------------------------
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

  // ---------------------------
  // ATTENDANCE
  // ---------------------------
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
      //AppDialog.showToast("Error loading attendance", isError: true);
    } finally {
      isLoading.value = false;
    }
  }

  // ---------------------------
  // PUNCH IN
  // ---------------------------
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

// ---------------------------
// PUNCH OUT
// ---------------------------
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

  // ---------------------------
  // LEAVE TYPE
  // ---------------------------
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

  // ---------------------------
  // APPLY LEAVE
  // ---------------------------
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

  // ---------------------------
  // TIMER & DURATION
  // ---------------------------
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

// class TimeTrackController extends GetxController {
//   var isBusy = false.obs;
//   Timer? _timer;
//   int? leaveid;
//   Position? position;

//   var durationTime = "00:00:00".obs;
//   late final _repository = Repository();
//   final selectedImage = <String>[].obs;

//   var leaveTypes = <String>[].obs;
//   var Selectedleavetype = Rxn<String>();

//   var punchin = Rxn<ModelPunchin>();
//   var punchout = Rxn<ModelPunchout>();
//   // RxBool selectedFullDay = false.obs;
//   //RxBool selectedHalfDay = false.obs;
//   var modelgetattendance = Rxn<Modeltodayattendance>();
//   TextEditingController StartingodometerController = TextEditingController();
//   TextEditingController EndingOdometerController = TextEditingController();
//   TextEditingController RemarksController = TextEditingController();
//   TextEditingController ApplyleaveRemarksController = TextEditingController();

//   @override
//   void onInit() async {
//     debugPrint("init function calling when page ");
//     super.onInit();
//     clear();
//     await _getCurrentLocation();
//     await getattendance();
//     await leave_type();
//   }

//   // @override
//   // void onReady() async {
//   //    debugPrint("onready function calling when page ");
//   //   super.onReady();
//   //   clear();
//   //   await _getCurrentLocation();
//   //   await getattendance();
//   //    debugPrint("onready function calling when page1 ");
//   // }

//   clear() {
//     durationTime.value = "00:00:00";
//     modelgetattendance.value = modelgetattendance();
//     StartingodometerController.clear();
//     EndingOdometerController.clear();
//     RemarksController.clear();
//     ApplyleaveRemarksController.clear();
//   }

//   addImages(va) {
//     selectedImage.value = va;
//   }

//   deleteSelectedImage(int index) {
//     selectedImage.removeAt(index);
//   }

//   Future<void> _getCurrentLocation() async {
//     bool serviceEnabled;
//     LocationPermission permission;

//     //Check if location services are enabled
//     serviceEnabled = await Geolocator.isLocationServiceEnabled();
//     if (!serviceEnabled) {
//       await Geolocator.openLocationSettings();
//       // Location services are not enabled, don't continue
//       return;
//     }

//     // Check for location permissions
//     permission = await Geolocator.checkPermission();
//     if (permission == LocationPermission.denied) {
//       permission = await Geolocator.requestPermission();
//       if (permission == LocationPermission.denied) {
//         // Permissions are denied, don't continue
//         return;
//       }
//     }

//     if (permission == LocationPermission.deniedForever) {
//       // Permissions are denied forever, don't continue
//       return;
//     }

//     // Get the current location
//     position = await Geolocator.getCurrentPosition(
//         desiredAccuracy: LocationAccuracy.high);
//     debugPrint(
//         "lattitude${position?.latitude},Longitude${position?.longitude}");

//     // _locationMessage =
//     //     "Latitude: ${position?.latitude}, Longitude: ${position.longitude}";
//   }

//   @override
//   void onClose() {
//     super.onClose();
//     Get.delete<TimeTrackController>(); // Removes controller from memory
//   }

//   Future<void> getattendance() async {
//     try {
//       debugPrint("calling punch in");
//       var response = await _repository.getattendance();
//       debugPrint(response.toString());
//       if (response.data1) {
//         modelgetattendance.value = response.data2;
//         calculateDurationInHours(
//             modelgetattendance.value?.punchIn ?? "",
//             modelgetattendance.value?.punchOut ?? "",
//             modelgetattendance.value?.totalActiveHours ?? "");
//       } else {
//         modelgetattendance.value = Modeltodayattendance();
//       }
//       debugPrint("calling punch in$punchin");
//     } catch (e) {
//       debugPrint("the error is $e");
//     } finally {}
//   }

//   getpunchin() async {
//     try {
//       if (!isBusy.value) {
//         isBusy.value = true;
//         var response = await _repository.Punchin(
//           position?.latitude.toString(),
//           position?.longitude.toString(),
//           durationTime.value,
//           double.tryParse(StartingodometerController.text) ?? 0.0,
//           RemarksController.text,
//           selectedImage ?? [],
//         );
//         debugPrint(response.toString());
//         if (response.data1) {
//           punchin.value = response.data2;
//           getattendance();
//           RemarksController.text = '';
//           selectedImage.clear();
//           Get.back();
//           isBusy.value = false;
//         } else {
//           isBusy.value = false;
//           AppDialog.showToast(response.data2, isError: true);
//         }
//       }
//       debugPrint("calling punch in$punchin");
//     } catch (e) {
//       debugPrint("the error is $e");
//       isBusy.value = false;
//     } finally {}
//   }

//   getpunchout() async {
//     try {
//       if (!isBusy.value) {
//         isBusy.value = true;
//         debugPrint("calling punch out");
//         var response = await _repository.Punchout(
//           durationTime.value,
//           double.tryParse(EndingOdometerController.text) ?? 0.0,
//           RemarksController.text,
//           selectedImage ?? [],
//         );
//         debugPrint(response.toString());
//         if (response.data1) {
//           punchout.value = response.data2;
//           debugPrint("calling punch out${punchout.toString()}");
//           getattendance();
//           Get.back();
//           RemarksController.text = '';
//           selectedImage.clear();
//           //getattendancesummary_sfgrid();
//           isBusy.value = false;
//         } else {
//           AppDialog.showToast(response.data2, isError: true);
//           isBusy.value = false;
//         }
//       }
//       debugPrint("calling punch out$punchout");
//     } catch (_) {
//       isBusy.value = false;
//     } finally {}
//   }

//   Future<void> leave_type() async {
//     try {
//       debugPrint("leave type method api called");
//       var response = await _repository.leavetype();
//       debugPrint(response.toString());
//       leaveTypes.value = response;
//     } catch (e) {
//       debugPrint("the error is $e");
//     } finally {}
//   }

//   void calculateDurationInHours(
//       String punchIn, String? punchOut, String? totalActiveHours) {
//     _timer?.cancel(); // Cancel existing timer3
//     try {
//       if (punchIn.isEmpty) return;
//       DateTime punchInTime = _parseTimeWithToday(punchIn);
//       DateTime now = DateTime.now();
//       Duration previousDuration =
//           _parseDuration(totalActiveHours ?? "00:00:00");

//       if (punchOut != null && punchOut.isNotEmpty) {
//         // If punch-out exists, just display the stored totalActiveHours
//         durationTime.value = totalActiveHours ?? "00:00:00";
//       } else {
//         // durationTime.value = "00:00:00";
//         // Punch-out is null, so dynamically calculate & update duration
//         _timer = Timer.periodic(Duration(seconds: 1), (timer) {
//           previousDuration += Duration(seconds: 1);
//           durationTime.value = _formatDuration(previousDuration);
//         });
//       }
//     } catch (e) {
//       durationTime.value = "Invalid time format";
//     }
//   }

//   /// Parses "HH:mm:ss" and assigns today's date
//   DateTime _parseTimeWithToday(String time) {
//     DateTime now = DateTime.now();
//     DateTime parsedTime = DateFormat('HH:mm:ss').parse(time);
//     return DateTime(now.year, now.month, now.day, parsedTime.hour,
//         parsedTime.minute, parsedTime.second);
//   }

//   /// Convert HH:mm:ss String to Duration
//   Duration _parseDuration(String time) {
//     List<String> parts = time.split(":");
//     if (parts.length == 3) {
//       int hours = int.parse(parts[0]);
//       int minutes = int.parse(parts[1]);
//       int seconds = int.parse(parts[2]);
//       return Duration(hours: hours, minutes: minutes, seconds: seconds);
//     }
//     return Duration.zero;
//   }

//   /// Convert Duration to HH:mm:ss format
//   String _formatDuration(Duration duration) {
//     String twoDigits(int n) => n.toString().padLeft(2, "0");
//     return "${twoDigits(duration.inHours)}:${twoDigits(duration.inMinutes.remainder(60))}:${twoDigits(duration.inSeconds.remainder(60))}";
//   }

//   void applyleave() async {
//     debugPrint("calling apply leave");
//     String leaveDateFormatted = DateFormat('yyyy-MM-dd').format(DateTime.now());
//     try {
//       final response = await _repository.entryleave(
//         leaveType: Selectedleavetype.value ?? '',
//         leaveDate: leaveDateFormatted,
//         remark: ApplyleaveRemarksController.text,
//         latitude: position?.latitude.toString() ?? '',
//         longitude: position?.longitude.toString() ?? '',
//       );
//       if (response.data1 == true) {
//         debugPrint("Leave applied : ${response}");
//         Get.back();
//         Get.snackbar(
//           "Success",
//           response.data2,
//           snackPosition: SnackPosition.BOTTOM,
//           backgroundColor: Colors.green,
//           colorText: Colors.white,
//         );
//         ApplyleaveRemarksController.text = '';
//         // getattendancesummary_sfgrid();
//       } else {
//         debugPrint("Leave not applied : ${response.data2}");
//         Get.snackbar(
//           "Failed",
//           response.data2,
//           snackPosition: SnackPosition.BOTTOM,
//           backgroundColor: Colors.red,
//           colorText: Colors.white,
//         );
//       }
//     } catch (e) {
//       debugPrint("Error applying leave : $e");
//       Get.snackbar(
//         "Error",
//         "An unexpected error occurred",
//         snackPosition: SnackPosition.BOTTOM,
//         backgroundColor: Colors.red,
//         colorText: Colors.white,
//       );
//     }
//   }
// }
