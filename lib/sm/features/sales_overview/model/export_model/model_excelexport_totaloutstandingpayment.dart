class ModelExcelexportTotalOutstandingPayment {
  ModelExcelexportTotalOutstandingPayment({
    this.sNo,
    this.dealerCode,
    this.dealerName,
    this.outstandingAmount,
  });

  final int? sNo;
  final String? dealerCode;
  final String? dealerName;
  final num? outstandingAmount;

  ModelExcelexportTotalOutstandingPayment copyWith({
    int? sNo,
    String? dealerCode,
    String? dealerName,
    num? outstandingAmount,
  }) {
    return ModelExcelexportTotalOutstandingPayment(
      sNo: sNo ?? this.sNo,
      dealerCode: dealerCode ?? this.dealerCode,
      dealerName: dealerName ?? this.dealerName,
      outstandingAmount: outstandingAmount ?? this.outstandingAmount,
    );
  }

  factory ModelExcelexportTotalOutstandingPayment.fromJson(
      Map<String, dynamic> json) {
    return ModelExcelexportTotalOutstandingPayment(
      sNo: json["s_no"],
      dealerCode: json["dealer_code"] ??  'Nil',
      dealerName: json["dealer_name"] ?? 'Nil',
      outstandingAmount: json["outstanding_amount"] ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
        "s_no": sNo,
        "dealer_code": dealerCode,
        "dealer_name": dealerName,
        "outstanding_amount": outstandingAmount,
      };
}
