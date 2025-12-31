class ModelAsostockinsightdetailedscreen {
  ModelAsostockinsightdetailedscreen({
    this.productDetailsId,
    this.productName,
    this.productType,
    this.itemProfile,
    this.itemThickness,
    this.primaryGroup,
    this.stockUpdatedAt,
    this.stocks,
  });

  final String? productDetailsId;
  final String? productName;
  final String? productType;
  final String? itemProfile;
  final String? itemThickness;
  final String? primaryGroup;
  final String? stockUpdatedAt;
  final Stocks? stocks;

  ModelAsostockinsightdetailedscreen copyWith({
    String? productDetailsId,
    String? productName,
    String? productType,
    String? itemProfile,
    String? itemThickness,
    String? primaryGroup,
    String? stockUpdatedAt,
    Stocks? stocks,
  }) {
    return ModelAsostockinsightdetailedscreen(
      productDetailsId: productDetailsId ?? this.productDetailsId,
      productName: productName ?? this.productName,
      productType: productType ?? this.productType,
      itemProfile: itemProfile ?? this.itemProfile,
      itemThickness: itemThickness ?? this.itemThickness,
      primaryGroup: primaryGroup ?? this.primaryGroup,
      stockUpdatedAt: stockUpdatedAt ?? this.stockUpdatedAt,
      stocks: stocks ?? this.stocks,
    );
  }

  factory ModelAsostockinsightdetailedscreen.fromJson(
      Map<String, dynamic> json) {
    return ModelAsostockinsightdetailedscreen(
      productDetailsId: json["product_details_id"],
      productName: json["product_name"],
      productType: json["product_type"],
      itemProfile: json["item_profile"],
      itemThickness: json["item_thickness"],
      primaryGroup: json["primary_group"],
      stockUpdatedAt: json["stock_updated_at"],
      stocks: json["stocks"] == null ? null : Stocks.fromJson(json["stocks"]),
    );
  }

  Map<String, dynamic> toJson() => {
        "product_details_id": productDetailsId,
        "product_name": productName,
        "product_type": productType,
        "item_profile": itemProfile,
        "item_thickness": itemThickness,
        "primary_group": primaryGroup,
        "stock_updated_at": stockUpdatedAt,
        "stocks": stocks?.toJson(),
      };

  @override
  String toString() {
    return "$productDetailsId, $productName, $productType, $itemProfile, $itemThickness, $primaryGroup, $stockUpdatedAt, $stocks";
  }
}

class Stocks {
  Stocks({
    this.warehouseId,
    this.warehouseName,
    this.stockQuantity,
    this.availabilityStatus,
  });

  final int? warehouseId;
  final String? warehouseName;
  final String? stockQuantity;
  final String? availabilityStatus;

  Stocks copyWith({
    int? warehouseId,
    String? warehouseName,
    String? stockQuantity,
    String? availabilityStatus,
  }) {
    return Stocks(
      warehouseId: warehouseId ?? this.warehouseId,
      warehouseName: warehouseName ?? this.warehouseName,
      stockQuantity: stockQuantity ?? this.stockQuantity,
      availabilityStatus: availabilityStatus ?? this.availabilityStatus,
    );
  }

  factory Stocks.fromJson(Map<String, dynamic> json) {
    return Stocks(
      warehouseId: json["warehouse_id"],
      warehouseName: json["warehouse_name"],
      stockQuantity: json["stock_quantity"],
      availabilityStatus: json["availability_status"],
    );
  }

  Map<String, dynamic> toJson() => {
        "warehouse_id": warehouseId,
        "warehouse_name": warehouseName,
        "stock_quantity": stockQuantity,
        "availability_status": availabilityStatus,
      };

  @override
  String toString() {
    return "$warehouseId, $warehouseName, $stockQuantity, $availabilityStatus";
  }
}
