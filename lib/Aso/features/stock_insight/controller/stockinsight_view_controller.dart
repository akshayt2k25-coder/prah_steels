// import 'package:get/get.dart';
// import 'package:flutter/material.dart';
// import 'package:prabhusteels/Aso/repositoryaso.dart';
// import 'package:prabhusteels/Aso/features/stock_insight/model/model_stockinsight_view.dart';

// class StockinsightdetailedscreenController extends GetxController {
//   final AsoRepository _repository = AsoRepository();

//   final Rx<ModelAsostockinsightdetailedscreen> viewstockinsight =
//       ModelAsostockinsightdetailedscreen().obs;

//   final RxBool isLoading = false.obs;
//   final RxString errorMessage = ''.obs;

//   String? productId;

//   @override
//   void onInit() {
//     super.onInit();
//     _getArguments();
//   }

//   void _getArguments() {
//     final args = Get.arguments;

//     if (args is Map<String, dynamic> && args["product_id"] != null) {
//       productId = args["product_id"].toString();
//       debugPrint("📦 Received product ID: $productId");
//       viewstockinsightdetailedscreen(productId!);
//     } else {
//       debugPrint("⚠️ No product_id found in arguments.");
//       errorMessage.value = "Invalid product data.";
//     }
//   }

//   Future<void> viewstockinsightdetailedscreen(String id) async {
//     try {
//       isLoading.value = true;
//       errorMessage.value = '';
//       debugPrint("📡 Fetching stock insight details for ID: $id");

//       final response = await _repository.viewstockinsightdetailedscreen(id);
//       viewstockinsight.value = response;

//       debugPrint("✅ Stock insight data loaded successfully.");
//     } catch (e) {
//       errorMessage.value = e.toString();
//       debugPrint("❌ Error fetching stock insight details: $e");
//     } finally {
//       isLoading.value = false;
//     }
//   }
// }


// // class StockinsightdetailedscreenController extends GetxController {
// //   late final _repository = AsoRepository();
// //   var viewstockinsight = ModelAsostockinsightdetailedscreen().obs;
// //   String stockinsightdata = '';
// //   @override
// //   void onInit() {
// //     super.onInit();
// //     _getArguments();
// //     viewstockinsightdetailedscreen(stockinsightdata);
// //   }

// //   void _getArguments() {
// //     debugPrint("calling");
// //     if (Get.arguments != null) {
// //       stockinsightdata = Get.arguments["product_id"];
// //       debugPrint("Received product ID: $stockinsightdata");
// //     }
// //   }

// //   void viewstockinsightdetailedscreen(String id) async {
// //     try {
// //       debugPrint("calling outstanging detailed screen");
// //       var response = await _repository.viewstockinsightdetailedscreen(id);
// //       debugPrint(response.toString());
// //       viewstockinsight.value = response;
// //     } catch (_) {
// //       debugPrint("Error in view of outstanding payment detailed creen: $_");
// //     } finally {}
// //   }
// // }
