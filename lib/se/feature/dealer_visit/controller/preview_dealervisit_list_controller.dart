import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/core/resources/repository.dart';
import 'package:prabhusteels/Se/feature/dealer_visit/model/model_previewdealervisit.dart';

class PreviewDealerVisitController extends GetxController {
  late final _repository = Repository();
  var Viewdealervisit = ModelViewdealervisit().obs;
  String selecetdId = '';
  @override
  void onInit() {
    _getArguments();
    super.onInit();
  }

  void _getArguments() {
    debugPrint("calling");
    if (Get.arguments != null) {
      selecetdId = Get.arguments["dealer_visit_id"];
      viewdealerorderdetailedscreen(selecetdId);
    }
  }

  void viewdealerorderdetailedscreen(String id) async {
    try {
      debugPrint("calling dealer order detailed screen");
      var response = await _repository.Viewdealerlist(id);
      debugPrint("THE ERESPONSE IS HERE${response}");
      Viewdealervisit.value = response;
      debugPrint(
          "calling dealer order detailed screen${Viewdealervisit.value}");
    } catch (_) {
    } finally {}
  }
}
