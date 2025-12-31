class ModelsalesoverviewOutstandingpaymentcollection {
  ModelsalesoverviewOutstandingpaymentcollection({
    this.month,
    this.year,
    this.totalOutstandingAmount,
    this.totalOutstandingInvoices,
    this.totalCollectionAmount,
    this.totalPaidInvoices,
  });

  final int? month;
  final int? year;
  final num? totalOutstandingAmount;
  final num? totalOutstandingInvoices;
  final num? totalCollectionAmount;
  final int? totalPaidInvoices;

  factory ModelsalesoverviewOutstandingpaymentcollection.fromJson(
      Map<String, dynamic> json) {
    return ModelsalesoverviewOutstandingpaymentcollection(
      month: json["month"],
      year: json["year"],
      totalOutstandingAmount: json["total_outstanding_amount"],
      totalOutstandingInvoices: json["total_outstanding_invoices"],
      totalCollectionAmount: json["total_collection_amount"],
      totalPaidInvoices: json["total_paid_invoices"],
    );
  }
}
