class VehicleModel {
  VehicleModel({
    this.vehicleCategoryId,
    this.vehicleCategoryName,
  });

  final int? vehicleCategoryId;
  final String? vehicleCategoryName;

  VehicleModel copyWith({
    int? vehicleCategoryId,
    String? vehicleCategoryName,
  }) {
    return VehicleModel(
      vehicleCategoryId: vehicleCategoryId ?? this.vehicleCategoryId,
      vehicleCategoryName: vehicleCategoryName ?? this.vehicleCategoryName,
    );
  }

  factory VehicleModel.fromJson(Map<String, dynamic> json) {
    return VehicleModel(
      vehicleCategoryId: json["vehicle_category_id"],
      vehicleCategoryName: json["vehicle_category_name"],
    );
  }

  Map<String, dynamic> toJson() => {
        "vehicle_category_id": vehicleCategoryId,
        "vehicle_category_name": vehicleCategoryName,
      };

  @override
  String toString() {
    return "$vehicleCategoryId, $vehicleCategoryName, ";
  }
}
