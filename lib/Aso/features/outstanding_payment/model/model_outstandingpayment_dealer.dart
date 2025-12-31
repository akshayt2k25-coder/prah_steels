class Modeloutstandingpaymentdealer {
  Modeloutstandingpaymentdealer({
    this.orderId,
    this.invoiceNumber,
    this.invoiceDate,
    this.dueDate,
    this.outstandingAmount,
  });

  final int? orderId;
  final String? invoiceNumber;
  final String? invoiceDate;
  final String? dueDate;
  final num? outstandingAmount;

  factory Modeloutstandingpaymentdealer.fromJson(Map<String, dynamic> json) {
    return Modeloutstandingpaymentdealer(
      orderId: json["order_id"],
      invoiceNumber: json["invoice_number"],
      invoiceDate: json["invoice_date"],
      dueDate: json["due_date"],
      outstandingAmount: json["outstanding_amount"],
    );
  }
}
