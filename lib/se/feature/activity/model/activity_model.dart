class Activity {
  Activity({
    this.id,
    this.assignedDate,
    this.completedDate,
    this.status,
    this.activityType,
    this.dealer,
  });

  final int? id;
  final String? assignedDate;
  final String? completedDate;
  final String? status;
  final ActivityType? activityType;
  final Dealer? dealer;

  Activity copyWith({
    int? id,
    String? assignedDate,
    String? completedDate,
    String? status,
    ActivityType? activityType,
    Dealer? dealer,
  }) {
    return Activity(
      id: id ?? this.id,
      assignedDate: assignedDate ?? this.assignedDate,
      completedDate: completedDate ?? this.completedDate,
      status: status ?? this.status,
      activityType: activityType ?? this.activityType,
      dealer: dealer ?? this.dealer,
    );
  }

  factory Activity.fromJson(Map<String, dynamic> json) {
    return Activity(
      id: json["id"] as int?,
      assignedDate: json["assigned_date"] as String?,
      completedDate: json["completed_date"] as String?,
      status: json["status"] as String?,
      activityType: json["activity_type"] != null
          ? ActivityType.fromJson(json["activity_type"])
          : null,
      dealer: json["dealer"] != null ? Dealer.fromJson(json["dealer"]) : null,
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "assigned_date": assignedDate,
        "completed_date": completedDate,
        "status": status,
        "activity_type": activityType?.toJson(),
        "dealer": dealer?.toJson(),
      };

  @override
  String toString() {
    return "$id, $assignedDate, $completedDate, $status, $activityType, $dealer";
  }
}

class ActivityType {
  ActivityType({
    this.id,
    this.name,
  });

  final int? id;
  final String? name;

  factory ActivityType.fromJson(Map<String, dynamic> json) {
    return ActivityType(
      id: json["id"] as int?,
      name: json["name"] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
      };

  @override
  String toString() {
    return "$id, $name";
  }
}

class Dealer {
  Dealer({
    this.id,
    this.dealerCode,
    this.dealerName,
  });

  final int? id;
  final String? dealerCode;
  final String? dealerName;

  factory Dealer.fromJson(Map<String, dynamic> json) {
    return Dealer(
      id: json["id"] as int?,
      dealerCode: json["dealer_code"] as String?,
      dealerName: json["dealer_name"] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "dealer_code": dealerCode,
        "dealer_name": dealerName,
      };

  @override
  String toString() {
    return "$id, $dealerCode, $dealerName";
  }
}
