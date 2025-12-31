class Modeldealercreatenotedetailedview {
  Modeldealercreatenotedetailedview(  {
    this.orderId,
    this.orderType,
    this.paymentType,
    this.creditNoteDate,
    this.creditNoteNumber,
    this.billingDate,
    this.invoiceNumber,
    this.returnProducts,
    this.productName, this.productCode,
    this.totalReturnQuantity,
    this.totalAmount,
    this.totalTon,
  });

  final int? orderId;
  final String? orderType;
  final String? paymentType;
  final String? creditNoteDate;
  final String? creditNoteNumber;
  final String? productName;
  final String? productCode;
  final String? billingDate;
  final String? invoiceNumber;
  final List<ReturnProduct>? returnProducts;
  final num? totalReturnQuantity;
  final num? totalAmount;
  final num? totalTon;

  Modeldealercreatenotedetailedview copyWith({
    int? orderId,
    String? orderType,
    String? paymentType,
    String? creditNoteDate,
    String? creditNoteNumber,
    String? billingDate,
    String? invoiceNumber,
    List<ReturnProduct>? returnProducts,
    num? totalReturnQuantity,
    num? totalAmount,
  }) {
    return Modeldealercreatenotedetailedview(
      orderId: orderId ?? this.orderId,
      orderType: orderType ?? this.orderType,
      paymentType: paymentType ?? this.paymentType,
      creditNoteDate: creditNoteDate ?? this.creditNoteDate,
      creditNoteNumber: creditNoteNumber ?? this.creditNoteNumber,
      billingDate: billingDate ?? this.billingDate,
      invoiceNumber: invoiceNumber ?? this.invoiceNumber,
      returnProducts: returnProducts ?? this.returnProducts,
      totalReturnQuantity: totalReturnQuantity ?? this.totalReturnQuantity,
      totalAmount: totalAmount ?? this.totalAmount,
    );
  }

  factory Modeldealercreatenotedetailedview.fromJson(
      Map<String, dynamic> json) {
    return Modeldealercreatenotedetailedview(
      orderId: json["order_id"],
      orderType: json["order_type"],
      productCode: json["product_code"],
      productName: json["product_name"],
      paymentType: json["payment_type"],
       totalTon: json["total_ton"],
      creditNoteDate: json["credit_note_date"],
      creditNoteNumber: json["credit_note_number"],
      billingDate: json["billing_date"],
      invoiceNumber: json["invoice_number"],
      returnProducts: json["return_products"] == null
          ? null
          : List<ReturnProduct>.from(
              json["return_products"]!.map((x) => ReturnProduct.fromJson(x))),
      totalReturnQuantity: json["total_return_quantity"],
      totalAmount: json["total_amount"],
    );
  }

  Map<String, dynamic> toJson() => {
        "order_id": orderId,
        "order_type": orderType,
        "payment_type": paymentType,
        "credit_note_date": creditNoteDate,
        "credit_note_number": creditNoteNumber,
        "billing_date": billingDate,
        "invoice_number": invoiceNumber,
        "return_products": returnProducts?.map((x) => x.toJson()).toList(),
        "total_return_quantity": totalReturnQuantity,
        "total_amount": totalAmount,
      };

  @override
  String toString() {
    return "$orderId, $orderType, $paymentType, $creditNoteDate, $creditNoteNumber, $billingDate, $invoiceNumber, $returnProducts, $totalReturnQuantity, $totalAmount, ";
  }
}

class ReturnProduct {
  ReturnProduct( {
    this.rate,
    this.quantity,
    this.productTypeId,
    this.productType,
    this.pieces, this.tonnage,
  });

  final num? rate;
  final num? quantity;
  final int? productTypeId;
  final String? productType;
    final num? pieces;
  final num? tonnage;
  

  ReturnProduct copyWith({
    num? rate,
    num? quantity,
    int? productTypeId,
    String? productType,
    
  }) {
    return ReturnProduct(
      rate: rate ?? this.rate,
      quantity: quantity ?? this.quantity,
      productTypeId: productTypeId ?? this.productTypeId,
      productType: productType ?? this.productType,
    );
  }

  factory ReturnProduct.fromJson(Map<String, dynamic> json) {
    return ReturnProduct(
      rate: json["rate"],
      quantity: json["quantity"],
      productTypeId: json["product_type_id"],
      productType: json["product_type"],
       pieces: json["pieces"],
        tonnage: json["tonnage"]
    );
  }

  Map<String, dynamic> toJson() => {
        "rate": rate,
        "quantity": quantity,
        "product_type_id": productTypeId,
        "product_type": productType,
      };

  @override
  String toString() {
    return "$rate, $quantity, $productTypeId, $productType, ";
  }
}
