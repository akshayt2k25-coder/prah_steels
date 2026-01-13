// class ModelCustomerType {
//   ModelCustomerType({
//     required this.customerTypeId,
//     required this.customerTypeName,
//   });

//   final int customerTypeId;
//   final String customerTypeName;

//   ModelCustomerType copyWith({
//     int? customerTypeId,
//     String? customerTypeName,
//   }) {
//     return ModelCustomerType(
//       customerTypeId: customerTypeId ?? this.customerTypeId,
//       customerTypeName: customerTypeName ?? this.customerTypeName,
//     );
//   }

//   factory ModelCustomerType.fromJson(Map<String, dynamic> json) {
//     return ModelCustomerType(
//       customerTypeId: json["customer_type_id"] ?? 0,
//       customerTypeName: json["customer_type_name"] ?? "",
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       "customer_type_id": customerTypeId,
//       "customer_type_name": customerTypeName,
//     };
//   }

//   @override
//   String toString() =>
//       'ModelCustomerType(customerTypeId: $customerTypeId, customerTypeName: $customerTypeName)';

//   @override
//   bool operator ==(Object other) =>
//       identical(this, other) ||
//       other is ModelCustomerType &&
//           runtimeType == other.runtimeType &&
//           customerTypeId == other.customerTypeId &&
//           customerTypeName == other.customerTypeName;

//   @override
//   int get hashCode => customerTypeId.hashCode ^ customerTypeName.hashCode;
// }
