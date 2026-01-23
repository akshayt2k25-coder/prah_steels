class ModelExcelexportTotalCollectionAgainstOutstandingPayments {
  ModelExcelexportTotalCollectionAgainstOutstandingPayments({
    this.sNo,
    this.dealerCode,
    this.dealerName,
    this.invoiceNumber,
    this.paymentAmount,
    this.paymentDate,
    this.paymentDocumentNo,
  });

  final int? sNo;
  final String? dealerCode;
  final String? dealerName;
  final String? invoiceNumber;
  final num? paymentAmount;
  final DateTime? paymentDate;
  final String? paymentDocumentNo;

  ModelExcelexportTotalCollectionAgainstOutstandingPayments copyWith({
    int? sNo,
    String? dealerCode,
    String? dealerName,
    String? invoiceNumber,
    num? paymentAmount,
    DateTime? paymentDate,
    String? paymentDocumentNo,
  }) {
    return ModelExcelexportTotalCollectionAgainstOutstandingPayments(
      sNo: sNo ?? this.sNo,
      dealerCode: dealerCode ?? this.dealerCode,
      dealerName: dealerName ?? this.dealerName,
      invoiceNumber: invoiceNumber ?? this.invoiceNumber,
      paymentAmount: paymentAmount ?? this.paymentAmount,
      paymentDate: paymentDate ?? this.paymentDate,
      paymentDocumentNo: paymentDocumentNo ?? this.paymentDocumentNo,
    );
  }

  factory ModelExcelexportTotalCollectionAgainstOutstandingPayments.fromJson(
      Map<String, dynamic> json) {
    return ModelExcelexportTotalCollectionAgainstOutstandingPayments(
      sNo: json["s_no"],
      dealerCode: json["dealer_code"],
      dealerName: json["dealer_name"],
      invoiceNumber: json["invoice_number"],
      paymentAmount: (json["payment_amount"] is int)
          ? (json["payment_amount"] as int).toDouble()
          : json["payment_amount"],
      paymentDate: DateTime.tryParse(json["payment_date"] ?? ""),
      paymentDocumentNo: json["payment_document_no"],
    );
  }

  Map<String, dynamic> toJson() => {
        "s_no": sNo,
        "dealer_code": dealerCode,
        "dealer_name": dealerName,
        "invoice_number": invoiceNumber,
        "payment_amount": paymentAmount,
        "payment_date": paymentDate != null
            ? "${paymentDate!.year.toString().padLeft(4, '0')}-${paymentDate!.month.toString().padLeft(2, '0')}-${paymentDate!.day.toString().padLeft(2, '0')}"
            : null,
        "payment_document_no": paymentDocumentNo,
      };
}
