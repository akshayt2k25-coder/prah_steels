class ModelTarget {
  ModelTarget({
    this.year,
    this.month,
    this.targetQuantity,
    this.achievedQuantity,
  });

  final String? year;
  final String? month;
  final String? targetQuantity;
  final num? achievedQuantity;

  ModelTarget copyWith({
    String? year,
    String? month,
    String? targetQuantity,
    num? achievedQuantity,
  }) {
    return ModelTarget(
      year: year ?? this.year,
      month: month ?? this.month,
      targetQuantity: targetQuantity ?? this.targetQuantity,
      achievedQuantity: achievedQuantity ?? this.achievedQuantity,
    );
  }

  factory ModelTarget.fromJson(Map<String, dynamic> json) {
    return ModelTarget(
      year: json["year"],
      month: json["month"],
      targetQuantity: json["target_quantity"],
      achievedQuantity: json["achieved_quantity"],
    );
  }

  Map<String, dynamic> toJson() => {
        "year": year,
        "month": month,
        "target_quantity": targetQuantity,
        "achieved_quantity": achievedQuantity,
      };

  @override
  String toString() {
    return "$year, $month, $targetQuantity, $achievedQuantity";
  }
}
