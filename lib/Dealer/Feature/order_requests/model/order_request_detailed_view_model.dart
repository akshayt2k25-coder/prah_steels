class DealerOrderRequestModel {
  DealerOrderRequestModel({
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
  final int? totalAmount;
  final CustomerDetails? customerDetails;
  final String? billingDate;
  final String? paymentTerms;
  final String? additionalInformation;
  final String? status;
  final List<String>? attachments;
  final List<OrderItem>? orderItems;
  final String? createdAt;

  DealerOrderRequestModel copyWith({
    int? id,
    OrderPlacedBy? orderPlacedBy,
    String? orderDate,
    String? orderType,
    int? totalAmount,
    CustomerDetails? customerDetails,
    String? billingDate,
    String? paymentTerms,
    String? additionalInformation,
    String? status,
    List<String>? attachments,
    List<OrderItem>? orderItems,
    String? createdAt,
  }) {
    return DealerOrderRequestModel(
      id: id ?? this.id,
      orderPlacedBy: orderPlacedBy ?? this.orderPlacedBy,
      orderDate: orderDate ?? this.orderDate,
      orderType: orderType ?? this.orderType,
      totalAmount: totalAmount ?? this.totalAmount,
      customerDetails: customerDetails ?? this.customerDetails,
      billingDate: billingDate ?? this.billingDate,
      paymentTerms: paymentTerms ?? this.paymentTerms,
      additionalInformation:
          additionalInformation ?? this.additionalInformation,
      status: status ?? this.status,
      attachments: attachments ?? this.attachments,
      orderItems: orderItems ?? this.orderItems,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  factory DealerOrderRequestModel.fromJson(Map<String, dynamic> json) {
    return DealerOrderRequestModel(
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
      attachments: json["attachments"] == null
          ? []
          : List<String>.from(json["attachments"]!.map((x) => x)),
      orderItems: json["order_items"] == null
          ? []
          : List<OrderItem>.from(
              json["order_items"]!.map((x) => OrderItem.fromJson(x))),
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
        "attachments": attachments?.map((x) => x).toList(),
        "order_items": orderItems?.map((x) => x.toJson()).toList(),
        "created_at": createdAt,
      };

  @override
  String toString() {
    return "$id, $orderPlacedBy, $orderDate, $orderType, $totalAmount, $customerDetails, $billingDate, $paymentTerms, $additionalInformation, $status, $attachments, $orderItems, $createdAt, ";
  }
}

class CustomerDetails {
  CustomerDetails({
    required this.customerType,
    required this.customerName,
    required this.phone,
    required this.address,
    required this.constructionType,
    required this.stageOfConstruction,
  });

  final String? customerType;
  final String? customerName;
  final String? phone;
  final String? address;
  final String? constructionType;
  final String? stageOfConstruction;

  CustomerDetails copyWith({
    String? customerType,
    String? customerName,
    String? phone,
    String? address,
    String? constructionType,
    String? stageOfConstruction,
  }) {
    return CustomerDetails(
      customerType: customerType ?? this.customerType,
      customerName: customerName ?? this.customerName,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      constructionType: constructionType ?? this.constructionType,
      stageOfConstruction: stageOfConstruction ?? this.stageOfConstruction,
    );
  }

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

  @override
  String toString() {
    return "$customerType, $customerName, $phone, $address, $constructionType, $stageOfConstruction, ";
  }
}

class OrderItem {
  OrderItem({
    required this.productId,
    required this.productName,
    required this.totalQuantity,
    required this.balanceQuantity,
    required this.productDetails,
  });

  final int? productId;
  final String? productName;
  final int? totalQuantity;
  final dynamic balanceQuantity;
  final List<ProductDetail> productDetails;

  OrderItem copyWith({
    int? productId,
    String? productName,
    int? totalQuantity,
    dynamic balanceQuantity,
    List<ProductDetail>? productDetails,
  }) {
    return OrderItem(
      productId: productId ?? this.productId,
      productName: productName ?? this.productName,
      totalQuantity: totalQuantity ?? this.totalQuantity,
      balanceQuantity: balanceQuantity ?? this.balanceQuantity,
      productDetails: productDetails ?? this.productDetails,
    );
  }

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      productId: json["product_id"],
      productName: json["product_name"],
      totalQuantity: json["total_quantity"],
      balanceQuantity: json["balance_quantity"],
      productDetails: json["product_details"] == null
          ? []
          : List<ProductDetail>.from(
              json["product_details"]!.map((x) => ProductDetail.fromJson(x))),
    );
  }

  Map<String, dynamic> toJson() => {
        "product_id": productId,
        "product_name": productName,
        "total_quantity": totalQuantity,
        "balance_quantity": balanceQuantity,
        "product_details": productDetails.map((x) => x.toJson()).toList(),
      };

  @override
  String toString() {
    return "$productId, $productName, $totalQuantity, $balanceQuantity, $productDetails, ";
  }
}

class ProductDetail {
  ProductDetail({
    required this.productTypeId,
    required this.quantity,
    required this.rate,
    required this.productType,
  });

  final int? productTypeId;
  final int? quantity;
  final int? rate;
  final String? productType;

  ProductDetail copyWith({
    int? productTypeId,
    int? quantity,
    int? rate,
    String? productType,
  }) {
    return ProductDetail(
      productTypeId: productTypeId ?? this.productTypeId,
      quantity: quantity ?? this.quantity,
      rate: rate ?? this.rate,
      productType: productType ?? this.productType,
    );
  }

  factory ProductDetail.fromJson(Map<String, dynamic> json) {
    return ProductDetail(
      productTypeId: json["product_type_id"],
      quantity: json["quantity"],
      rate: json["rate"],
      productType: json["product_type"],
    );
  }

  Map<String, dynamic> toJson() => {
        "product_type_id": productTypeId,
        "quantity": quantity,
        "rate": rate,
        "product_type": productType,
      };

  @override
  String toString() {
    return "$productTypeId, $quantity, $rate, $productType, ";
  }
}

class OrderPlacedBy {
  OrderPlacedBy({
    required this.name,
    required this.employeeCode,
    required this.designation,
  });

  final String? name;
  final String? employeeCode;
  final String? designation;

  OrderPlacedBy copyWith({
    String? name,
    String? employeeCode,
    String? designation,
  }) {
    return OrderPlacedBy(
      name: name ?? this.name,
      employeeCode: employeeCode ?? this.employeeCode,
      designation: designation ?? this.designation,
    );
  }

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

  @override
  String toString() {
    return "$name, $employeeCode, $designation, ";
  }
}
