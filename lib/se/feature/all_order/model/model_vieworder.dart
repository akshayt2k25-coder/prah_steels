import 'package:prabhusteels/Se/feature/create_order/model/model_createorder.dart';

class Vieworder {
  final int? id;
  final OrderType? orderType;
  final int? leadId;
  final Lead? lead;
  final int? dealerId;
  final Dealer? dealer;
  final int? customerTypeId;
  final String? reaonForRejection;
  final String? dispatchedTime;
  final String? intransiteTime;
  final String? deliveredTime;
  final String? acceptedTime;
  final String? scheme;
  final PaymentTerm? paymentTerm;
  final String? creditdays;
  final List<String>? attachment;
  final String? billingDate;
  final String? deliveryDate;
  final num? totalAmount;
  final List<OrderItem>? orderItems;
  final String? status;
  final int? vehicleCategoryId;
  final String? vehicleCategoryName;
  final int? vehicleTypeId;
  final String? vehicleNumber;
  final String? driverName;
  final String? driverPhone;
  final String? additionalInformation;
  final int? createdBy;
  final String? createdAt;
  final String? updatedAt;

  const Vieworder({
    this.id,
    this.orderType,
    this.leadId,
    this.lead,
    this.dealerId,
    this.dealer,
    this.customerTypeId,
    this.reaonForRejection,
    this.dispatchedTime,
    this.intransiteTime,
    this.deliveredTime,
    this.acceptedTime,
    this.scheme,
    this.billingDate,
    this.deliveryDate,
    this.paymentTerm,
    this.creditdays,
    this.attachment,
    this.totalAmount,
    this.orderItems,
    this.status,
    this.vehicleCategoryId,
    this.vehicleCategoryName,
    this.vehicleTypeId,
    this.vehicleNumber,
    this.driverName,
    this.driverPhone,
    this.additionalInformation,
    this.createdBy,
    this.createdAt,
    this.updatedAt,
  });

  factory Vieworder.fromJson(Map<String, dynamic> json) {
    return Vieworder(
      id: json['id'],
      orderType: json['order_type'] != null
          ? OrderType.fromJson(json['order_type'])
          : null,
      leadId: json['id'],
      lead: json['lead'] != null ? Lead.fromJson(json['lead']) : null,
      dealerId: json['dealer_id'],
      dealer: json['dealer'] != null ? Dealer.fromJson(json['dealer']) : null,
      customerTypeId:
          int.tryParse(json['customer_type_id']?.toString() ?? '') ?? 0,
      reaonForRejection: json['reason_for_rejection'] ?? 'No Data',
      dispatchedTime: json['dispatched_time'] ?? 'No Data',
      intransiteTime: json['intransit_time'] ?? 'No Data',
      deliveredTime: json['delivered_time'] ?? 'No Data',
      acceptedTime: json['accepted_time'] ?? 'No Data',
      scheme: json['scheme'] ?? 'No Data',
      paymentTerm: json['payment_term'] != null
          ? PaymentTerm.fromJson(json['payment_term'])
          : null,
      creditdays: json['credit_days'] ?? 'No Data',
      attachment:
          (json['attachment'] as List?)?.map((e) => e.toString()).toList() ??
              [],
      billingDate: json['billing_date'] ?? 'No Data',
      deliveryDate: json['delivery_date'] ?? 'No Data',
      totalAmount: (json['total_amount'] as num?)?.toDouble() ?? 0,
      orderItems: (json['order_items'] as List?)
              ?.map((e) => OrderItem.fromJson(e))
              .toList() ??
          [],
      status: json['status'] ?? 'No Data',
      vehicleCategoryId: json['vehicle_category_id'],
      vehicleCategoryName: json['vehicle_category_name'] ?? 'No Data',
      vehicleTypeId: json['vehicle_type_id'],
      vehicleNumber: json['vehicle_number'] ?? 'No Data',
      driverName: json['driver_name'] ?? 'No Data',
      driverPhone: json['driver_phone'] ?? 'No Data',
      additionalInformation: json['additional_information'] ?? 'No Data',
      createdBy: json['created_by'],
      createdAt: json['created_at'] ?? 'No Data',
      updatedAt: json['updated_at'] ?? 'No Data',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'order_type': orderType?.toJson(),
      'lead_id': leadId,
      'lead': lead?.toJson(),
      'dealer_id': dealerId,
      'dealer': dealer?.toJson(),
      'customer_type_id': customerTypeId,
      'reason_for_rejection': reaonForRejection,
      'dispatched_time': dispatchedTime,
      'intransit_time': intransiteTime,
      'delivered_time': deliveredTime,
      'accepted_time': acceptedTime,
      'scheme': scheme,
      'payment_term': paymentTerm?.toJson(),
      'credit_days': creditdays,
      'attachment': attachment,
      'billing_date': billingDate,
      'delivery_date': deliveryDate,
      'total_amount': totalAmount,
      'order_items': orderItems?.map((e) => e.toJson()).toList(),
      'status': status,
      'vehicle_category_id': vehicleCategoryId,
      'vehicle_category_name': vehicleCategoryName,
      'vehicle_type_id': vehicleTypeId,
      'vehicle_number': vehicleNumber,
      'driver_name': driverName,
      'driver_phone': driverPhone,
      'additional_information': additionalInformation,
      'created_by': createdBy,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}

// -------------------- LEAD --------------------
class Lead {
  final int? id;
  final CustomerType? customerType;
  final String? customerName;
  final String? email;
  final String? phone;
  final String? address;
  final String? instructions;
  final String? recordDetails;
  final String? status;

  const Lead({
    this.id,
    this.customerType,
    this.customerName,
    this.email,
    this.phone,
    this.address,
    this.instructions,
    this.recordDetails,
    this.status,
  });

  factory Lead.fromJson(Map<String, dynamic> json) {
    return Lead(
      id: json['id'],
      customerType: json['customer_type'] != null
          ? CustomerType.fromJson(json['customer_type'])
          : null,
      customerName: json['customer_name'] ?? 'No Data',
      email: json['email'] ?? 'No Data',
      phone: json['phone'] ?? 'No Data',
      address: json['address'] ?? 'No Data',
      instructions: json['instructions'] ?? 'No Data',
      recordDetails: json['record_details'] ?? 'No Data',
      status: json['status'] ?? 'No Data',
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'customer_type': customerType?.toJson(),
        'customer_name': customerName,
        'email': email,
        'phone': phone,
        'address': address,
        'instructions': instructions,
        'record_details': recordDetails,
        'status': status,
      };
}

// -------------------- CUSTOMER TYPE --------------------
class CustomerType {
  final int? id;
  final String? name;

  const CustomerType({this.id, this.name});

  factory CustomerType.fromJson(Map<String, dynamic> json) {
    return CustomerType(
      id: json['id'],
      name: json['name'] ?? 'No Data',
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
      };
}

// -------------------- ORDER TYPE --------------------
class OrderType {
  final int? id;
  final String? name;

  const OrderType({this.id, this.name});

  factory OrderType.fromJson(Map<String, dynamic> json) {
    return OrderType(
      id: json['id'],
      name: json['name'] ?? 'No Data',
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
      };
}

// -------------------- DEALER --------------------
class Dealer {
  final int? id;
  final String? dealerName;
  final String? dealerCode;
  final String? phone;
  final String? email;

  const Dealer({
    this.id,
    this.dealerName,
    this.phone,
    this.email,
    this.dealerCode,
  });

  factory Dealer.fromJson(Map<String, dynamic> json) {
    return Dealer(
      id: json['id'],
      dealerName: json['dealer_name'] ?? 'No Data',
      phone: json['phone'] ?? 'No Data',
      email: json['email'] ?? 'No Data',
      dealerCode: json['dealer_code'] ?? 'No Data',
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'dealer_name': dealerName,
        'dealer_code': dealerCode,
        'phone': phone,
        'email': email,
      };
}

// -------------------- PAYMENT TERM --------------------
class PaymentTerm {
  final int id;
  final String name;

  const PaymentTerm({
    required this.id,
    required this.name,
  });

  factory PaymentTerm.fromJson(Map<String, dynamic> json) {
    return PaymentTerm(
      id: json['id'] ?? 0,
      name: json['name'] ?? 'No Data',
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
      };

  PaymentTerm copyWith({
    int? id,
    String? name,
  }) {
    return PaymentTerm(
      id: id ?? this.id,
      name: name ?? this.name,
    );
  }

  @override
  String toString() => 'PaymentTerm(id: $id, name: $name)';
}

// -------------------- ORDER ITEM --------------------
class OrderItem {
  final int? id;
  final int? orderId;
  final int? productId;
  final Product? product;
  final String? productName;
  final String? productCode;
  final num? totalQuantity;
  final num? totalPieces;
  final num? totalTon;
  final int? priorityQuantity;
  final List<ProductDetail>? productDetails;
  final String? createdAt;
  final String? updatedAt;

  const OrderItem({
    this.id,
    this.orderId,
    this.productId,
    this.product,
    this.productName,
    this.productCode,
    this.totalQuantity,
    this.totalPieces,
    this.totalTon,
    this.priorityQuantity,
    this.productDetails,
    this.createdAt,
    this.updatedAt,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      id: json['id'],
      orderId: json['order_id'],
      productId: json['product_id'],
      productName: json['product_name'],
      productCode: json['product_code'],
      totalQuantity: (json['total_quantity'] as num?)?.toDouble() ?? 0,
      totalPieces: (json['total_pieces'] as num?)?.toDouble() ?? 0,
      totalTon: (json['total_ton'] as num?)?.toDouble() ?? 0,
      priorityQuantity:
          int.tryParse(json['priority_quantity']?.toString() ?? '0') ?? 0,
      productDetails: (json['product_details'] as List?)
              ?.map((e) => ProductDetail.fromJson(e))
              .toList() ??
          [],
      createdAt: json['created_at'] ?? 'No Data',
      updatedAt: json['updated_at'] ?? 'No Data',
      product:
          json['product'] != null ? Product.fromJson(json['product']) : null,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'order_id': orderId,
        'product_id': productId,
        'product': product?.toJson(),
        'total_quantity': totalQuantity,
        'priority_quantity': priorityQuantity,
        'product_details': productDetails?.map((e) => e.toJson()).toList(),
        'created_at': createdAt,
        'updated_at': updatedAt,
      };
}

// -------------------- PRODUCT --------------------
class Product {
  final int? id;
  final String? productName;
  final String? productCode;

  const Product({
    this.id,
    this.productName,
    this.productCode,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      productName: json['product_name'] ?? 'No Data',
      productCode: json['product_code'] ?? 'No Data',
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'product_name': productName,
      };
}
