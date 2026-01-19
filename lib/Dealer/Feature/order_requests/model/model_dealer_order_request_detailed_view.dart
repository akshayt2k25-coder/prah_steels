class Modeldealerapporderrequestdetailedview {
  Modeldealerapporderrequestdetailedview({
    this.id,
    this.orderPlacedBy,
    this.orderDate,
    this.orderType,
    this.totalAmount,
    this.customerDetails,
    this.billingDate,
    this.paymentTerms,
    this.additionalInformation,
    this.status,
    this.attachments,
    this.orderItems,
    this.createdAt,
  });

  final int? id;
  final OrderPlacedBy? orderPlacedBy;
  final String? orderDate;
  final String? orderType;
  final num? totalAmount;
  final CustomerDetails? customerDetails;
  final String? billingDate;
  final String? paymentTerms;
  final String? additionalInformation;
  final String? status;
  final List<dynamic>? attachments;
  final List<OrderItem>? orderItems;
  final String? createdAt;

  /// 🔹 Safe Getters (Use these in UI)
  String get safeOrderType => orderType ?? "";
  String get safeStatus => status ?? "";
  num get safeTotalAmount => totalAmount ?? 0;
  List<OrderItem> get safeOrderItems => orderItems ?? [];

  factory Modeldealerapporderrequestdetailedview.fromJson(
      Map<String, dynamic> json) {
    return Modeldealerapporderrequestdetailedview(
      id: json["id"],
      orderPlacedBy: json["order_placed_by"] == null
          ? null
          : OrderPlacedBy.fromJson(json["order_placed_by"]),
      orderDate: json["order_date"],
      orderType: json["order_type"],
      totalAmount: json["total_amount"],
      customerDetails: json["customer_details"] == null
          ? null
          : CustomerDetails.fromJson(json["customer_details"]),
      billingDate: json["billing_date"],
      paymentTerms: json["payment_terms"],
      additionalInformation: json["additional_information"],
      status: json["status"],
      attachments: List<dynamic>.from(json["attachments"] ?? []),
      orderItems: json["order_items"] == null
          ? []
          : List<OrderItem>.from(
              json["order_items"].map((x) => OrderItem.fromJson(x))),
      createdAt: json["created_at"],
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "order_placed_by": orderPlacedBy?.toJson(),
        "order_date": orderDate,
        "order_type": orderType,
        "total_amount": totalAmount,
        "customer_details": customerDetails?.toJson(),
        "billing_date": billingDate,
        "payment_terms": paymentTerms,
        "additional_information": additionalInformation,
        "status": status,
        "attachments": attachments ?? [],
        "order_items": orderItems?.map((x) => x.toJson()).toList() ?? [],
        "created_at": createdAt,
      };
}
class CustomerDetails {
  CustomerDetails({
    this.customerType,
    this.customerName,
    this.phone,
    this.address,
    this.constructionType,
    this.stageOfConstruction,
  });

  final String? customerType;
  final String? customerName;
  final String? phone;
  final String? address;
  final String? constructionType;
  final String? stageOfConstruction;

  /// 🔹 Safe getters for UI
  String get safeCustomerType => customerType ?? "";
  String get safeCustomerName => customerName ?? "";
  String get safePhone => phone ?? "";
  String get safeAddress => address ?? "";

  factory CustomerDetails.fromJson(Map<String, dynamic> json) {
    return CustomerDetails(
      customerType: json["customer_type"],
      customerName: json["customer_name"],
      phone: json["phone"],
      address: json["address"],
      constructionType: json["construction_type"],
      stageOfConstruction: json["stage_of_construction"],
    );
  }

  Map<String, dynamic> toJson() => {
        "customer_type": customerType,
        "customer_name": customerName,
        "phone": phone,
        "address": address,
        "construction_type": constructionType,
        "stage_of_construction": stageOfConstruction,
      };
}
class OrderItem {
  OrderItem({
    this.productId,
    this.productName,
    this.productCode,
    this.totalQuantity,
    this.balanceQuantity,
    this.totalPieces,
    this.totalTon,
    this.productDetails,
  });

  final int? productId;
  final String? productName;
  final String? productCode;
  final num? totalQuantity;
  final num? totalPieces;
  final num? totalTon;
  final num? balanceQuantity;
  final List<ProductDetail>? productDetails;

  /// 🔹 Safe getters
  String get safeProductName => productName ?? "";
  num get safeTotalQuantity => totalQuantity ?? 0;
  List<ProductDetail> get safeProductDetails => productDetails ?? [];

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      productId: json["product_id"],
      productName: json["product_name"],
      productCode: json["product_code"],
      totalQuantity: json["total_quantity"],
      totalPieces: json["total_pieces"],
      totalTon: json["total_ton"],
      balanceQuantity: json["balance_quantity"],
      productDetails: json["product_details"] == null
          ? []
          : List<ProductDetail>.from(
              json["product_details"].map((x) => ProductDetail.fromJson(x))),
    );
  }

  Map<String, dynamic> toJson() => {
        "product_id": productId,
        "product_name": productName,
        "product_code": productCode,
        "total_quantity": totalQuantity,
        "total_pieces": totalPieces,
        "total_ton": totalTon,
        "balance_quantity": balanceQuantity,
        "product_details":
            productDetails?.map((x) => x.toJson()).toList() ?? [],
      };
}
class ProductDetail {
  ProductDetail({
    this.productTypeId,
    this.productType,
    this.pieces,
    this.tonnage,
    this.quantity,
    this.rate,
  });

  final int? productTypeId;
  final String? productType;
  final num? pieces;
  final num? tonnage;
  final num? quantity;
  final num? rate;

  /// 🔹 Safe getters (excellent for UI)
  int get safeProductTypeId => productTypeId ?? 0;
  num get safeQuantity => quantity ?? 0;
  num get safeRate => rate ?? 0;
  String get safeProductType => productType ?? "";

  factory ProductDetail.fromJson(Map<String, dynamic> json) {
    return ProductDetail(
      productTypeId: json["product_type_id"],
      productType: json["product_type"],
      pieces: json["pieces"],
      tonnage: json["tonnage"],
      quantity: json["quantity"],
      rate: json["rate"],
    );
  }

  Map<String, dynamic> toJson() => {
        "product_type_id": productTypeId,
        "product_type": productType,
        "quantity": quantity,
        "pieces": pieces,
        "tonnage": tonnage,
        "rate": rate,
      };
}
class OrderPlacedBy {
  OrderPlacedBy({
    this.name,
    this.employeeCode,
    this.designation,
  });

  final String? name;
  final String? employeeCode;
  final String? designation;

  String get safeName => name ?? "";
  String get safeDesignation => designation ?? "";

  factory OrderPlacedBy.fromJson(Map<String, dynamic> json) {
    return OrderPlacedBy(
      name: json["name"],
      employeeCode: json["employee_code"],
      designation: json["designation"],
    );
  }

  Map<String, dynamic> toJson() => {
        "name": name,
        "employee_code": employeeCode,
        "designation": designation,
      };
}
