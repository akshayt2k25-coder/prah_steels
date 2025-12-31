import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/Aso/repositoryaso.dart';
import 'package:prabhusteels/core/utils/app_dialogue.dart';
import 'package:prabhusteels/core/utils/app_formatter.dart';
import 'package:prabhusteels/Aso/features/outstanding_payment/view/outstanding_payment_dealer_list_screen.dart';
import 'package:prabhusteels/Aso/features/outstanding_payment/model/model_outstandingpayment_addcommitment.dart';
import 'package:prabhusteels/Aso/features/outstanding_payment/model/model_outstandingpayment_detailedscreen.dart';
import 'package:prabhusteels/core/widgets/error_message.dart';

class OutstandingpaymentdetailedscrrenController extends GetxController {
  late final _repository = AsoRepository();

  String orderid = '';
  double totalCalcValue = 0.0;
  final formKey = GlobalKey<FormState>();
  var commitMentList = <Commitment>[].obs;
  RxBool isAddCommitmentVisible = false.obs;
  var viewdealerorderrequest = ModelAsooutstandingpaymentdeatiledscreen().obs;
  TextEditingController committeddateController = TextEditingController();
  TextEditingController amountController = TextEditingController();

  @override
  void onInit() {
    clear();
    _getArguments();
    super.onInit();
  }

  clear() {
    committeddateController.clear();
    amountController.clear();
  }

  void _getArguments() {
    print("calling");
    if (Get.arguments != null) {
      orderid = Get.arguments["order_id"];
      debugPrint("Received order ID: $orderid");
      viewoutstandingpaymentdetailedscreen(orderid);
    }
  }

  bool isUnderTotalOutstanding() {
    var totalValue = totalCalcValue;
    totalValue = totalValue + (double.tryParse(amountController.text) ?? 0.0);
    return totalValue <=
        (viewdealerorderrequest.value.outstandingPayment?.outstandingAmount
                ?.toDouble() ??
            0.0);
  }

  addCommitMentList() {
    if (formKey.currentState?.validate() == true) {
      var totalValue = totalCalcValue;
      totalValue = totalValue + (double.tryParse(amountController.text) ?? 0.0);
      if (totalValue <=
          (viewdealerorderrequest.value.outstandingPayment?.outstandingAmount
                  ?.toDouble() ??
              0.0)) {
        totalCalcValue = totalValue;
        commitMentList.add(Commitment(
            committedDate:
                AppFormatter.convertDateFormat(committeddateController.text),
            committedAmount: double.tryParse(amountController.text)));
        commitMentList.value = List.from(commitMentList);
        send();
      } else {
        AppDialog.showSnackBar('Error', "Your Outstanding amount reached");
      }
    }
  }

  void viewoutstandingpaymentdetailedscreen(String orderid) async {
    try {
      debugPrint("calling outstanding detailed screen");
      var response =
          await _repository.viewoutstandingpaymentdetailedscreen(orderid);
      debugPrint(response.toString());
      viewdealerorderrequest.value = response;
    } catch (e) {
      String errorMsg = ErrorUtils.extractErrorMessage(e.toString());
      AppDialog.showSnackBar('Error', errorMsg);
    } finally {}
  }

  send() async {
    try {
      debugPrint("calling add committed ");
      var response = await _repository.outstandingpaymentAddcommitement(
        id: viewdealerorderrequest.value.id.toString(),
        commitMentList: commitMentList.value,
      );
      debugPrint("THE ERESPONSE IS HERE${response}");
      if (response.data1) {
        AppDialog.showSnackBar('Success', response.data2);
        clear();
        Get.toNamed(OutstandingPaymentDealerScreen.routeName);
      } else {
        AppDialog.showSnackBar('Error', response.data2);
      }
    } catch (e) {
      String errorMsg = ErrorUtils.extractErrorMessage(e.toString());
      AppDialog.showSnackBar('Error', errorMsg);
    } finally {}
  }
}
