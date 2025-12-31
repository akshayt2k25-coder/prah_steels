class Modelsmroutereportdetails {
  Modelsmroutereportdetails({
    this.day,
    this.assignDate,
    this.month,
    this.year,
    this.routeSummary,
  });

  final String? day;
  final String? assignDate;
  final String? month;
  final String? year;
  final List<RouteSummary>? routeSummary;

  Modelsmroutereportdetails copyWith({
    String? day,
    String? assignDate,
    String? month,
    String? year,
    List<RouteSummary>? routeSummary,
  }) {
    return Modelsmroutereportdetails(
      day: day ?? this.day,
      assignDate: assignDate ?? this.assignDate,
      month: month ?? this.month,
      year: year ?? this.year,
      routeSummary: routeSummary ?? this.routeSummary,
    );
  }

  factory Modelsmroutereportdetails.fromJson(Map<String, dynamic> json) {
    return Modelsmroutereportdetails(
      day: json["day"],
      assignDate: json["assign_date"],
      month: json["month"],
      year: json["year"],
      routeSummary: json["route_summary"] == null
          ? null
          : List<RouteSummary>.from(
              json["route_summary"]!.map((x) => RouteSummary.fromJson(x))),
    );
  }

  Map<String, dynamic> toJson() => {
        "day": day,
        "assign_date": assignDate,
        "month": month,
        "year": year,
        "route_summary": routeSummary?.map((x) => x.toJson()).toList(),
      };

  @override
  String toString() {
    return "$day, $assignDate, $month, $year, $routeSummary, ";
  }
}

class RouteSummary {
  RouteSummary({
    this.customerName,
    this.location,
    this.customerType,
    this.status,
    this.completedAt,
  });

  final String? customerName;
  final String? location;
  final String? customerType;
  final String? status;
  final String? completedAt;

  RouteSummary copyWith({
    String? customerName,
    String? location,
    String? customerType,
    String? status,
    String? completedAt,
  }) {
    return RouteSummary(
      customerName: customerName ?? this.customerName,
      location: location ?? this.location,
      customerType: customerType ?? this.customerType,
      status: status ?? this.status,
      completedAt: completedAt ?? this.completedAt,
    );
  }

  factory RouteSummary.fromJson(Map<String, dynamic> json) {
    return RouteSummary(
      customerName: json["customer_name"],
      location: json["location"],
      customerType: json["customer_type"],
      status: json["status"],
      completedAt: json["completed_at"],
    );
  }

  Map<String, dynamic> toJson() => {
        "customer_name": customerName,
        "location": location,
        "customer_type": customerType,
        "status": status,
        "completed_at": completedAt,
      };

  @override
  String toString() {
    return "$customerName, $location, $customerType, $status, $completedAt, ";
  }
}
