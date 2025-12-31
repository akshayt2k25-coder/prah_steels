class Modeldealercreatenote {
  Modeldealercreatenote({
    this.orderId,
    this.creditNoteNumber,
    this.invoiceNumber,
    this.date,
    this.totalRowAmount,
  });

  final int? orderId;
  final String? creditNoteNumber;
  final String? invoiceNumber;
  final String? date;
  final num? totalRowAmount;

  Modeldealercreatenote copyWith({
    int? orderId,
    String? creditNoteNumber,
    String? invoiceNumber,
    String? date,
    num? totalRowAmount,
  }) {
    return Modeldealercreatenote(
      orderId: orderId ?? this.orderId,
      creditNoteNumber: creditNoteNumber ?? this.creditNoteNumber,
      invoiceNumber: invoiceNumber ?? this.invoiceNumber,
      date: date ?? this.date,
      totalRowAmount: totalRowAmount ?? this.totalRowAmount,
    );
  }

  factory Modeldealercreatenote.fromJson(Map<String, dynamic> json) {
    return Modeldealercreatenote(
      orderId: json["order_id"],
      creditNoteNumber: json["credit_note_number"],
      invoiceNumber: json["invoice_number"],
      date: json["date"],
      totalRowAmount: json["total_row_amount"],
    );
  }

  Map<String, dynamic> toJson() => {
        "order_id": orderId,
        "credit_note_number": creditNoteNumber,
        "invoice_number": invoiceNumber,
        "date": date,
        "total_row_amount": totalRowAmount,
      };

  @override
  String toString() {
    return "$orderId, $creditNoteNumber, $invoiceNumber, $date, $totalRowAmount, ";
  }
}
