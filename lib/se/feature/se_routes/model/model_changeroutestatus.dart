class Modelchangerouteschedule {
  Modelchangerouteschedule({
    required this.assignRouteId,
    required this.employeeId,
    required this.tripRouteId,
    required this.assignDate,
    required this.subLocations,
  });

  final int assignRouteId;
  final int employeeId;
  final int tripRouteId;
  final DateTime? assignDate;
  final List<SubLocation> subLocations;

  Modelchangerouteschedule copyWith({
    int? assignRouteId,
    int? employeeId,
    int? tripRouteId,
    DateTime? assignDate,
    List<SubLocation>? subLocations,
  }) {
    return Modelchangerouteschedule(
      assignRouteId: assignRouteId ?? this.assignRouteId,
      employeeId: employeeId ?? this.employeeId,
      tripRouteId: tripRouteId ?? this.tripRouteId,
      assignDate: assignDate ?? this.assignDate,
      subLocations: subLocations ?? this.subLocations,
    );
  }

  factory Modelchangerouteschedule.fromJson(Map<String, dynamic> json) {
    return Modelchangerouteschedule(
      assignRouteId: json["assign_route_id"] ?? 0,
      employeeId: json["employee_id"] ?? 0,
      tripRouteId: json["trip_route_id"] ?? 0,
      assignDate: DateTime.tryParse(json["assign_date"] ?? ""),
      subLocations: json["sub_locations"] == null
          ? []
          : List<SubLocation>.from(
              json["sub_locations"]!.map((x) => SubLocation.fromJson(x))),
    );
  }

  Map<String, dynamic> toJson() => {
        "assign_route_id": assignRouteId,
        "employee_id": employeeId,
        "trip_route_id": tripRouteId,
        "assign_date":
            "${assignDate?.year.toString().padLeft(4, '0')}-${assignDate?.month.toString().padLeft(2, '0')}-${assignDate?.day.toString().padLeft(2, '0')}",
        "sub_locations": subLocations.map((x) => x?.toJson()).toList(),
      };

  @override
  String toString() {
    return "$assignRouteId, $employeeId, $tripRouteId, $assignDate, $subLocations, ";
  }
}

class SubLocation {
  SubLocation({
    required this.pointName,
    required this.status,
  });

  final String pointName;
  final String status;

  SubLocation copyWith({
    String? pointName,
    String? status,
  }) {
    return SubLocation(
      pointName: pointName ?? this.pointName,
      status: status ?? this.status,
    );
  }

  factory SubLocation.fromJson(Map<String, dynamic> json) {
    return SubLocation(
      pointName: json["point_name"] ?? "",
      status: json["status"] ?? "",
    );
  }

  Map<String, dynamic> toJson() => {
        "point_name": pointName,
        "status": status,
      };

  @override
  String toString() {
    return "$pointName, $status, ";
  }
}
