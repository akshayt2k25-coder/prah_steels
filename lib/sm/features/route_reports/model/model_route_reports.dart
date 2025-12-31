class Modelsmroutereport {
  Modelsmroutereport({
    this.id,
    this.routeName,
    this.locations,
    this.day,
    this.assignDate,
    this.status,
  });

  final int? id;
  final String? routeName;
  final List<String>? locations;
  final String? day;
  final String? assignDate;
  final String? status;

  Modelsmroutereport copyWith({
    int? id,
    String? routeName,
    List<String>? locations,
    String? day,
    String? assignDate,
    String? status,
  }) {
    return Modelsmroutereport(
      id: id ?? this.id,
      routeName: routeName ?? this.routeName,
      locations: locations ?? this.locations,
      day: day ?? this.day,
      assignDate: assignDate ?? this.assignDate,
      status: status ?? this.status,
    );
  }

  factory Modelsmroutereport.fromJson(Map<String, dynamic> json) {
    return Modelsmroutereport(
      id: json["id"],
      routeName: json["route_name"],
      locations: json["locations"] == null
          ? null
          : List<String>.from(json["locations"]!.map((x) => x)),
      day: json["day"],
      assignDate: json["assign_date"],
      status: json["status"],
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "route_name": routeName,
        "locations": locations?.map((x) => x).toList(),
        "day": day,
        "assign_date": assignDate,
        "status": status,
      };

  @override
  String toString() {
    return "$id, $routeName, $locations, $day, $assignDate, $status, ";
  }
}
