// import 'package:get/get.dart';
// import 'package:flutter/material.dart';
// import 'package:prabhusteels/core/resources/repository.dart';
// import 'package:prabhusteels/core/utils/app_dialogue.dart';
// import 'package:prabhusteels/core/utils/app_formatter.dart';
// import 'package:prabhusteels/Se/feature/unwanted_file/leave_entry/model/model_leaveentry.dart';
// import 'package:prabhusteels/Se/feature/unwanted_file/leave_entry/model/model_leavetype.dart';
// import 'package:prabhusteels/Se/feature/unwanted_file/leave_entry/model/model_previousleave.dart';


// class LeaveEntryController extends GetxController {
//   late final _repository = Repository();
//   var leaveentry = Rxn<ModelLeaveentry>();
//   var dayType = "".obs;
//   var checkBoxValidator = false.obs;
//   final formKey = GlobalKey<FormState>();
//   RxList<ModelLeavetype> leavetype = <ModelLeavetype>[].obs;
//   var model_leavetype = Rxn<ModelLeavetype>();
//   RxList<ModelPreviousleave> previousleave = <ModelPreviousleave>[].obs;
//   TextEditingController FromDateController = TextEditingController();
//   TextEditingController ToDateController = TextEditingController();
//   TextEditingController ReasonController = TextEditingController();

//   int? leaveid;
//   @override
//   void onInit() {
//     super.onInit();
//     clear();

//     getpreviousleave();
//     getleavetype();
//   }

//   selectleave(ModelLeavetype va) {
//     leaveid = va.leaveTypeId;
//     model_leavetype.value = va;
//   }

//   void clear() {
//     leaveentry.value = null;
//     dayType.value = "";
//     leavetype.clear();
//     model_leavetype.value = null;
//     previousleave.clear();
//     FromDateController.clear();
//     ToDateController.clear();
//     ReasonController.clear();
//     leaveid = null;
//   }

//   getleavetype() async {
//     try {
//       debugPrint("calling leave type");
//       var response = await _repository.getlevetype();
//       debugPrint(response.toString());
//       leavetype.value = response;
//       debugPrint("calling leave type$leavetype");
//     } catch (e) {
//       debugPrint("the error is $e");
//     } finally {}
//   }

//   getpreviousleave() async {
//     try {
//       debugPrint("calling previous type");
//       var response = await _repository.Previousleave();
//       debugPrint(response.toString());
//       previousleave.value = response;
//       debugPrint("calling leave type${previousleave.toString()}");
//       // if(response.data1) {
//       //   user(response.data2);
//       //   debugPrint("User updated: ${user.value}");
//       // }
//     } catch (_) {
//     } finally {}
//   }

//   clearLeaveAPpl() {
//     leaveid = null;
//     FromDateController.clear();
//     ToDateController.clear();
//     dayType.value = "";
//     ReasonController.clear();
//     model_leavetype.value = null;
//   }

//   bool validateFunction() {
//     bool formValidate = formKey.currentState?.validate() == true;
//     if (dayType.value.isEmpty) {
//       checkBoxValidator.value = true;
//     } else {
//       checkBoxValidator.value = false;
//     }
//     return formValidate && !checkBoxValidator.value;
//   }

//   void Addleaveentry() async {
//     try {
//       if (validateFunction()) {
//         var response = await _repository.leaveentry_post(
//           leaveid.toString(),
//           AppFormatter.formatDateToYMD(FromDateController.text),
//           AppFormatter.formatDateToYMD(ToDateController.text),
//           dayType.value,
//           ReasonController.text,
//         );
//         debugPrint(response.toString());
//         if (response.data1) {
//           AppDialog.showSnackBar('Success', response.data2);
//           getpreviousleave();
//           clearLeaveAPpl();
//         } else {
//           AppDialog.showSnackBar('Error', response.data2);
//         }
//       }

//       // if(response.data1) {
//       //   user(response.data2);
//       //   debugPrint("User updated: ${user.value}");
//       // }
//     } catch (e) {
//       AppDialog.showSnackBar('Error', e.toString());
//     } finally {}
//   }
// }
