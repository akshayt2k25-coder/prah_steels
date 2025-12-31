import 'package:get/get.dart';
import 'package:prabhusteels/core/resources/repository.dart';
import 'package:prabhusteels/core/utils/app_dialogue.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_dealer.dart';
import 'package:prabhusteels/Se/feature/create_lead/model/model_leadlist.dart';
import 'package:prabhusteels/Se/feature/all_order/view/all_order_list_screen.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_createorder.dart';
import 'package:prabhusteels/Se/feature/all_order/controller/all_order_controller.dart';

class PreviewController extends GetxController {
  late final _repository = Repository();
  var leadModel = Modelleadlist().obs;
  var createOrderModel = CreateOrderModel().obs;
  var delearModel = DealerModel().obs;
  var customTypeName = "".obs;
  var orderType = "".obs;
  var paymentType = "".obs;
  var quantity = "".obs;
  var isBusy = false.obs;

  bool get hasExtraVehicleInfo {
    final order = createOrderModel.value;
    return (order.vehicleNumber?.trim().isNotEmpty ?? false) ||
        (order.driverName?.trim().isNotEmpty ?? false) ||
        (order.driverPhone?.trim().isNotEmpty ?? false);
  }

  String get vehicleTypeText =>
      createOrderModel.value.vehicleType?.trim() ?? "";

  String get vehicleNumberText =>
      createOrderModel.value.vehicleNumber?.trim() ?? "";

  String get driverNameText =>
      createOrderModel.value.driverName?.trim() ?? "";

  String get driverPhoneText =>
      createOrderModel.value.driverPhone?.trim() ?? "";

  @override
  void onInit() {
    _getArguments();
    super.onInit();
  }

  void _getArguments() {
    if (Get.arguments != null) {
      orderType.value = Get.arguments["orderType"] ?? "";
      customTypeName.value = Get.arguments["customer_type"] ?? "";
      leadModel.value = Get.arguments["Lead"] ?? Modelleadlist();
      delearModel.value = Get.arguments["dealer"] ?? DealerModel();
      paymentType.value = Get.arguments["payment_type"] ?? "";
      quantity.value = Get.arguments["quantity"] ?? "";
      createOrderModel.value =
          Get.arguments["create_model"] ?? CreateOrderModel();
    }
  }

  Future<void> createOrder() async {
    try {
      if (!isBusy.value) {
        isBusy.value = true;
        final response =
            await _repository.createOrder(model: createOrderModel.value);
        if (response.data1) {
          if (Get.isRegistered<AllorderController>()) {
            Get.delete<AllorderController>();
          }
          Get.toNamed(AllOdersListScreen.routeName);
          AppDialog.showToast(" Order Created SuccessFully ");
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
