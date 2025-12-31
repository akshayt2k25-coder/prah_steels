class ModelProductprice {
  ModelProductprice({
    this.dpPrice,
    this.adpPrice,
    this.tonannage,
  });

  final num? dpPrice;
  final num? adpPrice;
  final num? tonannage;

  factory ModelProductprice.fromJson(Map<String, dynamic> json) {
    return ModelProductprice(
        dpPrice: json["dp_price"],
        adpPrice: json["adp_price"],
        tonannage: json["tonnage_per_piece"]);
  }

  Map<String, dynamic> toJson() {
    return {
      "dp_price": dpPrice,
      "adp_price": adpPrice,
      "tonnage_per_piece": tonannage,
    };
  }
}
