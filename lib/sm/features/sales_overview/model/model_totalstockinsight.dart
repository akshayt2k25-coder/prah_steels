class ModelsalesoverviewTotalstockinsight {
  ModelsalesoverviewTotalstockinsight({
    this.typeId,
    this.typeName,
    this.totalStockQuantity,
  });

  final int? typeId;
  final String? typeName;
  final num? totalStockQuantity;

  factory ModelsalesoverviewTotalstockinsight.fromJson(
      Map<String, dynamic> json) {
    return ModelsalesoverviewTotalstockinsight(
      typeId: json["type_id"],
      typeName: json["type_name"],
      totalStockQuantity: json["total_stock_quantity"],
    );
  }
}
