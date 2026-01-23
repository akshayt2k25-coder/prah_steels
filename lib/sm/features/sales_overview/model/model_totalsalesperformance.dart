class ModelsalesoverviewTotalsalesperfomace {
  ModelsalesoverviewTotalsalesperfomace({
    this.region,
    this.employeeType,
    this.employeeName,
    this.totalInvoiceQuantity,
  });

  final String? region;
  final String? employeeType;
  final String? employeeName;
  final num? totalInvoiceQuantity;

  factory ModelsalesoverviewTotalsalesperfomace.fromJson(
      Map<String, dynamic> json) {
    return ModelsalesoverviewTotalsalesperfomace(
      region: json["region"] ?? 'Nil',
      employeeType: json["employee_type"] ?? 'Nil',
      employeeName: json["employee_name"] ?? 'Nil',
      totalInvoiceQuantity: (json["total_invoice_quantity"] ?? 0).toDouble(),
    );
  }
}
