import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/Aso/repositoryaso.dart';
import 'package:prabhusteels/Aso/features/outstanding_payment/model/model_outstandingpayment_dealer.dart';
import 'package:prabhusteels/core/utils/app_dialogue.dart';
import 'package:prabhusteels/core/widgets/error_message.dart';

class OutstandingpaymentDealerController extends GetxController {
  final AsoRepository _repository = AsoRepository();

  final RxList<Modeloutstandingpaymentdealer> outstandingpaymentdealer =
      <Modeloutstandingpaymentdealer>[].obs;

  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  String? dealerid;
  String? dealercode;
  String? productid;

  @override
  void onInit() {
    super.onInit();
    _getArguments();
  }

  void _getArguments() {
    final args = Get.arguments;
    if (args is Map<String, dynamic>) {
      dealerid = args["dealer_id"];
      dealercode = args["dealer_code"];
      productid = args["product_id"];
      debugPrint("📦 Received Dealer ID: $dealerid, Code: $dealercode");

      if (dealerid != null) {
        getoutstandingpaymentdealer(dealerid, productid, "null");
      } else {
        errorMessage.value = "Missing dealer ID in navigation arguments.";
      }
    } else {
      debugPrint("⚠️ Invalid arguments type: ${args.runtimeType}");
    }
  }

  Future<void> getoutstandingpaymentdealer(
    String? dealerid,
    String? productid,
    String? searchkey,
  ) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      if (dealerid == null) throw Exception("Dealer ID cannot be null");

      final response = await _repository.getoutstandingpaymentdealerlist(
        dealerid,
        productid.toString(),
        searchkey: searchkey ?? "null",
      );

      outstandingpaymentdealer.assignAll(response);
    } catch (e) {
      String errorMsg = ErrorUtils.extractErrorMessage(e.toString());
      // AppDialog.showSnackBar('Error', errorMsg);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> refreshOutstandingPayments() async {
    if (dealerid != null)
      await getoutstandingpaymentdealer(dealerid, productid, "null");
  }
}
