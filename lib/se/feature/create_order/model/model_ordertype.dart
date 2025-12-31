class Ordertype {
  Ordertype({
    this.orderTypeId,
    this.orderTypeName,
  });

  final int? orderTypeId;
  final String? orderTypeName;

  Ordertype copyWith({
    int? orderTypeId,
    String? orderTypeName,
  }) {
    return Ordertype(
      orderTypeId: orderTypeId ?? this.orderTypeId,
      orderTypeName: orderTypeName ?? this.orderTypeName,
    );
  }

  factory Ordertype.fromJson(Map<String, dynamic> json) {
    return Ordertype(
      orderTypeId: json["order_type_id"],
      orderTypeName: json["order_type_name"],
    );
  }

  Map<String, dynamic> toJson() => {
        "order_type_id": orderTypeId,
        "order_type_name": orderTypeName,
      };

  @override
  String toString() {
    return "$orderTypeId, $orderTypeName, ";
  }
}
