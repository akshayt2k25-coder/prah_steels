class ProductModel {
  ProductModel({
    this.productId,
    this.productName,
    this.productCode,
  });

  final int? productId;
  final String? productName;
  final String? productCode;

  ProductModel copyWith({
    int? productId,
    String? productName,
    String? productCode
  }) {
    return ProductModel(
      productId: productId ?? this.productId,
      productName: productName ?? this.productName,
      productCode: productCode ?? this.productCode,
    );
  }

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      productId: json["product_id"],
      productName: json["product_name"],
      productCode: json["product_code"],
    );
  }

  Map<String, dynamic> toJson() => {
        "product_id": productId,
        "product_name": productName,
      };

  @override
  String toString() {
    return "$productId, $productName, ";
  }
}

class ProductRateModel {
  ProductRateModel({
    this.rate,
    this.typeName,
  });

  final num? rate;
  final String? typeName;

  ProductRateModel copyWith({
    num? rate,
    String? typeName,
  }) {
    return ProductRateModel(
      rate: rate ?? this.rate,
      typeName: typeName ?? this.typeName,
    );
  }

  factory ProductRateModel.fromJson(Map<String, dynamic> json) {
    return ProductRateModel(
      rate: json["rate"],
      typeName: json["type_name"],
    );
  }

  Map<String, dynamic> toJson() => {
        "rate": rate,
        "type_name": typeName,
      };

  @override
  String toString() {
    return "$rate, $typeName, ";
  }
}
