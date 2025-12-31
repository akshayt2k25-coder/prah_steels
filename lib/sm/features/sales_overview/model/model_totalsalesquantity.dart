class ModelsalesoverviewSalesandleadsummary {
  ModelsalesoverviewSalesandleadsummary({
    this.totalSalesQuantityTon,
    this.totalSalesOrderCount,
    this.totalLeadsGenerated,
  });

  final num? totalSalesQuantityTon;
  final int? totalSalesOrderCount;
  final int? totalLeadsGenerated;

  factory ModelsalesoverviewSalesandleadsummary.fromJson(
      Map<String, dynamic> json) {
    return ModelsalesoverviewSalesandleadsummary(
      totalSalesQuantityTon: json["total_sales_quantity_ton"],
      totalSalesOrderCount: json["total_sales_order_count"],
      totalLeadsGenerated: json["total_leads_generated"],
    );
  }
}
