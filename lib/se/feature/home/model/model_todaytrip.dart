class Modeldashboardtodayroute {
  Modeldashboardtodayroute({
    required this.employeeId,
    required this.tripRouteId,
    required this.routeName,
    required this.assignDate,
    required this.locationName,
    required this.status,
  });

  final int employeeId;
  final int tripRouteId;
  final String routeName;
  final DateTime? assignDate;
  final String locationName;
  final String status;

  Modeldashboardtodayroute copyWith({
    int? employeeId,
    int? tripRouteId,
    String? routeName,
    DateTime? assignDate,
    String? locationName,
    String? status,
  }) {
    return Modeldashboardtodayroute(
      employeeId: employeeId ?? this.employeeId,
      tripRouteId: tripRouteId ?? this.tripRouteId,
      routeName: routeName ?? this.routeName,
      assignDate: assignDate ?? this.assignDate,
      locationName: locationName ?? this.locationName,
      status: status ?? this.status,
    );
  }

  factory Modeldashboardtodayroute.fromJson(Map<String, dynamic> json) {
    return Modeldashboardtodayroute(
      employeeId: json["employee_id"] ?? 0,
      tripRouteId: json["trip_route_id"] ?? 0,
      routeName: json["route_name"] ?? "",
      assignDate: DateTime.tryParse(json["assign_date"] ?? ""),
      locationName: json["location_name"] ?? "",
      status: json["status"] ?? "",
    );
  }

  Map<String, dynamic> toJson() => {
        "employee_id": employeeId,
        "trip_route_id": tripRouteId,
        "route_name": routeName,
        "assign_date":
            "${assignDate?.year.toString().padLeft(4, '0')}-${assignDate?.month.toString().padLeft(2, '0')}-${assignDate?.day.toString().padLeft(2, '0')}",
        "location_name": locationName,
        "status": status,
      };

  @override
  String toString() {
    return "$employeeId, $tripRouteId, $routeName, $assignDate, $locationName, $status, ";
  }
}

