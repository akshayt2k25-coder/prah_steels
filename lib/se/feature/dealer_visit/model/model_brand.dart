class ModelBrand {
  ModelBrand({
    this.brandId,
    this.name,
  });

  final int? brandId;
  final String? name;

  ModelBrand copyWith({
    int? brandId,
    String? name,
  }) {
    return ModelBrand(
      brandId: brandId ?? this.brandId,
      name: name ?? this.name,
    );
  }

  factory ModelBrand.fromJson(Map<String, dynamic> json) {
    return ModelBrand(
      brandId: json["brand_id"],
      name: json["name"],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "brand_id": brandId,
      "name": name,
    };
  }

  @override
  String toString() {
    return 'ModelBrand(brandId: $brandId, name: $name)';
  }
}
