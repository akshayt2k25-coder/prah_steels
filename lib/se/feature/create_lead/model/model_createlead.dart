class CreateLeadModel {
  CreateLeadModel({
    required this.customerType,
    required this.customerName,
    required this.address,
    required this.phone,
    required this.city,
    required this.location,
    required this.districtId,
    required this.tripRouteId,
    required this.status,
  });

  final int customerType;
  final String customerName;
  final String address;
  final String phone;
  final String city;
  final String location;
  final int districtId;
  final int tripRouteId;
  final String status;

  CreateLeadModel copyWith({
    int? customerType,
    String? customerName,
    String? address,
    String? phone,
    String? city,
    String? location,
    int? districtId,
    int? tripRouteId,
    String? status,
  }) {
    return CreateLeadModel(
      customerType: customerType ?? this.customerType,
      customerName: customerName ?? this.customerName,
      address: address ?? this.address,
      phone: phone ?? this.phone,
      city: city ?? this.city,
      location: location ?? this.location,
      districtId: districtId ?? this.districtId,
      tripRouteId: tripRouteId ?? this.tripRouteId,
      status: status ?? this.status,
    );
  }

  factory CreateLeadModel.fromJson(Map<String, dynamic> json) {
    return CreateLeadModel(
      customerType: json["customer_type"] ?? 0,
      customerName: json["customer_name"] ?? "",
      address: json["address"] ?? "",
      phone: json["phone"] ?? "",
      city: json["city"] ?? "",
      location: json["location"] ?? "",
      districtId: json["district_id"] ?? 0,
      tripRouteId: json["assigned_route_id"] ?? 0,
      status: json["status"] ?? "",
    );
  }

  Map<String, dynamic> toJson() => {
        "customer_type": customerType,
        "customer_name": customerName,
        "address": address,
        "phone": phone,
        "city": city,
        "location": location,
        "district_id": districtId,
        "assigned_route_id": tripRouteId,
        "status": status,
      };

  @override
  String toString() {
    return "$customerType, $customerName, $address, $phone, $city, $location, $districtId, $tripRouteId, $status, ";
  }
}
