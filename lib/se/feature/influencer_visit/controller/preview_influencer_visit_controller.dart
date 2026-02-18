import 'package:get/get.dart';
import 'package:flutter/widgets.dart';
import 'package:prabhusteels/core/resources/repository.dart';
import 'package:prabhusteels/core/utils/app_dialogue.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_dealer.dart';
import 'package:prabhusteels/Se/feature/influencer_visit/model/model_createinfluencervisitopen.dart';
import 'package:prabhusteels/Se/feature/influencer_visit/controller/influencervisit_list_controller.dart';
import 'package:prabhusteels/Se/feature/influencer_visit/model/model_createinfluencervisitfollowup.dart';
import 'package:prabhusteels/Se/feature/influencer_visit/model/model_createinfluencervisitlost.dart';
import 'package:prabhusteels/Se/feature/influencer_visit/model/model_createinfluencervisitwon.dart';
import 'package:prabhusteels/Se/feature/influencer_visit/view/influencer_visit_list_screen.dart';

class PreviewCreateInfluencerController extends GetxController {
  
  late final _repository = Repository();
  var selectedType = "".obs;
  var customTypeName = "".obs;
  var orderType = "".obs;
  var paymentType = "".obs;
  var quantity = "".obs;
  var balanceDealVolume = "0.00".obs;
  var delearModel = DealerModel().obs;
  var openModel = ModelCreateInfluencerVisitOpen().obs;
  var followUpModel = ModelCreateInfluencerVisitFollowup().obs;
  var wonModel = ModelCreateInfluencerVisitWon().obs;
  var lost = ModelCreateInfluencerVisitLost().obs;

  @override
  void onInit() {
    _getArguments();
    super.onInit();
  }

  var isBusy = false.obs;
  void _getArguments() {
    final args = Get.arguments;
    debugPrint("payment_type${args["payment_type"]}...${args["dealer"]}");
    if (Get.arguments != null) {
      openModel.value =
          Get.arguments["open"] ?? ModelCreateInfluencerVisitOpen();
      followUpModel.value =
          Get.arguments["follow"] ?? ModelCreateInfluencerVisitFollowup();
      wonModel.value = Get.arguments["won"] ?? ModelCreateInfluencerVisitWon();
      lost.value = Get.arguments["lost"] ?? ModelCreateInfluencerVisitLost();
      selectedType.value = Get.arguments["type"] ?? "";
      if (args.containsKey("orderType")) {
        orderType.value = args["orderType"] ?? "";
      }
      delearModel.value = args["dealer"] ?? DealerModel();

      if (args.containsKey("payment_type")) {
        paymentType.value = args["payment_type"] ?? "";
      }

      if (args.containsKey("quantity")) {
        quantity.value = args["quantity"] ?? "";
      }

      if (args.containsKey("customer_type")) {
        customTypeName.value = args["customer_type"] ?? "";
      }
      if (args.containsKey("quantity") && args.containsKey("won")) {
        quantity.value = args["quantity"] ?? "0";

        final won = args["won"] as ModelCreateInfluencerVisitWon;
        wonModel.value = won;
        final totalDealVolume =
            double.tryParse(won.totalDealVolume ?? "0") ?? 0;
        final totalQty = double.tryParse(quantity.value) ?? 0;

        balanceDealVolume.value =
            (totalDealVolume - totalQty).toStringAsFixed(2);
      }
    }
  }

  Future<void> createPreviewIfluecer(dynamic data) async {
    try {
      if (!isBusy.value) {
        isBusy.value = true;
        final response = await _repository.Createinfluencer(model: data);
        if (response.data1) {
          if (Get.isRegistered<InfluencerVisitListController>()) {
            Get.delete<InfluencerVisitListController>();
          }
          Get.toNamed(InfluencerVisitScreen.routeName);
          AppDialog.showToast(" Influecer Created SuccessFully ");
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
