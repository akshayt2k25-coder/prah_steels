class Modeldealeroutstandingpayment {
  Modeldealeroutstandingpayment({
    this.id,
    this.orderId,
    this.dueDate,
    this.outstandingAmount,
  });

  final int? id;
  final int? orderId;
  final String? dueDate;
  final num? outstandingAmount;

  Modeldealeroutstandingpayment copyWith({
    int? id,
    int? orderId,
    String? dueDate,
    num? outstandingAmount,
  }) {
    return Modeldealeroutstandingpayment(
      id: id ?? this.id,
      orderId: orderId ?? this.orderId,
      dueDate: dueDate ?? this.dueDate,
      outstandingAmount: outstandingAmount ?? this.outstandingAmount,
    );
  }

  factory Modeldealeroutstandingpayment.fromJson(Map<String, dynamic> json) {
    return Modeldealeroutstandingpayment(
      id: json["id"],
      orderId: json["order_id"],
      dueDate: json["due_date"],
      outstandingAmount: json["outstanding_amount"],
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "order_id": orderId,
        "due_date": dueDate,
        "outstanding_amount": outstandingAmount,
      };

  @override
  String toString() {
    return "$id, $orderId, $dueDate, $outstandingAmount";
  }
}
