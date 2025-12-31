class CompetitorModel {
  CompetitorModel({
    this.id,
    this.name,
  });

  final int? id;
  final String? name;

  CompetitorModel copyWith({
    int? id,
    String? name,
  }) {
    return CompetitorModel(
      id: id ?? this.id,
      name: name ?? this.name,
    );
  }

  factory CompetitorModel.fromJson(Map<String, dynamic> json) {
    return CompetitorModel(
      id: json["competitor_id"],
      name: json["name"],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "competitor_id": id,
      "name": name,
    };
  }

  @override
  String toString() {
    return 'ModelBrand(brandId: $id, name: $name)';
  }
}
