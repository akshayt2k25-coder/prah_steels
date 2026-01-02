// import 'package:get/get.dart';
// import 'package:flutter/material.dart';
// import 'package:prabhusteels/core/utils/app_dialogue.dart';
// import 'package:prabhusteels/core/resources/repository.dart';
// import 'package:prabhusteels/Se/feature/create_lead/model/model_customertype.dart';
// import 'package:prabhusteels/Se/feature/create_lead/controller/create_lead_controller.dart';

// class ViewLeadController extends GetxController {
//   var selectedLead = ModelViewlead().obs;
//   late final _repository = Repository();
//   var leadId = "".obs;
//   var selectedStatus = "".obs;
//   final selectedImage = <String>[].obs;
//   TextEditingController detailController = TextEditingController();
//   CreateLeadController controller = Get.find();
//   @override
//   void onInit() {
//     super.onInit();
//     _getArguments();
//   }

//   void _getArguments() {
//     if (Get.arguments != null) {
//       LeadModel value = Get.arguments["lead_model"];
//       selectedStatus.value = value.status ?? "";
//       leadId.value = Get.arguments["lead_id"];
//       readLead();
//     }
//   }

//   Future<void> readLead() async {
//     try {
//       final response = await _repository.readLead(leadId.value);
//       selectedLead.value = response;
//     } catch (e) {
//       debugPrint("the error is her${e.toString()}");
//     }
//   }

//   voidStatusSelection(String status) {
//     selectedStatus.value = status;
//   }

//   addImages(va) {
//     selectedImage.value.add(va);
//   }

//   deleteSelectedImage(int index) {
//     selectedImage.value.removeAt(index);
//   }

//   Future<void> updateLead() async {
//     try {
//       final response = await _repository.updateLead(
//           id: leadId.value,
//           attachMents: selectedImage.value,
//           recordDetails: detailController.text,
//           status: selectedStatus.value);
//       if (response.data1) {
//         AppDialog.showSnackBar('Success', response.data2);
//         readLead();
//         controller.getLeadList();
//       } else {
//         AppDialog.showSnackBar('Error', response.data2);
//       }
//     } catch (e) {
//       debugPrint("the error is her${e.toString()}");
//       AppDialog.showSnackBar('Error', e.toString());
//     }
//   }
// }
