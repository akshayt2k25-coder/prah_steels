import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/Sm/repositorysm.dart';
import 'package:prabhusteels/core/utils/app_dialogue.dart';
import 'package:prabhusteels/Aso/features/dealer_order_request/model/model_dealer_order_status.dart';
import 'package:prabhusteels/Sm/features/manage_order_approvals/model/model_manage_order_approvals_detailed.dart';

class ManageorderapprovalsdetailedViewController extends GetxController {
  late final _repository = SmRepository();
  var Manageorderapprovalsdeatiledview =
      Modelmanageorderapprovaldetailedview().obs;
  var dealerorderrequeststatus = ModelAsodealerorderrequestacceptreject().obs;
  TextEditingController reasonController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  String selecetdId = '';
  
  @override
  void onInit() {
    _getArguments();
    super.onInit();
  }

  void _getArguments() {
    debugPrint("calling");
    if (Get.arguments != null) {
      selecetdId = Get.arguments["order_id"];
      viewmanageorderapproval(selecetdId);
    }
  }

  void viewmanageorderapproval(String id) async {
    try {
      debugPrint("view dealerapp order");
      var response = await _repository.viewmanageorderapprovalsdetailed(id);
      debugPrint(response.toString());
      Manageorderapprovalsdeatiledview.value = response;
      debugPrint(
          "view dealerapp order${Manageorderapprovalsdeatiledview.toString()}");
    } catch (e) {
      debugPrint("the error is $e");
    } finally {}
  }

  status(String status, {String? reason}) async {
    try {
      debugPrint("calling order");
      if (formKey.currentState?.validate() == true && status == "Rejected") {
        var response = await _repository.manageorderstatusupdate(
            id: selecetdId, status: status, reason: reason ?? "");
        debugPrint("THE RESPONSE IS HERE${response}");
        if (response.data1) {
          Get.back();
          AppDialog.showSnackBar(
              'Success', "Order status updated successfully");
        } else {
          AppDialog.showSnackBar('Error', response.data2);
        }
      }
      if (status == "Accepted") {
        var response = await _repository.manageorderstatusupdate(
            id: selecetdId, status: status, reason: reasonController.text);
        debugPrint("THE ERESPONSE IS HERE${response}");
        if (response.data1) {
          Get.back();
          AppDialog.showSnackBar('Success', "Order Accepted successfully");
        } else {
          AppDialog.showSnackBar('Error', response.data2);
        }
      }
    } catch (e) {
      AppDialog.showSnackBar('Error', e.toString());
    } finally {}
  }
}
