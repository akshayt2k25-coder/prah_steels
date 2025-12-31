class ModelSupport {
  final int? asoId;
  final String? name;
  final String? phone;
  final String? address;

  ModelSupport({
    this.asoId,
    this.name,
    this.phone,
    this.address,
  });

  ModelSupport copyWith({
    int? asoId,
    String? name,
    String? phone,
  }) {
    return ModelSupport(
        asoId: asoId ?? this.asoId,
        name: name ?? this.name,
        phone: phone ?? this.phone,
        address: address ?? this.address);
  }

  factory ModelSupport.fromJson(Map<String, dynamic> json) {
    return ModelSupport(
        asoId: json["aso_id"],
        name: json["name"],
        phone: json["phone"],
        address: json["address"]);
  }

  Map<String, dynamic> toJson() => {
        "aso_id": asoId,
        "name": name,
        "phone": phone,
        "address": address,
      };

  @override
  String toString() => "$asoId, $name, $phone, $address";
}
