// import 'package:get/get.dart';
// import 'package:flutter/material.dart';
// import 'package:prabhusteels/core/resources/repository.dart';
// import 'package:prabhusteels/Se/feature/unwanted_file/attendence/model/model_leavedetails.dart';

// class StockoverviewController extends GetxController {
//   late final _repository = Repository();
//   RxList<Modelleavedetails> stockoverview = <Modelleavedetails>[].obs;

//   @override
//   void onInit() {
//     super.onInit();
//     getleavedetails();
//   }

//   getleavedetails() async {
//     try {
//       debugPrint("calling Lead");
//       //var response = await _repository.leavedetails();
//       //debugPrint(response.toString());
//       //leavedetails.value = response;
//       //   debugPrint("callinglead ${ActivityList.toString()}");
//     } catch (_) {
//       debugPrint("Error fetching activity list: $_");
//     } finally {
//       // Any cleanup logic here
//     }
//   }
// }