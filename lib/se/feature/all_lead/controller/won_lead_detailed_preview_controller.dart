import 'package:get/get.dart';
import 'package:prabhusteels/core/resources/repository.dart';
import 'package:prabhusteels/core/utils/app_dialogue.dart';
import 'package:prabhusteels/Se/feature/home/screens/home_screen.dart';
import 'package:prabhusteels/Se/feature/all_lead/model/model_lead_update.dart';
import 'package:prabhusteels/Se/feature/all_lead/controller/open_lead_list_controller.dart';
import 'package:prabhusteels/Se/feature/all_lead/controller/won_lead_list_controller.dart';

class WonLeadDetailedPreviewController extends GetxController {
  int? productId;
  String? productName;
  var isEdit = false.obs;
  bool isAdded = false;
  RxBool isPreview = false.obs;
  var selectedId = "";
  var status = "Won".obs;
  var customerName = "".obs;
  late final _repository = Repository();
  var leadupdate = ModelLeadUpdate().obs;
  
  @override
  void onInit() {
    _getArguments();
    super.onInit();
  }

  void _getArguments() {
    print("calling");
    if (Get.arguments != null) {
      isEdit.value = Get.arguments["isEdit"] ?? false;
      selectedId = Get.arguments["id"] ?? "";
      customerName.value = Get.arguments["name"] ?? "";
      if (Get.arguments.containsKey("data") && Get.arguments["data"] != null) {
        leadupdate.value = Get.arguments["data"];
      } else {
        leadupdate.value = ModelLeadUpdate();
      }
    }
  }

  void Sumbit() async {
    try{
      
    }catch(e){

    }
    final response =
        await _repository.upDateLead(id: selectedId, model: leadupdate.value);
    if (response.data1) {
      AppDialog.showSnackBar('Success', response.data2);
      if (Get.isRegistered<WonLeadListController>()) {
        Get.delete<WonLeadListController>();
      }
          if (Get.isRegistered<OpenLeadListController>()) {
        Get.delete<OpenLeadListController>();
      }
      Get.toNamed(HomeScreen.routeName, arguments: {"type": "Won"});
    } else {
      AppDialog.showSnackBar('error', response.data2);
    }
  }
}
