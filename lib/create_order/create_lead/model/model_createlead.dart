// import 'package:prabhusteels/create_order/create_lead/model/lead_hive.dart';

// class CreateLead {
//   CreateLead({
//     required this.customerType,
//     required this.customerName,
//     required this.address,
//     required this.phone,
//     required this.city,
//     required this.location,
//     required this.districtId,
//     required this.tripRouteId,
//     required this.status,
//   });

//   final int customerType;
//   final String customerName;
//   final String address;
//   final String phone;
//   final String city;
//   final String location;
//   final int districtId;
//   final int tripRouteId;
//   final String status;

//   // Factory to create from Hive OrderModel
//   factory CreateLead.fromOrder(LeadHiveModel order) {
//     return CreateLead(
//       customerType: order.customerType, // ensure your OrderModel has this field
//       customerName: order.customerName,
//       address: order.address,
//       phone: order.phone,
//       city: order.city,
//       location: order.location,
//       districtId: order.districtId,
//       tripRouteId: order.tripRouteId,
//       status: order.status,
//     );
//   }

//   // -------------------- Add toJson --------------------
//   Map<String, dynamic> toJson() {
//     return {
//       "customer_type": customerType,
//       "customer_name": customerName,
//       "address": address,
//       "phone": phone,
//       "city": city,
//       "location": location,
//       "district_id": districtId,
//       "assigned_route_id": tripRouteId,
//       "status": status,
//     };
//   }
//   // -----------------------------------------------------

//   // Optional: copyWith
//   CreateLead copyWith({
//     int? customerType,
//     String? customerName,
//     String? address,
//     String? phone,
//     String? city,
//     String? location,
//     int? districtId,
//     int? tripRouteId,
//     String? status,
//   }) {
//     return CreateLead(
//       customerType: customerType ?? this.customerType,
//       customerName: customerName ?? this.customerName,
//       address: address ?? this.address,
//       phone: phone ?? this.phone,
//       city: city ?? this.city,
//       location: location ?? this.location,
//       districtId: districtId ?? this.districtId,
//       tripRouteId: tripRouteId ?? this.tripRouteId,
//       status: status ?? this.status,
//     );
//   }

//   @override
//   String toString() {
//     return "$customerType, $customerName, $address, $phone, $city, $location, $districtId, $tripRouteId, $status";
//   }
// }
