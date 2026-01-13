// class Modelleadlist {
//   Modelleadlist({
//     this.id,
//     this.status,
//     this.customerName,
//     this.customerType,
//     this.district,
//     this.routeName,
//     this.locationName,
//     this.createdAt,
//     this.updatedAt,
//     this.followUpDate,
//     this.email,
//     this.phone,
//     this.address,
//   });

//   final int? id;
//   final String? status;
//   final String? customerName;
//   final CustomerType? customerType;
//   final CustomerType? district;
//   final dynamic routeName;
//   final String? locationName;
//   final String? createdAt;
//   final String? updatedAt;
//   final DateTime? followUpDate;
//   final String? email;
//   final String? phone;
//   final String? address;

//   Modelleadlist copyWith({
//     int? id,
//     String? status,
//     String? customerName,
//     CustomerType? customerType,
//     CustomerType? district,
//     dynamic routeName,
//     String? locationName,
//     String? createdAt,
//     String? updatedAt,
//     DateTime? followUpDate,
//     String? email,
//     String? phone,
//     String? address,
//   }) {
//     return Modelleadlist(
//       id: id ?? this.id,
//       status: status ?? this.status,
//       customerName: customerName ?? this.customerName,
//       customerType: customerType ?? this.customerType,
//       district: district ?? this.district,
//       routeName: routeName ?? this.routeName,
//       locationName: locationName ?? this.locationName,
//       createdAt: createdAt ?? this.createdAt,
//       updatedAt: updatedAt ?? this.updatedAt,
//       followUpDate: followUpDate ?? this.followUpDate,
//       email: email ?? this.email,
//       phone: phone ?? this.phone,
//       address: address ?? this.address,
//     );
//   }

//   factory Modelleadlist.fromJson(Map<String, dynamic> json) {
//     return Modelleadlist(
//       id: json["id"],
//       status: json["status"],
//       customerName: json["customer_name"],
//       customerType: json["customer_type"] == null
//           ? null
//           : CustomerType.fromJson(json["customer_type"]),
//       district: json["district"] == null
//           ? null
//           : CustomerType.fromJson(json["district"]),
//       routeName: json["route_name"],
//       locationName: json["location"],
//       createdAt: json["created_at"] ?? "",
//       updatedAt: json["updated_at"] ?? "",
//       followUpDate: DateTime.tryParse(json["follow_up_date"] ?? ""),
//       email: json["email"],
//       phone: json["phone"],
//       address: json["address"],
//     );
//   }
// }

// class CustomerType {
//   CustomerType({
//     this.id,
//     this.name,
//   });

//   final int? id;
//   final String? name;

//   CustomerType copyWith({
//     int? id,
//     String? name,
//   }) {
//     return CustomerType(
//       id: id ?? this.id,
//       name: name ?? this.name,
//     );
//   }

//   factory CustomerType.fromJson(Map<String, dynamic> json) {
//     return CustomerType(
//       id: json["id"],
//       name: json["name"],
//     );
//   }
//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'name': name,
//     };
//   }
// }
