class Modeltravelmethod {
  Modeltravelmethod({
    this.methods,
    this.totalKilometer,
  });

  final List<Method>? methods;
  final num? totalKilometer;

  Modeltravelmethod copyWith({
    List<Method>? methods,
    num? totalKilometer,
  }) {
    return Modeltravelmethod(
      methods: methods ?? this.methods,
      totalKilometer: totalKilometer ?? this.totalKilometer,
    );
  }

  factory Modeltravelmethod.fromJson(Map<String, dynamic> json) {
    return Modeltravelmethod(
      methods: json["Methods"] == null
          ? null
          : List<Method>.from(json["Methods"].map((x) => Method.fromJson(x))),
      totalKilometer: json["Total kilometer"],
    );
  }

  Map<String, dynamic> toJson() => {
        "Methods": methods?.map((x) => x.toJson()).toList(),
        "Total kilometer": totalKilometer,
      };

  @override
  String toString() => "$methods, $totalKilometer";
}

class Method {
  Method({
    this.name,
    this.price,
  });

  final String? name;
  final num? price;

  Method copyWith({
    String? name,
    num? price,
  }) {
    return Method(
      name: name ?? this.name,
      price: price ?? this.price,
    );
  }

  factory Method.fromJson(Map<String, dynamic> json) {
    return Method(
      name: json["name"] as String?,
      price: (json["price"] is int)
          ? (json["price"] as int).toDouble()
          : json["price"] as double?,
    );
  }

  Map<String, dynamic> toJson() => {
        "name": name,
        "price": price,
      };

  @override
  String toString() => "$name, $price";
}
