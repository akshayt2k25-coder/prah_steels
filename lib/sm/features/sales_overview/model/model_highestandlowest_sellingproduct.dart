class ModelsalesoverviewHighestandlowestsellingitems {
  ModelsalesoverviewHighestandlowestsellingitems({
    this.highestSellingItem,
    this.lowestSellingItem,
  });

  final EstSellingItem? highestSellingItem;
  final EstSellingItem? lowestSellingItem;

  factory ModelsalesoverviewHighestandlowestsellingitems.fromJson(
      Map<String, dynamic> json) {
    return ModelsalesoverviewHighestandlowestsellingitems(
      highestSellingItem: json["highest_selling_item"] == null
          ? null
          : EstSellingItem.fromJson(json["highest_selling_item"]),
      lowestSellingItem: json["lowest_selling_item"] == null
          ? null
          : EstSellingItem.fromJson(json["lowest_selling_item"]),
    );
  }
}

class EstSellingItem {
  EstSellingItem({
    this.productTypeId,
    this.productTypeName,
    this.totalQuantity,
  });

  final int? productTypeId;
  final String? productTypeName;
  final num? totalQuantity;

  factory EstSellingItem.fromJson(Map<String, dynamic> json) {
    return EstSellingItem(
      productTypeId: json["product_type_id"],
      productTypeName: json["product_type_name"],
      totalQuantity: (json["total_quantity"] as num?)?.toDouble(),
    );
  }
}
