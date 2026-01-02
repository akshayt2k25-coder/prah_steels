import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:prabhusteels/core/resources/repository.dart';
import 'package:prabhusteels/create_order/create_lead/model/model_createlead.dart';
import 'package:prabhusteels/create_order/create_lead/model/lead_hive.dart';

class SyncService extends GetxService {
  final box = Hive.box<LeadHiveModel>('orders');
  final Repository _repository = Get.find<Repository>();

  Future<void> syncOrders() async {
    final unsyncedOrders = box.values.where((o) => !o.isSynced).toList();

    for (var order in unsyncedOrders) {
      try {
        final leadModel = CreateLead.fromOrder(order);

        final response = await _repository.create(model: leadModel);

        if (response.data1) {
          order.isSynced = true;
          await order.save();
        } else {
          print("Failed to sync order: ${response.data1}");
        }
      } catch (e) {
        print("Error syncing order: $e");
        // Keep unsynced for retry
      }
    }
  }
}
