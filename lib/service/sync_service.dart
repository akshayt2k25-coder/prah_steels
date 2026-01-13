// import 'package:get/get.dart';
// import 'package:hive/hive.dart';
// import 'package:prabhusteels/core/resources/repository.dart';
// import 'package:prabhusteels/create_order/create_lead/model/model_createlead.dart';
// import 'package:prabhusteels/create_order/create_lead/model/lead_hive.dart';

// // class SyncService extends GetxService {
// //   final box = Hive.box<LeadHiveModel>('orders');
// //   final Repository _repository = Get.find<Repository>();

// //   Future<void> syncOrders() async {
// //     final unsyncedOrders = box.values.where((o) => !o.isSynced).toList();

// //     for (var order in unsyncedOrders) {
// //       try {
// //         final leadModel = CreateLead.fromOrder(order);

// //         final response = await _repository.create(model: leadModel);

// //         if (response.data1) {
// //           order.isSynced = true;
// //           await order.save();
// //         } else {
// //           print("Failed to sync order: ${response.data1}");
// //         }
// //       } catch (e) {
// //         print("Error syncing order: $e");
// //         // Keep unsynced for retry
// //       }
// //     }
// //   }
// // }

// class LeadSyncService extends GetxService {
//   final box = Hive.box<LeadHiveModel>('offline_leads');

//   Future<void> syncLeads() async {
//     final unsynced = box.values.where((e) => !e.isSynced).toList();

//     for (var lead in unsynced) {
//       try {
//         await Repository().create(
//           model: CreateLead(
//             customerType: lead.customerType,
//             customerName: lead.customerName,
//             address: lead.address,
//             city: lead.city,
//             location: lead.location,
//             phone: lead.phone,
//             districtId: lead.districtId,
//             tripRouteId: lead.tripRouteId,
//             status: lead.status,
//           ),
//         );

//         // ✔ Mark synced
//         lead.isSynced = true;
//         //  lead.updatedAt = DateTime.now();
//         await lead.save();
//       } catch (_) {
//         // retry later
//       }
//     }
//   }
// }
