class TravelEntry {
  final String? travelMethod;
  final num? kmTraveled;
  final num? otherExpense;
  final String? route;
  final String? remarks;
  final List<String>? attachment;
  final num? totalAmount;

  TravelEntry({
    this.travelMethod,
    this.kmTraveled,
    this.otherExpense,
    this.route,
    this.remarks,
    this.attachment,
    this.totalAmount,
  });

  // CopyWith method to create a copy with optional updates
  TravelEntry copyWith({
    String? travelMethod,
    num? kmTraveled,
    num? otherExpense,
    String? route,
    String? remarks,
    List<String>? attachment,
    num? totalAmount,
  }) {
    return TravelEntry(
      travelMethod: travelMethod ?? this.travelMethod,
      kmTraveled: kmTraveled ?? this.kmTraveled,
      otherExpense: otherExpense ?? this.otherExpense,
      route: route ?? this.route,
      remarks: remarks ?? this.remarks,
      attachment: attachment ?? this.attachment,
      totalAmount: totalAmount ?? this.totalAmount,
    );
  }

  // Factory constructor to create an instance from JSON map
  factory TravelEntry.fromJson(Map<String, dynamic> json) {
    return TravelEntry(
      travelMethod: json["travel_method"],
      kmTraveled: json["km_traveled"],
      otherExpense: json["other_expense"],
      route: json["route"],
      remarks: json["remarks"],
      attachment: json["attachment"] != null
          ? List<String>.from(json["attachment"])
          : null,
      totalAmount: json["total_amount"],
    );
  }

  // Convert the instance to a JSON map
  Map<String, dynamic> toJson() {
    return {
      "travel_method": travelMethod,
      "km_traveled": kmTraveled,
      "other_expense": otherExpense,
      "route": route,
      "remarks": remarks,
      "attachment": attachment,
      "total_amount": totalAmount,
    };
  }

  @override
  String toString() {
    return "travelMethod: ${travelMethod ?? '---'}, "
        "kmTraveled: ${kmTraveled ?? '---'}, "
        "otherExpense: ${otherExpense ?? '---'}, "
        "route: ${route ?? '---'} ,"
        "remarks: ${remarks ?? '---'}, "
        "attachment: ${attachment?.join(", ") ?? '---'}, "
        "totalAmount: ${totalAmount ?? '---'}";
  }
}
