class ModelsalesoverviewTarget {
  ModelsalesoverviewTarget({
    // this.month,
    // this.year,
    this.employeeTypeId,
    this.targets,
    this.achievements,
  });

  // final String? month;
  // final int? year;
  final int? employeeTypeId;
  final Achievements? targets;
  final Achievements? achievements;

  factory ModelsalesoverviewTarget.fromJson(Map<String, dynamic> json) {
    return ModelsalesoverviewTarget(
      // month: json["month"],
      // year: json["year"],
      employeeTypeId: json["employee_type_id"],
      targets: json["targets"] == null
          ? null
          : Achievements.fromJson(json["targets"]),
      achievements: json["achievements"] == null
          ? null
          : Achievements.fromJson(json["achievements"]),
    );
  }
}

class Achievements {
  Achievements({
    this.uniqueLeads,
    this.influencerVisits,
    this.aashiyanaOrders,
    this.productQuantity,
  });

  final int? uniqueLeads;
  final int? influencerVisits;
  final int? aashiyanaOrders;
  final num? productQuantity;

  factory Achievements.fromJson(Map<String, dynamic> json) {
    return Achievements(
      uniqueLeads: json["unique_leads"],
      influencerVisits: json["influencer_visits"],
      aashiyanaOrders: json["aashiyana_orders"],
      productQuantity: json["product_quantity"],
    );
  }
}
