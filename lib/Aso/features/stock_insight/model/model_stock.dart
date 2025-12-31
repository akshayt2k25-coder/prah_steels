class ModelStock {
  ModelStock({
    this.itemCode,
    this.itemName,
    this.onHand,
    this.status,
  });

  final String? itemCode;
  final String? itemName;
  final String? onHand;
  final String? status;

  ModelStock copyWith({
    String? itemCode,
    String? itemName,
    String? onHand,
    String? status,
  }) {
    return ModelStock(
      itemCode: itemCode ?? this.itemCode,
      itemName: itemName ?? this.itemName,
      onHand: onHand ?? this.onHand,
      status: status ?? this.status,
    );
  }

  factory ModelStock.fromJson(Map<String, dynamic> json) {
    return ModelStock(
      itemCode: json["ItemCode"]?.toString(),
      itemName: json["ItemName"]?.toString(),
      onHand: json["OnHand"]?.toString(),
      status: json["status"]?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
        "ItemCode": itemCode,
        "ItemName": itemName,
        "OnHand": onHand,
        "status": status,
      };

  @override
  String toString() {
    return "$itemCode, $itemName, $onHand, $status";
  }
}
