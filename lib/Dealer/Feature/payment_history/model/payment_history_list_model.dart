class PaymentHistoryListModel {
  PaymentHistoryListModel({
    required this.orderId,
    required this.paymentDate,
    required this.paymentTotal,
    required this.paymentTerms,
  });

  final int? orderId;
  final String? paymentDate;
  final num? paymentTotal;
  final String? paymentTerms;

  PaymentHistoryListModel copyWith({
    int? orderId,
    String? paymentDate,
    num? paymentTotal,
    String? paymentTerms,
  }) {
    return PaymentHistoryListModel(
      orderId: orderId ?? this.orderId,
      paymentDate: paymentDate ?? this.paymentDate,
      paymentTotal: paymentTotal ?? this.paymentTotal,
      paymentTerms: paymentTerms ?? this.paymentTerms,
    );
  }

  factory PaymentHistoryListModel.fromJson(Map<String, dynamic> json) {
    return PaymentHistoryListModel(
      orderId: json["order_id"],
      paymentDate: json["payment_date"],
      paymentTotal: json["payment_total"],
      paymentTerms: json["payment_terms"],
    );
  }

  Map<String, dynamic> toJson() => {
        "order_id": orderId,
        "payment_date": paymentDate,
        "payment_total": paymentTotal,
        "payment_terms": paymentTerms,
      };

  @override
  String toString() {
    return "$orderId, $paymentDate, $paymentTotal, $paymentTerms, ";
  }
}
