// import 'package:get/get.dart';
// import 'package:flutter/material.dart';
// import 'package:prabhusteels/core/resources/repository.dart';
// import 'package:prabhusteels/Se/feature/unwanted_file/attendence/model/model_leavedetails.dart';

// class AttendanceController extends GetxController {
//   late final _repository = Repository();
//   RxList<Modelleavedetails> leavedetails = <Modelleavedetails>[].obs;

//   int fullDayCount = 0;
//   int halfDayCount = 0;
//   String selecetdId = '1';

//   @override
//   void onInit() {
//     super.onInit();
//     getleavedetails(selecetdId);
//   }

//   getleavedetails(String id) async {
//     try {
//       debugPrint("calling Lead");
//       var response = await _repository.leavedetails(id);
//       debugPrint(response.toString());
//       leavedetails.value = response;
//       for (var leave in leavedetails) {
//         if (leave.leaveDuration == 'full_day') {
//           fullDayCount++;
//         } else if (leave.leaveDuration == 'half_day') {
//           halfDayCount++;
//         }
//       }
//     } catch (_) {
//       debugPrint("Error fetching activity list: $_");
//     } finally {
//       // Any cleanup logic here
//     }
//   }
// }
