class Orderlist {
  Orderlist({
    required this.id,
    required this.totalAmount,
    required this.status,
    required this.createdAt,
    required this.dealer,
  });

  final int id;
  final num totalAmount;
  final String status;
  final String createdAt;
  final Dealer? dealer;

  Orderlist copyWith({
    int? id,
    num? totalAmount,
    String? status,
    String? createdAt,
    Dealer? dealer,
  }) {
    return Orderlist(
      id: id ?? this.id,
      totalAmount: totalAmount ?? this.totalAmount,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      dealer: dealer ?? this.dealer,
    );
  }

  factory Orderlist.fromJson(Map<String, dynamic> json) {
    return Orderlist(
      id: json["id"] ?? 0,
      totalAmount: (json["total_amount"] is int)
          ? (json["total_amount"] as int).toDouble()
          : (json["total_amount"] ?? 0.0),
      status: json["status"] ?? "",
      createdAt: json["created_at"] ?? "",
      dealer: json["dealer"] == null ? null : Dealer.fromJson(json["dealer"]),
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "total_amount": totalAmount,
        "status": status,
        "created_at": createdAt,
        "dealer": dealer?.toJson(),
      };

  @override
  String toString() {
    return "$id, $totalAmount, $status, $createdAt, $dealer, ";
  }
}

class Dealer {
  Dealer({
    required this.name,
  });

  final String name;

  Dealer copyWith({
    String? name,
  }) {
    return Dealer(
      name: name ?? this.name,
    );
  }

  factory Dealer.fromJson(Map<String, dynamic> json) {
    return Dealer(
      name: json["name"] ?? "",
    );
  }

  Map<String, dynamic> toJson() => {
        "name": name,
      };

  @override
  String toString() {
    return "$name, ";
  }
}

class OrderSeachModel {
  final int? orderId;
  final String? createdAt;
  final num? totalAmount;
  final String? dealerCode;
  final String? dealerName;
  final String? status;

  OrderSeachModel({
    this.orderId,
    this.createdAt,
    this.totalAmount,
    this.dealerCode,
    this.dealerName,
    this.status,
  });

  factory OrderSeachModel.fromJson(Map<String, dynamic>? json) {
    if (json == null) return OrderSeachModel();
    return OrderSeachModel(
      orderId: json['order_id'] as int?,
      createdAt: json['created_at'] as String?,
      totalAmount: (json["total_amount"] is int)
          ? (json["total_amount"] as int).toDouble()
          : (json["total_amount"] ?? 0.0),
      dealerCode: json['dealer_code'] as String?,
      dealerName: json['dealer_name'] as String?,
      status: json["status"] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'order_id': orderId,
      'created_at': createdAt,
      'total_amount': totalAmount,
      'dealer_code': dealerCode,
      'dealer_name': dealerName,
      'status': status,
    };
  }
}
