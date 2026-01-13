// import 'package:get/get.dart';
// import 'package:flutter/material.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:hive/hive.dart';
// import 'package:prabhusteels/core/utils/app_dialogue.dart';
// import 'package:prabhusteels/core/resources/repository.dart';
// import 'package:prabhusteels/Se/feature/create_lead/model/model_district.dart';
// import 'package:prabhusteels/Se/feature/create_lead/model/model_route.dart';
// import 'package:prabhusteels/Se/feature/create_lead/view/preview_lead.dart';
// import 'package:prabhusteels/Se/feature/create_lead/model/model_leadlist.dart';
// import 'package:prabhusteels/Se/feature/create_lead/model/model_createlead.dart';
// import 'package:prabhusteels/Se/feature/create_lead/model/model_customertype.dart';
// import 'package:prabhusteels/Se/feature/all_lead/view/open_lead_list_screen.dart';
// import 'package:prabhusteels/create_order/create_lead/model/lead_hive.dart';
// import 'package:prabhusteels/Se/feature/all_lead/controller/open_lead_list_controller.dart';
// import 'package:prabhusteels/service/sync_service.dart';

// class CreateLeadController extends GetxController {
//   late final _repository = Repository();
//   int? districtId;
//   String? districtName;
//   var district = Rxn<ModelDistrict>();
//   var districtList = <ModelDistrict>[].obs;
//   var route = Rxn<ModelRoute>();
//   var routesList = <ModelRoute>[].obs;

//   var customerType = Rxn<ModelCustomerType>();
//   RxList<ModelCustomerType> customerTypeList = <ModelCustomerType>[].obs;
//   RxList<Modelleadlist> leadList = <Modelleadlist>[].obs;
//   final formKey = GlobalKey<FormState>();
//   // Store the selected LeadModel
//   Modelleadlist? selectedLead;
//   var followupdateController = TextEditingController().obs;
//   TextEditingController customerNameContoller = TextEditingController();
//   TextEditingController addressContoller = TextEditingController();
//   TextEditingController cityContoller = TextEditingController();
//   TextEditingController locationContoller = TextEditingController();
//   TextEditingController phoneContoller = TextEditingController();

//   final offlineLeadBox = Hive.box<LeadHiveModel>('offline_leads');

//   Position? position;
//   var filter = "all".obs;
//   @override
//   void onInit() {
//     clear();
//     getLeadList();
//     getCustomerType();
//     _getCurrentLocation();
//     getDistrict();
//     // saveFcm();
//     // getPackageInfo();
//     _getArguments();
//     super.onInit();
//   }

//   void _getArguments() {
//     if (Get.arguments != null) {
//       filter.value = Get.arguments["type"] ?? "All";
//     }
//   }

//   void getCustomerType() async {
//     try {
//       final response = await _repository.getCustomerType();
//       customerTypeList.value = response;
//     } catch (e) {
//       debugPrint(e.toString());
//     }
//   }

//   void getDistrict() async {
//     try {
//       final response = await _repository.getDistrict();
//       districtList.value = response;
//     } catch (e) {
//       debugPrint(e.toString());
//     }
//   }

//   void getRoute(String districtId) async {
//     try {
//       final response = await _repository.getRoutes(districtId);
//       routesList.value = response;
//       debugPrint("Routes for district $districtId: $response");
//     } catch (e) {
//       debugPrint("Error fetching routes: $e");
//     }
//   }

//   selectdistrict(ModelDistrict va) {
//     districtId = va.districtId;
//     districtName = va.districtName;
//     district.value = va;
//     // Make sure districtId is not null and then fetch routes
//     if (districtId != null) {
//       getRoute(districtId.toString());
//     }
//   }

//   selectroute(ModelRoute va) {
//     route.value = va;
//   }

//   // Future<void> createLead() async {
//   //   try {
//   //     final response = await _repository.createLead(
//   //         model: CreateLeadModel(
//   //             customerType: customerType.value?.customerTypeId ?? 0,
//   //             customerName: customerNameContoller.text,
//   //             address: addressContoller.text,
//   //             city: cityContoller.text,
//   //             location: locationContoller.text,
//   //             phone: phoneContoller.text,
//   //             districtId: district.value?.districtId ?? 0,
//   //             tripRouteId: route.value?.routeId ?? 0,
//   //             // latitude: position?.latitude,
//   //             // longitude: position?.longitude,
//   //             status: "Opened"));
//   //     if (response.data1) {
//   //       AppDialog.showSnackBar('Success', response.data2);
//   //       if (Get.isRegistered<OpenLeadListController>()) {
//   //         Get.delete<OpenLeadListController>();
//   //       }
//   //       Get.toNamed(OpenLeadListScreen.routeName,
//   //           arguments: {"type": "Opened"});
//   //     } else {
//   //       AppDialog.showSnackBar('Error', response.data2);
//   //     }
//   //   } catch (e) {
//   //     AppDialog.showSnackBar('Error', e.toString());
//   //   }
//   // }

//   Future<void> createLead() async {
//     final lead = LeadHiveModel(
//       id: DateTime.now().millisecondsSinceEpoch.toString(),
//       customerType: customerType.value?.customerTypeId ?? 0,
//       customerName: customerNameContoller.text,
//       address: addressContoller.text,
//       city: cityContoller.text,
//       location: locationContoller.text,
//       phone: phoneContoller.text,
//       districtId: district.value?.districtId ?? 0,
//       //routeId: route.value?.routeId ?? 0,
//       status: "Opened",
//       tripRouteId: route.value?.routeId ?? 0,
//       // updatedAt: DateTime.now(),
//     );

//     try {
//       // Try ONLINE first
//       final response = await _repository.createLead(
//         model: CreateLeadModel(
//           customerType: lead.customerType,
//           customerName: lead.customerName,
//           address: lead.address,
//           city: lead.city,
//           location: lead.location,
//           phone: lead.phone,
//           districtId: lead.districtId,
//           tripRouteId: lead.tripRouteId,
//           status: lead.status,
//         ),
//       );

//       if (response.data1) {
//         AppDialog.showSnackBar('Success', response.data2);
//         navigateAfterCreate();
//       } else {
//         saveOffline(lead);
//       }
//     } catch (_) {
//       // OFFLINE fallback
//       saveOffline(lead);
//     }
//   }

//   void navigateAfterCreate() {
//     if (Get.isRegistered<OpenLeadListController>()) {
//       Get.delete<OpenLeadListController>();
//     }
//     Get.toNamed(
//       OpenLeadListScreen.routeName,
//       arguments: {"type": "Opened"},
//     );
//   }

//   void saveOffline(LeadHiveModel lead) {
//     offlineLeadBox.put(lead.id, lead);

//     AppDialog.showSnackBar(
//       'Saved Offline',
//       'Lead will sync when internet is available',
//     );

//     navigateAfterCreate();
//   }

//   void getLeadList() async {
//     try {
//       debugPrint("calling Lead");
//       var response = await _repository.getLeadList();
//       debugPrint(response.toString());
//       leadList.value = response;
//       filterLeadsByStatus(filter.value);
//       debugPrint("calling lead ${leadList.toString()}");
//     } catch (_) {
//     } finally {}
//   }

//   filterLeadsByStatus(String status) {
//     debugPrint("status $status");
//     if (status == 'All') {
//       leadList.value = leadList.value;
//       debugPrint("status $status");
//     } else {
//       debugPrint("else $status");
//       // Return leads matching the given status
//       leadList.value =
//           leadList.value.where((lead) => lead.status == status).toList();
//     }
//   }

//   Future<void> _getCurrentLocation() async {
//     bool serviceEnabled;
//     LocationPermission permission;

//     // Check if location services are enabled
//     serviceEnabled = await Geolocator.isLocationServiceEnabled();
//     if (!serviceEnabled) {
//       // Location services are not enabled, don't continue
//       return;
//     }

//     // Check for location permissions
//     permission = await Geolocator.checkPermission();
//     if (permission == LocationPermission.denied) {
//       permission = await Geolocator.requestPermission();
//       if (permission == LocationPermission.denied) {
//         // Permissions are denied, don't continue
//         return;
//       }
//     }

//     if (permission == LocationPermission.deniedForever) {
//       // Permissions are denied forever, don't continue
//       return;
//     }

//     // Get the current location
//     position = await Geolocator.getCurrentPosition(
//         desiredAccuracy: LocationAccuracy.high);
//     debugPrint(
//         "lattitude : ${position?.latitude},Longitude : ${position?.longitude}");

//     // _locationMessage =
//     //     "Latitude: ${position?.latitude}, Longitude: ${position.longitude}";
//   }

//   // void continuePress() {
//   //   if (formKey.currentState?.validate() == true) {
//   //     Get.toNamed(PreviewLeadScreemn.routeName);
//   //   }
//   // }

//   void continuePress() {
//   if (formKey.currentState?.validate() != true) return;

//   final lead = LeadHiveModel(
//     id: DateTime.now().millisecondsSinceEpoch.toString(),
//     customerType: customerType.value?.customerTypeId ?? 0,
//     customerName: customerNameContoller.text,
//     address: addressContoller.text,
//     city: cityContoller.text,
//     location: locationContoller.text,
//     phone: phoneContoller.text,
//     districtId: district.value?.districtId ?? 0,
//     tripRouteId: route.value?.routeId ?? 0,
//     status: "Opened",
//     isSynced: false,
//     //updatedAt: DateTime.now(),
//   );

//   // 1️⃣ Save locally FIRST (offline-first)
//   offlineLeadBox.put(lead.id, lead);

//   // 2️⃣ Try background sync
//   Get.find<LeadSyncService>().syncLeads();

//   // 3️⃣ Navigate
//   Get.toNamed(PreviewLeadScreemn.routeName);
// }


//   clear() {
//     customerType.value = null;
//     customerTypeList.value.clear();
//     customerNameContoller.clear();
//     addressContoller.clear();
//     cityContoller.clear();
//     locationContoller.clear();
//     phoneContoller.clear();
//   }
// }
