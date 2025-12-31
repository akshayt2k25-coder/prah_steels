import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:prabhusteels/core/resources/repository.dart';
import 'package:prabhusteels/core/utils/app_dialogue.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_dealer.dart';
import 'package:prabhusteels/Se/feature/create_lead/model/model_leadlist.dart';
import 'package:prabhusteels/Se/feature/dealer_visit/view/dealer_visit_list_screen.dart';
import 'package:prabhusteels/Se/feature/dealer_visit/controller/dealervisit_list_controller.dart';
import 'package:prabhusteels/Se/feature/dealer_visit/model/model_createdealervisit_for_gift.dart';
import 'package:prabhusteels/Se/feature/dealer_visit/model/model_createdealervisit_for_stock.dart';
import 'package:prabhusteels/Se/feature/dealer_visit/model/model_createdealervisit_for_casualvisit.dart';

class DealervisitPreviewController extends GetxController {
  late final _repository = Repository();

  var customTypeName = "".obs;
  var orderType = "".obs;
  var paymentType = "".obs;
  var quantity = "".obs;
  var isBusy = false.obs;
  var selectedOption = "".obs;

  var leadModel = Modelleadlist().obs;
  var createOrderModel = CasualOrderModel().obs;
  var delearModel = DealerModel().obs;
  var stockModel = ModelCreateDealerVisitforStock().obs;
  var giftModel = ModelCreateDealerVisitforGift().obs;

  @override
  void onInit() {
    _getArguments();
    super.onInit();
  }

  void _getArguments() {
    debugPrint("Arguments => ${Get.arguments}");
    debugPrint("✅ Received arguments:1");
    final args = Get.arguments;
    if (args != null && args is Map) {
      debugPrint(" Received arguments:");
      args.forEach((key, value) {
        debugPrint("➡️ $key: $value");
      });
    }
    if (args != null && args is Map) {
      if (args.containsKey("type")) {
        selectedOption.value = args["type"] ?? "";
      }

      if (args.containsKey("Lead") && args["Lead"] != null) {
        leadModel.value = args["Lead"];
      }

      if (args.containsKey("casual_model") && args["casual_model"] != null) {
        createOrderModel.value = args["casual_model"];
      }

      if (args.containsKey("dealer") && args["dealer"] != null) {
        delearModel.value = args["dealer"];
      }

      if (args.containsKey("orderType")) {
        orderType.value = args["orderType"] ?? "";
      }

      if (args.containsKey("payment_type")) {
        paymentType.value = args["payment_type"] ?? "";
      }

      if (args.containsKey("quantity")) {
        quantity.value = args["quantity"] ?? "";
      }

      if (args.containsKey("customer_type")) {
        customTypeName.value = args["customer_type"] ?? "";
      }

      if (args.containsKey("stock") && args["stock"] != null) {
        stockModel.value = args["stock"];
      }

      if (args.containsKey("gift") && args["gift"] != null) {
        giftModel.value = args["gift"];
      }
    } else {
      debugPrint("⚠️ Get.arguments is null or not a valid Map.");
    }
  }

  Future<void> createGif() async {
    try {
      if (!isBusy.value) {
        isBusy.value = true;
        final response =
            await _repository.createVisitDealer(model: giftModel.value);
        if (response.data1) {
          if (Get.isRegistered<DealerVisitListController>()) {
            Get.delete<DealerVisitListController>();
          }
          Get.toNamed(DealervisitScreen.routeName);
          AppDialog.showToast("  Created SuccessFully ");
          isBusy.value = false;
        } else {
          isBusy.value = false;
          AppDialog.showToast(response.data2);
        }
      }
    } catch (e) {
      isBusy.value = false;
      AppDialog.showToast(e.toString());
    }
  }

  Future<void> orderCasual() async {
    try {
      if (!isBusy.value) {
        isBusy.value = true;
        final response =
            await _repository.createVisitDealer(model: createOrderModel.value);
        if (response.data1) {
          if (Get.isRegistered<DealerVisitListController>()) {
            Get.delete<DealerVisitListController>(); 
          }
          Get.toNamed(DealervisitScreen.routeName);
          AppDialog.showToast("  Created SuccessFully ");
          isBusy.value = false;
        } else {
          isBusy.value = false;
          AppDialog.showToast(response.data2);
        }
      }
    } catch (e) {
      isBusy.value = false;
      AppDialog.showToast(e.toString());
    }
  }

  Future<void> stockTaking() async {
    try {
      if (!isBusy.value) {
        isBusy.value = true;
        final response =
            await _repository.createVisitDealer(model: stockModel.value);
        if (response.data1) {
          if (Get.isRegistered<DealerVisitListController>()) {
            Get.delete<DealerVisitListController>();
          }
          Get.toNamed(DealervisitScreen.routeName);
          AppDialog.showToast("  Created SuccessFully ");
          isBusy.value = false;
        } else {
          isBusy.value = false;
          AppDialog.showToast(response.data2);
        }
      }
    } catch (e) {
      isBusy.value = false;
      AppDialog.showToast(e.toString());
    }
  }
}
