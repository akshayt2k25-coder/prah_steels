class ModelsalesoverviewCustomerperformance {
  ModelsalesoverviewCustomerperformance({
    this.mostPurchased,
    this.leastPurchased,
  });

  final StPurchased? mostPurchased;
  final StPurchased? leastPurchased;

  factory ModelsalesoverviewCustomerperformance.fromJson(
      Map<String, dynamic> json) {
    return ModelsalesoverviewCustomerperformance(
      mostPurchased: json["most_purchased"] != null
          ? StPurchased.fromJson(json["most_purchased"])
          : null,
      leastPurchased: json["least_purchased"] != null
          ? StPurchased.fromJson(json["least_purchased"])
          : null,
    );
  }
}

class StPurchased {
  StPurchased({
    this.dealerId,
    this.dealerName,
    this.totalQuantity,
  });

  final String? dealerId;
  final String? dealerName;
  final num? totalQuantity;

  factory StPurchased.fromJson(Map<String, dynamic> json) {
    return StPurchased(
      dealerId: json["dealer_id"] as String?,
      dealerName: json["dealer_name"] as String?,
      totalQuantity: (json["total_quantity"] as num?)?.toDouble(),
    );
  }
}
