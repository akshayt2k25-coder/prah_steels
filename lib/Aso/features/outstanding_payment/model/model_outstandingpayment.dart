class ModelAsooutstandingpayment {
  ModelAsooutstandingpayment({
    this.dealerId,
    this.dealerCode,
    this.dealerName,
    this.totalOutstandingAmount,
  });

  final int? dealerId;
  final String? dealerCode;
  final String? dealerName;
  final double? totalOutstandingAmount;

  factory ModelAsooutstandingpayment.fromJson(Map<String, dynamic> json) {
    return ModelAsooutstandingpayment(
      dealerId: json['dealer_id'] is int
          ? json['dealer_id']
          : int.tryParse(json['dealer_id']?.toString() ?? ''),
      dealerCode: json['dealer_code']?.toString(),
      dealerName: json['dealer_name']?.toString(),
      totalOutstandingAmount: json['total_outstanding_amount'] is double
          ? json['total_outstanding_amount']
          : double.tryParse(json['total_outstanding_amount']?.toString() ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'dealer_id': dealerId,
      'dealer_code': dealerCode,
      'dealer_name': dealerName,
      'total_outstanding_amount': totalOutstandingAmount,
    };
  }
}
