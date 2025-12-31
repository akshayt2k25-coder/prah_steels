class Modeltodayrouteschedule {
  Modeltodayrouteschedule({
    this.day,
    this.routeName,
    this.locations,
    this.customers,
  });

  final String? day;
  final String? routeName;
  final List<String>? locations;
  final List<Customers>? customers;

  Modeltodayrouteschedule copyWith({
    String? day,
    String? routeName,
    List<String>? locations,
    List<Customers>? customers,
  }) {
    return Modeltodayrouteschedule(
      day: day ?? this.day,
      routeName: routeName ?? this.routeName,
      locations: locations ?? this.locations,
      customers: customers ?? this.customers,
    );
  }

  factory Modeltodayrouteschedule.fromJson(Map<String, dynamic> json) {
    return Modeltodayrouteschedule(
      day: json["day"],
      routeName: json["route_name"],
      locations: json["locations"] == null
          ? []
          : List<String>.from(json["locations"].map((x) => x.toString())),
      customers: json["customers"] == null
          ? []
          : List<Customers>.from(
              json["customers"]!.map((x) => Customers.fromJson(x))),
    );
  }

  Map<String, dynamic> toJson() => {
        "day": day,
        "route_name": routeName,
        "locations": locations,
        "customers": customers?.map((x) => x?.toJson()).toList(),
      };

  @override
  String toString() {
    return "$day, $routeName, $locations, $customers, ";
  }
}

class Customers {
  Customers({
    this.id,
    this.customerName,
    this.location,
    this.customerType,
    this.scheduled,
    this.customerId,
    this.status,
  });

  final int? id;
  final String? customerName;
  final String? location;
  final String? customerType;
  final bool? scheduled;
  final dynamic customerId;
  final String? status;

  Customers copyWith({
    int? id,
    String? customerName,
    String? location,
    String? customerType,
    bool? scheduled,
    dynamic? customerId,
    String? status,
  }) {
    return Customers(
      id: id ?? this.id,
      customerName: customerName ?? this.customerName,
      location: location ?? this.location,
      customerType: customerType ?? this.customerType,
      scheduled: scheduled ?? this.scheduled,
      customerId: customerId ?? this.customerId,
      status: status ?? this.status,
    );
  }

  factory Customers.fromJson(Map<String, dynamic> json) {
    return Customers(
      id: json["id"],
      customerName: json["customer_name"],
      location: json["location"],
      customerType: json["customer_type"],
      scheduled: json["scheduled"],
      customerId: json["customer_id"],
      status: json["status"],
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "customer_name": customerName,
        "location": location,
        "customer_type": customerType,
        "scheduled": scheduled,
        "customer_id": customerId,
        "status": status,
      };

  @override
  String toString() {
    return "$id, $customerName, $location, $customerType, $scheduled, $customerId, $status, ";
  }
}
