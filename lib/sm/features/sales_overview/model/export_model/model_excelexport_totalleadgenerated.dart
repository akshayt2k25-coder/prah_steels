class ModelExcelexportTotalleadgenerated {
  ModelExcelexportTotalleadgenerated({
    this.serialNo,
    this.customerType,
    this.customerName,
    this.city,
    this.location,
    this.phone,
    this.address,
    this.district,
    this.typeOfVisit,
    this.constructionType,
    this.stageOfConstruction,
    this.followUpDate,
    this.leadScore,
    this.leadSource,
    this.sourceName,
    this.totalQuantity,
    this.status,
    this.lostVolume,
    this.lostToCompetitor,
    this.reasonForLost,
    this.orderTotalAmount,
    this.dealerName,
    this.paymentTerm,
    this.orderItems,
    this.employeeName,
    this.employeeCode,
  });

  final int? serialNo;
  final String? customerType;
  final String? customerName;
  final String? city;
  final String? location;
  final String? phone;
  final String? address;
  final String? district;
  final String? typeOfVisit;
  final String? constructionType;
  final String? stageOfConstruction;
  final String? followUpDate;
  final String? leadScore;
  final String? leadSource;
  final String? sourceName;
  final num? totalQuantity;
  final String? status;
  final num? lostVolume;
  final String? lostToCompetitor;
  final String? reasonForLost;
  final num? orderTotalAmount;
  final String? dealerName;
  final String? paymentTerm;
  final String? orderItems;
  final String? employeeName;
  final String? employeeCode;

  factory ModelExcelexportTotalleadgenerated.fromJson(
      Map<String, dynamic> json) {
    return ModelExcelexportTotalleadgenerated(
      serialNo: json['serial_no'] ?? 0,
      customerType: json['customer_type'] ?? 'Nil',
      customerName: json['customer_name'] ?? 'Nil',
      city: json['city'] ?? 'Nil',
      location: json['location'] ?? 'Nil',
      phone: json['phone'] ?? 'Nil',
      address: json['address'] ?? 'Nil',
      district: json['district'] ?? 'Nil',
      typeOfVisit: json['type_of_visit'] ?? 'Nil',
      constructionType: json['construction_type'] ?? 'Nil',
      stageOfConstruction: json['stage_of_construction'] ?? 'Nil',
      followUpDate: json['follow_up_date'] ?? 'Nil',
      leadScore: json['lead_score'] ?? 'Nil',
      leadSource: json['lead_source'] ?? 'Nil',
      sourceName: json['source_name'] ?? 'Nil',
      totalQuantity: (json['total_quantity'] as num?)?.toDouble() ?? 0.0,
      status: json['status'] ?? 'Nil',
      lostVolume: (json['lost_volume'] as num?)?.toDouble() ?? 0.0,
      lostToCompetitor: json['lost_to_competitor'] ?? 'Nil',
      reasonForLost: json['reason_for_lost'] ?? 'Nil',
      orderTotalAmount: (json['order_total_amount'] as num?)?.toDouble() ?? 0.0,
      dealerName: json['dealer_name'] ?? 'Nil',
      paymentTerm: json['payment_term'] ?? 'Nil',
      orderItems: json['order_items'] ?? 'Nil',
      employeeName: json['employee_name'] ?? 'Nil',
      employeeCode: json['employee_code'] ?? 'Nil',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'serial_no': serialNo,
      'customer_type': customerType,
      'customer_name': customerName,
      'city': city,
      'location': location,
      'phone': phone,
      'address': address,
      'district': district,
      'type_of_visit': typeOfVisit,
      'construction_type': constructionType,
      'stage_of_construction': stageOfConstruction,
      'follow_up_date': followUpDate,
      'lead_score': leadScore,
      'lead_source': leadSource,
      'source_name': sourceName,
      'total_quantity': totalQuantity,
      'status': status,
      'lost_volume': lostVolume,
      'lost_to_competitor': lostToCompetitor,
      'reason_for_lost': reasonForLost,
      'order_total_amount': orderTotalAmount,
      'dealer_name': dealerName,
      'payment_term': paymentTerm,
      'order_items': orderItems,
      'employee_name': employeeName,
      'employee_code': employeeCode,
    };
  }

  ModelExcelexportTotalleadgenerated copyWith({
    int? serialNo,
    String? customerType,
    String? customerName,
    String? city,
    String? location,
    String? phone,
    String? address,
    String? district,
    String? typeOfVisit,
    String? constructionType,
    String? stageOfConstruction,
    String? followUpDate,
    String? leadScore,
    String? leadSource,
    String? sourceName,
    num? totalQuantity,
    String? status,
    double? lostVolume,
    String? lostToCompetitor,
    String? reasonForLost,
    num? orderTotalAmount,
    String? dealerName,
    String? paymentTerm,
    String? orderItems,
    String? employeeName,
    String? employeeCode,
  }) {
    return ModelExcelexportTotalleadgenerated(
      serialNo: serialNo ?? this.serialNo,
      customerType: customerType ?? this.customerType,
      customerName: customerName ?? this.customerName,
      city: city ?? this.city,
      location: location ?? this.location,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      district: district ?? this.district,
      typeOfVisit: typeOfVisit ?? this.typeOfVisit,
      constructionType: constructionType ?? this.constructionType,
      stageOfConstruction: stageOfConstruction ?? this.stageOfConstruction,
      followUpDate: followUpDate ?? this.followUpDate,
      leadScore: leadScore ?? this.leadScore,
      leadSource: leadSource ?? this.leadSource,
      sourceName: sourceName ?? this.sourceName,
      totalQuantity: totalQuantity ?? this.totalQuantity,
      status: status ?? this.status,
      lostVolume: lostVolume ?? this.lostVolume,
      lostToCompetitor: lostToCompetitor ?? this.lostToCompetitor,
      reasonForLost: reasonForLost ?? this.reasonForLost,
      orderTotalAmount: orderTotalAmount ?? this.orderTotalAmount,
      dealerName: dealerName ?? this.dealerName,
      paymentTerm: paymentTerm ?? this.paymentTerm,
      orderItems: orderItems ?? this.orderItems,
      employeeName: employeeName ?? this.employeeName,
      employeeCode: employeeCode ?? this.employeeCode,
    );
  }
}
