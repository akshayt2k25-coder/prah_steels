class ModelTargetAchievement {
  ModelTargetAchievement({
    required this.target,
    required this.achieved,
  });

  final Target? target;
  final Achieved? achieved;

  ModelTargetAchievement copyWith({
    Target? target,
    Achieved? achieved,
  }) {
    return ModelTargetAchievement(
      target: target ?? this.target,
      achieved: achieved ?? this.achieved,
    );
  }

  factory ModelTargetAchievement.fromJson(Map<String, dynamic> json) {
    return ModelTargetAchievement(
      target: json["target"] == null ? null : Target.fromJson(json["target"]),
      achieved:
          json["achieved"] == null ? null : Achieved.fromJson(json["achieved"]),
    );
  }

  Map<String, dynamic> toJson() => {
        "target": target?.toJson(),
        "achieved": achieved?.toJson(),
      };

  @override
  String toString() {
    return "$target, $achieved, ";
  }
}

class Achieved {
  Achieved({
    required this.uniqueLeads,
    required this.customerVisit,
    required this.aashiyana,
    required this.orderQuantity,
  });

  final int uniqueLeads;
  final int customerVisit;
  final int aashiyana;
  final num orderQuantity;

  Achieved copyWith({
    int? uniqueLeads,
    int? customerVisit,
    int? aashiyana,
    num? orderQuantity,
  }) {
    return Achieved(
      uniqueLeads: uniqueLeads ?? this.uniqueLeads,
      customerVisit: customerVisit ?? this.customerVisit,
      aashiyana: aashiyana ?? this.aashiyana,
      orderQuantity: orderQuantity ?? this.orderQuantity,
    );
  }

  factory Achieved.fromJson(Map<String, dynamic> json) {
    return Achieved(
      uniqueLeads: json["unique_leads"] ?? 0,
      customerVisit: json["customer_visit"] ?? 0,
      aashiyana: json["aashiyana"] ?? 0,
      orderQuantity: json["order_quantity"] ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
        "unique_leads": uniqueLeads,
        "customer_visit": customerVisit,
        "aashiyana": aashiyana,
        "order_quantity": orderQuantity,
      };

  @override
  String toString() {
    return "$uniqueLeads, $customerVisit, $aashiyana, $orderQuantity, ";
  }
}

class Target {
  Target({
    required this.id,
    required this.employeeId,
    required this.month,
    required this.year,
    required this.uniqueLead,
    required this.customerVisit,
    required this.activityVisit,
    required this.aashiyana,
    required this.orderQuantity,
    required this.createdBy,
    required this.createdAt,
  });

  final int id;
  final int employeeId;
  final String month;
  final String year;
  final int uniqueLead;
  final int customerVisit;
  final int activityVisit;
  final int aashiyana;
  final int orderQuantity;
  final int createdBy;
  final DateTime? createdAt;

  Target copyWith({
    int? id,
    int? employeeId,
    String? month,
    String? year,
    int? uniqueLead,
    int? customerVisit,
    int? activityVisit,
    int? aashiyana,
    int? orderQuantity,
    int? createdBy,
    DateTime? createdAt,
  }) {
    return Target(
      id: id ?? this.id,
      employeeId: employeeId ?? this.employeeId,
      month: month ?? this.month,
      year: year ?? this.year,
      uniqueLead: uniqueLead ?? this.uniqueLead,
      customerVisit: customerVisit ?? this.customerVisit,
      activityVisit: activityVisit ?? this.activityVisit,
      aashiyana: aashiyana ?? this.aashiyana,
      orderQuantity: orderQuantity ?? this.orderQuantity,
      createdBy: createdBy ?? this.createdBy,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  factory Target.fromJson(Map<String, dynamic> json) {
    return Target(
      id: json["id"] ?? 0,
      employeeId: json["employee_id"] ?? 0,
      month: json["month"] ?? "",
      year: json["year"] ?? "",
      uniqueLead: json["unique_lead"] ?? 0,
      customerVisit: json["customer_visit"] ?? 0,
      activityVisit: json["activity_visit"] ?? 0,
      aashiyana: json["aashiyana"] ?? 0,
      orderQuantity: json["order_quantity"] ?? 0,
      createdBy: json["created_by"] ?? 0,
      createdAt: DateTime.tryParse(json["created_at"] ?? ""),
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "employee_id": employeeId,
        "month": month,
        "year": year,
        "unique_lead": uniqueLead,
        "customer_visit": customerVisit,
        "activity_visit": activityVisit,
        "aashiyana": aashiyana,
        "order_quantity": orderQuantity,
        "created_by": createdBy,
        "created_at": createdAt?.toIso8601String(),
      };

  @override
  String toString() {
    return "$id, $employeeId, $month, $year, $uniqueLead, $customerVisit, $activityVisit, $aashiyana, $orderQuantity, $createdBy, $createdAt, ";
  }
}
