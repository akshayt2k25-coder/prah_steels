class Modelmanageorderapprovaldetailedview {
  Modelmanageorderapprovaldetailedview({
    this.orderId = 0,
    this.employeeDetails,
    this.orderType = "No Data",
    this.paymentTerm = "No Data",
    this.billingDate = "No Data",
    this.createdAt = "No Data",
    this.dealerDetails,
    this.additionalInformation = "No Data",
    this.orderStatus = "No Data",
    this.totalAmount = 0,
    this.orderItems,
    this.totalOutstandingAmount = 0,
    this.vehicleCategory,
  });

  final int? orderId;
  final EmployeeDetails? employeeDetails;
  final String? orderType;
  final String? paymentTerm;
  final String? billingDate;
  final String? createdAt;
  final DealerDetails? dealerDetails;
  final String? additionalInformation;
  final String? orderStatus;
  final num? totalAmount;
  final OrderItems? orderItems;
  final num? totalOutstandingAmount;
  final VehicleCategory? vehicleCategory;

  factory Modelmanageorderapprovaldetailedview.fromJson(
      Map<String, dynamic> json) {
    return Modelmanageorderapprovaldetailedview(
      orderId: json["order_id"] ?? 0,
      employeeDetails: json["employee_details"] == null
          ? null
          : EmployeeDetails.fromJson(json["employee_details"]),
      orderType: json["order_type"] ?? "No Data",
      paymentTerm: json["payment_term"] ?? "No Data",
      billingDate: json["billing_date"] ?? "No Data",
      createdAt: json["created_at"] ?? "No Data",
      dealerDetails: json["dealer_details"] == null
          ? null
          : DealerDetails.fromJson(json["dealer_details"]),
      additionalInformation: json["additional_information"] ?? "No Data",
      orderStatus: json["order_status"] ?? "No Data",
      totalAmount: json["total_amount"] ?? 0,
      orderItems: json["order_items"] == null
          ? null
          : OrderItems.fromJson(json["order_items"]),
      totalOutstandingAmount: json["total_outstanding_amount"] ?? 0,
      vehicleCategory: json["vehicle_category"] == null
          ? null
          : VehicleCategory.fromJson(json["vehicle_category"]),
    );
  }
}

// ✅ Dealer Details
class DealerDetails {
  DealerDetails({
    this.dealerCode = "No Data",
    this.dealerName = "No Data",
    this.phone = "No Data",
    this.email = "No Data",
    this.address = "No Data",
  });

  final String? dealerCode;
  final String? dealerName;
  final String? phone;
  final String? email;
  final String? address;

  factory DealerDetails.fromJson(Map<String, dynamic> json) {
    return DealerDetails(
      dealerCode: json["dealer_code"] ?? "No Data",
      dealerName: json["dealer_name"] ?? "No Data",
      phone: json["phone"] ?? "No Data",
      email: json["email"] ?? "No Data",
      address: json["address"] ?? "No Data",
    );
  }
}

// ✅ Employee Details
class EmployeeDetails {
  EmployeeDetails({
    this.employeeId = "No Data",
    this.name = "No Data",
    this.phone = "No Data",
    this.designation = "No Data",
  });

  final String? employeeId;
  final String? name;
  final String? phone;
  final String? designation;

  factory EmployeeDetails.fromJson(Map<String, dynamic> json) {
    return EmployeeDetails(
      employeeId: json["employee_id"] ?? "No Data",
      name: json["name"] ?? "No Data",
      phone: json["phone"] ?? "No Data",
      designation: json["designation"] ?? "No Data",
    );
  }
}

// ✅ Order Items
class OrderItems {
  OrderItems({
    this.productId = 0,
    this.productName = "No Data",
    this.productCode,
    this.totalQuantity = 0,
    this.totalPieces,
    this.totalTon,
    this.productDetails = const [],
  });

  final int? productId;
  final String? productName;
  final String? productCode;
  final num? totalQuantity;
  final num? totalPieces;
  final num? totalTon;
  final List<ProductDetail>? productDetails;

  factory OrderItems.fromJson(Map<String, dynamic> json) {
    return OrderItems(
      productId: json["product_id"] ?? 0,
      productName: json["product_name"] ?? "No Data",
      productCode: json['product_code'],
      totalQuantity: json["total_quantity"] ?? 0,
      totalPieces: (json['total_pieces'] as num?)?.toDouble() ?? 0,
      totalTon: (json['total_ton'] as num?)?.toDouble() ?? 0,
      productDetails: json["product_details"] == null
          ? []
          : List<ProductDetail>.from(
              json["product_details"].map((x) => ProductDetail.fromJson(x))),
    );
  }
}

// ✅ Product Detail
class ProductDetail {
  ProductDetail({
    this.productId,
    this.productTypeId,
    this.typeName,
    this.quantity,
    this.rate,
    this.pieces,
    this.tonnage,
    this.singleTon,
  });

  final int? productId;
  final int? productTypeId;
  final String? typeName;
  final num? quantity;
  final num? rate;
  final num? pieces;
  final num? tonnage;
  final num? singleTon;

  factory ProductDetail.fromJson(Map<String, dynamic> json) {
    return ProductDetail(
        productId: json["product_id"],
        productTypeId: json["product_type_id"],
        typeName: json["type_name"],
        quantity: json["quantity"],
        rate: json["rate"],
        pieces: json["pieces"],
        tonnage: json["tonnage"]);
  }

  Map<String, dynamic> toJson() => {
        "product_id": productId,
        "product_type_id": productTypeId,
        "type_name": typeName,
        "quantity": quantity,
        "rate": rate,
        "pieces": pieces,
        "tonnage": tonnage,
      };
  Map<String, dynamic> toDuraJson() => {
        "product_id": productId,
        "product_type_id": productTypeId,
        "type_name": typeName,
        "rate": rate,
        "pieces": pieces,
        "tonnage": tonnage,
      };

  ProductDetail copyWith({
    int? productId,
    int? productTypeId,
    String? typeName,
    num? quantity,
    num? rate,
    num? tonnage,
    num? pieces,
    num? singleTon,
  }) {
    return ProductDetail(
        productId: productId ?? this.productId,
        productTypeId: productTypeId ?? this.productTypeId,
        typeName: typeName ?? this.typeName,
        quantity: quantity ?? this.quantity,
        rate: rate ?? this.rate,
        tonnage: tonnage ?? this.tonnage,
        pieces: pieces ?? this.pieces,
        singleTon: singleTon ?? this.singleTon);
  }

  @override
  String toString() {
    return 'ProductDetail(productId: $productId, productTypeId: $productTypeId,typeName: $typeName, quantity: $quantity, rate: $rate,)';
  }
}

// ✅ Vehicle Category
class VehicleCategory {
  VehicleCategory({
    this.vehicleCategoryId = 0,
    this.vehicleCategoryName = "No Data",
    this.vehicleNumber = "No Data",
    this.driverPhone = "No Data",
    this.driverName = "No Data",
  });

  final int? vehicleCategoryId;
  final String? vehicleCategoryName;
  final String? vehicleNumber;
  final String? driverPhone;
  final String? driverName;

  factory VehicleCategory.fromJson(Map<String, dynamic> json) {
    return VehicleCategory(
      vehicleCategoryId: json["vehicle_category_id"] ?? 0,
      vehicleCategoryName: json["vehicle_category_name"] ?? "No Data",
      vehicleNumber: json["vehicle_number"] ?? "No Data",
      driverPhone: json["driver_phone"] ?? "No Data",
      driverName: json["driver_name"] ?? "No Data",
    );
  }
}
