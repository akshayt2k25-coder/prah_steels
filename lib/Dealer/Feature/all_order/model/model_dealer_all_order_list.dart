class Modeldealerallorderlist {
  Modeldealerallorderlist({
    this.id,
    this.totalAmount,
    this.totalQuantity,
    this.status,
    this.createdAt,
    this.dealer,
  });

  final int? id;
  final num? totalAmount;
  final num? totalQuantity;
  final String? status;
  final String? createdAt;
  final Dealer? dealer;

  Modeldealerallorderlist copyWith({
    int? id,
    num? totalAmount,
    num? totalQuantity,
    String? status,
    String? createdAt,
    Dealer? dealer,
  }) {
    return Modeldealerallorderlist(
      id: id ?? this.id,
      totalAmount: totalAmount ?? this.totalAmount,
      totalQuantity: totalQuantity ?? this.totalQuantity,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      dealer: dealer ?? this.dealer,
    );
  }

  factory Modeldealerallorderlist.fromJson(Map<String, dynamic> json) {
    return Modeldealerallorderlist(
      id: json["id"],
      totalAmount: json["total_amount"],
      totalQuantity: json["total_quantity"],
      status: json["status"],
      createdAt: json["created_at"],
      dealer: json["dealer"] == null ? null : Dealer.fromJson(json["dealer"]),
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "total_amount": totalAmount,
        "total_quantity": totalQuantity,
        "status": status,
        "created_at": createdAt,
        "dealer": dealer?.toJson(),
      };

  @override
  String toString() {
    return "$id, $totalAmount, $totalQuantity, $status, $createdAt, $dealer, ";
  }
}

class Dealer {
  Dealer({
    this.name,
    this.dealerCode,
  });

  final String? name;
  final String? dealerCode;

  Dealer copyWith({
    String? name,
    String? dealerCode,
  }) {
    return Dealer(
      name: name ?? this.name,
      dealerCode: dealerCode ?? this.dealerCode,
    );
  }

  factory Dealer.fromJson(Map<String, dynamic> json) {
    return Dealer(
      name: json["name"],
      dealerCode: json["dealer_code"],
    );
  }

  Map<String, dynamic> toJson() => {
        "name": name,
        "dealer_code": dealerCode,
      };

  @override
  String toString() {
    return "$name, $dealerCode, ";
  }
}
