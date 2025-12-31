import 'package:prabhusteels/Se/feature/create_order/model/model_createorder.dart';

class CasualOrderModel {
  int? dealerId;
  int? asoId;
  String? areaSalesOfficeName;
  int? leadId;
  String? purposeOfVisit;
  String? newOrder;
  String? remarks;
  int? orderType;
  int? customerTypeId;
  int? paymentTermsId;
  String? creditDays;
  String? billingDate;
  String? deliveryDate;
  List<OrderItem>? orderItems;
  num? totalAmount;
  String? status;
  String? scheme;
  int? vehicleCategoryId;
  String? vehicleType;
  String? vehicleNumber;
  String? driverName;
  String? driverPhone;
  String? additionalInformation;
  String? source;
  List<String>? attachment;

  CasualOrderModel({
    this.dealerId,
    this.asoId,
    this.areaSalesOfficeName,
    this.leadId,
    this.purposeOfVisit,
    this.newOrder,
    this.remarks,
    this.orderType,
    this.customerTypeId,
    this.paymentTermsId,
    this.creditDays,
    this.billingDate,
    this.deliveryDate,
    this.attachment,
    this.totalAmount,
    this.status,
    this.orderItems,
    this.scheme,
    this.vehicleCategoryId,
    this.vehicleType,
    this.vehicleNumber,
    this.driverName,
    this.driverPhone,
    this.additionalInformation,
    this.source,
  });

  CasualOrderModel copyWith({
    int? dealerId,
    int? asoId,
    String? areaSalesOfficeName,
    int? leadId,
    String? purposeOfVisit,
    String? newOrder,
    String? remarks,
    int? orderType,
    int? customerTypeId,
    int? paymentTermsId,
    String? creditDays,
    String? billingDate,
    String? deliveryDate,
    List<String>? attachment,
    List<OrderItem>? orderItems,
    num? totalAmount,
    String? status,
    String? scheme,
    int? vehicleCategoryId,
    String? vehicleType,
    String? vehicleNumber,
    String? driverName,
    String? driverPhone,
    String? additionalInformation,
    String? source,
  }) {
    return CasualOrderModel(
      dealerId: dealerId ?? this.dealerId,
      asoId: asoId ?? this.asoId,
      areaSalesOfficeName: areaSalesOfficeName ?? this.areaSalesOfficeName,
      leadId: leadId ?? this.leadId,
      purposeOfVisit: purposeOfVisit ?? this.purposeOfVisit,
      newOrder: newOrder ?? this.newOrder,
      remarks: remarks ?? this.remarks,
      orderType: orderType ?? this.orderType,
      customerTypeId: customerTypeId ?? this.customerTypeId,
      paymentTermsId: paymentTermsId ?? this.paymentTermsId,
      creditDays: creditDays ?? this.creditDays,
      billingDate: billingDate ?? this.billingDate,
      deliveryDate: deliveryDate ?? this.deliveryDate,
      attachment: attachment ?? this.attachment,
      orderItems: orderItems ?? this.orderItems,
      totalAmount: totalAmount ?? this.totalAmount,
      status: status ?? this.status,
      scheme: scheme ?? this.scheme,
      vehicleCategoryId: vehicleCategoryId ?? this.vehicleCategoryId,
      vehicleType: vehicleType ?? this.vehicleType,
      vehicleNumber: vehicleNumber ?? this.vehicleNumber,
      driverName: driverName ?? this.driverName,
      driverPhone: driverPhone ?? this.driverPhone,
      additionalInformation:
          additionalInformation ?? this.additionalInformation,
      source: source ?? this.source,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'dealer_id': dealerId,
      'aso_id': asoId,
      "lead_id": leadId,
      'purpose_of_visit': purposeOfVisit,
      'new_order': newOrder,
      'remarks': remarks,
      'order_type': orderType,
      'customer_type_id': customerTypeId,
      'payment_terms_id': paymentTermsId,
      'credit_days': creditDays,
      'billing_date': billingDate,
      'delivery_date': deliveryDate,
      'attachments': attachment,
      'order_items': orderItems?.map((item) => item.toJson()).toList(),
      'total_amount': totalAmount,
      'status': status,
      'scheme': scheme,
      'vehicle_category_id': vehicleCategoryId,
      'vehicle_type': vehicleType,
      'vehicle_number': vehicleNumber,
      'driver_name': driverName,
      'driver_phone': driverPhone,
      'additional_information': additionalInformation,
      'source': source,
    };
  }

  factory CasualOrderModel.fromJson(Map<String, dynamic> json) {
    return CasualOrderModel(
      dealerId: json['dealer_id'],
      asoId: json['aso_id'],
      leadId: json['lead_id'],
      areaSalesOfficeName: _stringOrNil(json['area_sales_office_name']),
      purposeOfVisit: _stringOrNil(json['purpose_of_visit']),
      newOrder: _stringOrNil(json['new_order']),
      remarks: _stringOrNil(json['remarks']),
      orderType: json['order_type'],
      customerTypeId: json['customer_type_id'],
      paymentTermsId: json['payment_terms_id'],
      creditDays: _stringOrNil(json['credit_days']),
      billingDate: _stringOrNil(json['billing_date']),
      deliveryDate: _stringOrNil(json['delivery_date']),
      attachment: (json["attachments"] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList(),
      totalAmount: json['total_amount'],
      orderItems: json['order_items'] != null
          ? List<OrderItem>.from(
              json['order_items'].map((item) => OrderItem.fromJson(item)))
          : [],
      status: _stringOrNil(json['status']),
      scheme: _stringOrNil(json['scheme']),
      vehicleCategoryId: json['vehicle_category_id'],
      vehicleType: _stringOrNil(json['vehicle_type']),
      vehicleNumber: _stringOrNil(json['vehicle_number']),
      driverName: _stringOrNil(json['driver_name']),
      driverPhone: _stringOrNil(json['driver_phone']),
      source: _stringOrNil(json['source']),
      additionalInformation: _stringOrNil(json['additional_information']),
    );
  }

  /// Helper to default null or empty strings to 'nil'
  static String _stringOrNil(dynamic value) {
    if (value == null || value.toString().trim().isEmpty) {
      return 'nil';
    }
    return value.toString();
  }
}
