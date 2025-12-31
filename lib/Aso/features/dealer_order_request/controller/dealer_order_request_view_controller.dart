import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/Aso/repositoryaso.dart';
import 'package:prabhusteels/core/utils/app_dialogue.dart';
import 'package:prabhusteels/Aso/features/dealer_order_request/view/dealer_order_request_list_screen.dart';
import 'package:prabhusteels/Aso/features/dealer_order_request/model/model_dealer_order_status.dart';
import 'package:prabhusteels/Aso/features/dealer_order_request/model/model_dealer_order_detailedscreen.dart';
import 'package:prabhusteels/core/widgets/error_message.dart';

class DealerOrderRequestDetailedController extends GetxController {
  final AsoRepository _repository = AsoRepository();

  final viewDealerOrderRequest = ModelAsodealerorderrequestdetailedview().obs;
  final dealerOrderRequestStatus = ModelAsodealerorderrequestacceptreject().obs;

  final TextEditingController reasonController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  String selectedId = '';

  @override
  void onInit() {
    super.onInit();
    _getArguments();
  }

  void _getArguments() {
    if (Get.arguments != null && Get.arguments["order_id"] != null) {
      selectedId = Get.arguments["order_id"];
      fetchDealerOrderDetails(selectedId);
    }
  }

  Future<void> fetchDealerOrderDetails(String id) async {
    try {
      isLoading.value = true;

      final response = await _repository.Dealerorderdetail(id);

      if (response == null) {
        errorMessage.value = "No order details found";
        AppDialog.showSnackBar('Warning', "No order details found");
        return;
      }

      viewDealerOrderRequest.value = response;
    } catch (e) {
      String errorMsg = ErrorUtils.extractErrorMessage(e.toString());
      errorMessage.value = errorMsg;
      AppDialog.showSnackBar('Error', errorMsg);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> updateOrderStatus({
    required String id,
    required String status,
  }) async {
    try {
      if (status == "Rejected") {
        if (!(formKey.currentState?.validate() ?? false)) {
          AppDialog.showSnackBar(
              'Validation', 'Please enter a rejection reason.');
          return;
        }
      }

      isLoading.value = true;

      final response = await _repository.Dealerorderstatusupdate(
        id: id,
        status: status,
        reason: reasonController.text.trim(),
      );

      if (response.data1) {
        if (status == "Accepted") {
          AppDialog.showSnackBar('Success', "Order accepted successfully.");
          Get.offAllNamed(OrderRequestListScreen.routeName);
        } else {
          AppDialog.showSnackBar(
              'Success', "Order status updated successfully.");
          Get.back();
        }
      } else {
        AppDialog.showSnackBar('Error', response.data2);
      }
    } catch (e) {
      String errorMsg = ErrorUtils.extractErrorMessage(e.toString());
      AppDialog.showSnackBar('Error', errorMsg);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> sendForApprovals(String id) async {
    try {
      isLoading.value = true;

      final response = await _repository.Sendforapprovals(id);

      if (response.data1) {
        AppDialog.showSnackBar('Success', "Order sent for approval.");
      } else {
        AppDialog.showSnackBar('Error', response.data2);
      }
    } catch (e) {
      String errorMsg = ErrorUtils.extractErrorMessage(e.toString());
      AppDialog.showSnackBar('Error', errorMsg);
    } finally {
      isLoading.value = false;
    }
  }
}
