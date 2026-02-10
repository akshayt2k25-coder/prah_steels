class Modelmanageorderapprovalslist {
  Modelmanageorderapprovalslist({
    this.id,
    this.createdAt,
    this.dealerName,
    this.orderStatus,
    this.dueDate,
    this.totalAmount,
  });

  final int? id;
  final String? createdAt;
  final String? dealerName;
  final String? orderStatus;
  final String? dueDate;
  final num? totalAmount;

  Modelmanageorderapprovalslist copyWith({
    int? id,
    String? createdAt,
    String? dealerName,
    String? orderStatus,
    num? totalAmount,
  }) {
    return Modelmanageorderapprovalslist(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      dealerName: dealerName ?? this.dealerName,
      orderStatus: orderStatus ?? this.orderStatus,
      dueDate: dueDate ?? this.dueDate,
      totalAmount: totalAmount ?? this.totalAmount,
    );
  }

  factory Modelmanageorderapprovalslist.fromJson(Map<String, dynamic> json) {
    return Modelmanageorderapprovalslist(
      id: json["id"],
      createdAt: json["created_at"],
      dealerName: json["dealer_name"],
      orderStatus: json["order_status"],
      dueDate: json["due_date"],
      totalAmount: json["total_amount"],
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "created_at": createdAt,
        "dealer_name": dealerName,
        "order_status": orderStatus,
        "due_date": dueDate,
        "total_amount": totalAmount,
      };

  @override
  String toString() {
    return "$id, $createdAt, $dealerName, $orderStatus, $dueDate, $totalAmount, ";
  }
}
