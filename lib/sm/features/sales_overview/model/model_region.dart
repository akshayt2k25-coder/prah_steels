class ModelsalesoverviewRegion {
  ModelsalesoverviewRegion({
    this.id,
    this.name,
    this.districts = const [],
  });

  final int? id;
  final String? name;
  final List<District> districts;

  factory ModelsalesoverviewRegion.fromJson(Map<String, dynamic> json) {
    return ModelsalesoverviewRegion(
      id: json["id"],
      name: json["name"],
      districts: json["districts"] == null
          ? []
          : List<District>.from(
              json["districts"]!.map((x) => District.fromJson(x))),
    );
  }
}

class District {
  District({
    this.id,
    this.regionsId,
    this.name,
  });

  final int? id;
  final int? regionsId;
  final String? name;

  factory District.fromJson(Map<String, dynamic> json) {
    return District(
      id: json["id"],
      regionsId: json["regions_id"],
      name: json["name"],
    );
  }
}
