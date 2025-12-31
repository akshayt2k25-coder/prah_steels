// class ModelLeaveentry {
//     ModelLeaveentry({
//         required this.id,
//         required this.customerType,
//         required this.customerName,
//         required this.email,
//         required this.phone,
//         required this.address,
//         required this.instructions,
//         required this.recordDetails,
//         required this.attachments,
//         required this.latitude,
//         required this.longitude,
//         required this.status,
//         required this.createdBy,
//         required this.createdAt,
//         required this.updatedAt,
//     });

//     final int id;
//     final CustomerType? customerType;
//     final String customerName;
//     final String email;
//     final String phone;
//     final String address;
//     final String instructions;
//     final String recordDetails;
//     final List<String> attachments;
//     final String latitude;
//     final String longitude;
//     final String status;
//     final int createdBy;
//     final DateTime? createdAt;
//     final DateTime? updatedAt;

//     ModelLeaveentry copyWith({
//         int? id,
//         CustomerType? customerType,
//         String? customerName,
//         String? email,
//         String? phone,
//         String? address,
//         String? instructions,
//         String? recordDetails,
//         List<String>? attachments,
//         String? latitude,
//         String? longitude,
//         String? status,
//         int? createdBy,
//         DateTime? createdAt,
//         DateTime? updatedAt,
//     }) {
//         return ModelLeaveentry(
//             id: id ?? this.id,
//             customerType: customerType ?? this.customerType,
//             customerName: customerName ?? this.customerName,
//             email: email ?? this.email,
//             phone: phone ?? this.phone,
//             address: address ?? this.address,
//             instructions: instructions ?? this.instructions,
//             recordDetails: recordDetails ?? this.recordDetails,
//             attachments: attachments ?? this.attachments,
//             latitude: latitude ?? this.latitude,
//             longitude: longitude ?? this.longitude,
//             status: status ?? this.status,
//             createdBy: createdBy ?? this.createdBy,
//             createdAt: createdAt ?? this.createdAt,
//             updatedAt: updatedAt ?? this.updatedAt,
//         );
//     }

//     factory ModelLeaveentry.fromJson(Map<String, dynamic> json){ 
//         return ModelLeaveentry(
//             id: json["id"] ?? 0,
//             customerType: json["customer_type"] == null ? null : CustomerType.fromJson(json["customer_type"]),
//             customerName: json["customer_name"] ?? "",
//             email: json["email"] ?? "",
//             phone: json["phone"] ?? "",
//             address: json["address"] ?? "",
//             instructions: json["instructions"] ?? "",
//             recordDetails: json["record_details"] ?? "",
//             attachments: json["attachments"] == null ? [] : List<String>.from(json["attachments"]!.map((x) => x)),
//             latitude: json["latitude"] ?? "",
//             longitude: json["longitude"] ?? "",
//             status: json["status"] ?? "",
//             createdBy: json["created_by"] ?? 0,
//             createdAt: DateTime.tryParse(json["created_at"] ?? ""),
//             updatedAt: DateTime.tryParse(json["updated_at"] ?? ""),
//         );
//     }

//     Map<String, dynamic> toJson() => {
//         "id": id,
//         "customer_type": customerType?.toJson(),
//         "customer_name": customerName,
//         "email": email,
//         "phone": phone,
//         "address": address,
//         "instructions": instructions,
//         "record_details": recordDetails,
//         "attachments": attachments.map((x) => x).toList(),
//         "latitude": latitude,
//         "longitude": longitude,
//         "status": status,
//         "created_by": createdBy,
//         "created_at": createdAt?.toIso8601String(),
//         "updated_at": updatedAt?.toIso8601String(),
//     };

//     @override
//     String toString(){
//         return "$id, $customerType, $customerName, $email, $phone, $address, $instructions, $recordDetails, $attachments, $latitude, $longitude, $status, $createdBy, $createdAt, $updatedAt, ";
//     }
// }

// class CustomerType {
//     CustomerType({
//         required this.id,
//         required this.name,
//         required this.createdAt,
//         required this.updatedAt,
//     });

//     final int id;
//     final String name;
//     final dynamic createdAt;
//     final dynamic updatedAt;

//     CustomerType copyWith({
//         int? id,
//         String? name,
//         dynamic createdAt,
//         dynamic updatedAt,
//     }) {
//         return CustomerType(
//             id: id ?? this.id,
//             name: name ?? this.name,
//             createdAt: createdAt ?? this.createdAt,
//             updatedAt: updatedAt ?? this.updatedAt,
//         );
//     }

//     factory CustomerType.fromJson(Map<String, dynamic> json){ 
//         return CustomerType(
//             id: json["id"] ?? 0,
//             name: json["name"] ?? "",
//             createdAt: json["created_at"],
//             updatedAt: json["updated_at"],
//         );
//     }

//     Map<String, dynamic> toJson() => {
//         "id": id,
//         "name": name,
//         "created_at": createdAt,
//         "updated_at": updatedAt,
//     };

//     @override
//     String toString(){
//         return "$id, $name, $createdAt, $updatedAt, ";
//     }
// }
