class Modeltodayroutelist {
  Modeltodayroutelist(
      {this.day,
      this.date,
      this.routeName,
      this.locations,
      this.customers,
      this.assignedRouteId,
      this.employeeId});

  final String? day;
  final String? date;
  final String? routeName;
  final int? assignedRouteId;
  final int? employeeId;
  final List<String>? locations;
  final List<Customer>? customers;

  Modeltodayroutelist copyWith(
      {String? day,
      String? date,
      String? routeName,
      bool? rescheduled,
      List<String>? locations,
      List<Customer>? customers,
      int? employeeId,
      int? assignRouteId}) {
    return Modeltodayroutelist(
      day: day ?? this.day,
      date: date ?? this.date,
      assignedRouteId: assignRouteId ?? this.assignedRouteId,
      routeName: routeName ?? this.routeName,
      locations: locations ?? this.locations,
      customers: customers ?? this.customers,
      employeeId: employeeId ?? this.employeeId,
    );
  }

  factory Modeltodayroutelist.fromJson(Map<String, dynamic> json) {
    return Modeltodayroutelist(
      day: json["day"],
      date: json["date"],
      routeName: json["route_name"],
      assignedRouteId: json["assigned_route_id"],
      locations: json["locations"] == null
          ? []
          : List<String>.from(json["locations"]!.map((x) => x)),
      customers: json["customers"] == null
          ? []
          : List<Customer>.from(
              json["customers"]!.map((x) => Customer.fromJson(x))),
    );
  }

  Map<String, dynamic> toJson() => {
        "day": day,
        "date": date,
        "route_name": routeName,
        "locations": locations?.map((x) => x).toList(),
        "customers": customers?.map((x) => x?.toJson()).toList(),
        "assigned_route_id": assignedRouteId
      };

  @override
  String toString() {
    return "$day, $date, $routeName, $locations, $customers,$assignedRouteId ";
  }
}

class Customer {
  Customer({
    required this.id,
    required this.customerName,
    required this.location,
    required this.customerType,
    this.reShedule,
    this.customerId,
    this.status,
  });

  final int? id;
  final String? customerName;
  final String? location;
  final String? customerType;
  final bool? reShedule;
  final int? customerId;
  final String? status;

  Customer copyWith(
      {int? id,
      String? customerName,
      String? location,
      String? customerType,
      bool? reShedule,
      int? customerId,
      String? status}) {
    return Customer(
        id: id ?? this.id,
        customerName: customerName ?? this.customerName,
        location: location ?? this.location,
        customerType: customerType ?? this.customerType,
        reShedule: reShedule ?? this.reShedule,
        customerId: customerId ?? this.customerId,
        status: status ?? this.status);
  }

  factory Customer.fromJson(Map<String, dynamic> json) {
    return Customer(
        id: json["id"],
        customerName: json["customer_name"],
        location: json["location"],
        customerType: json["customer_type"],
        reShedule: json["scheduled"],
        customerId: json["customer_id"],
        status: json["status"]);
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "customer_name": customerName,
        "location": location,
        "customer_type": customerType,
        "scheduled": reShedule,
        "customer_id": customerId,
        "status": status
      };

  @override
  String toString() {
    return "$id, $customerName, $location, $customerType, ";
  }
}
