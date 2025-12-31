import 'package:get/get.dart';
import 'package:prabhusteels/core/resources/repository.dart';
import 'package:prabhusteels/Se/feature/dealer_visit/model/model_dealervisit_list.dart';

class DealerVisitListController extends GetxController {
  late final _repository = Repository();
  RxList<ModelDealervisitlist> dealervisitList = <ModelDealervisitlist>[].obs;

  @override
  void onInit() {
    getdealervisit();
    super.onInit();
  }

  void getdealervisit({String? searchkey}) async {
    try {
      var response = await _repository.getdealervisitlist();
      dealervisitList.value = response;
    } catch (_) {
    } finally {}
  }
}
