class ModelCreditnotedownload {
  ModelCreditnotedownload({
    this.company,
    this.qrCode = "",
    this.creditMemo,
    this.customerDetails,
    this.ewayBill,
    this.originalReference,
    this.contactDetails,
    this.items = const [],
    this.summary,
  });

  final Company? company;
  final String qrCode;
  final CreditMemo? creditMemo;
  final CustomerDetails? customerDetails;
  final EwayBill? ewayBill;
  final EwayBill? originalReference;
  final ContactDetails? contactDetails;
  final List<Item> items;
  final Summary? summary;

  ModelCreditnotedownload copyWith({
    Company? company,
    String? qrCode,
    CreditMemo? creditMemo,
    CustomerDetails? customerDetails,
    EwayBill? ewayBill,
    EwayBill? originalReference,
    ContactDetails? contactDetails,
    List<Item>? items,
    Summary? summary,
  }) {
    return ModelCreditnotedownload(
      company: company ?? this.company,
      qrCode: qrCode ?? this.qrCode,
      creditMemo: creditMemo ?? this.creditMemo,
      customerDetails: customerDetails ?? this.customerDetails,
      ewayBill: ewayBill ?? this.ewayBill,
      originalReference: originalReference ?? this.originalReference,
      contactDetails: contactDetails ?? this.contactDetails,
      items: items ?? this.items,
      summary: summary ?? this.summary,
    );
  }

  factory ModelCreditnotedownload.fromJson(Map<String, dynamic> json) {
    return ModelCreditnotedownload(
      company:
          json["company"] == null ? null : Company.fromJson(json["company"]),
      qrCode: json["qr_code"] ?? "",
      creditMemo: json["credit_memo"] == null
          ? null
          : CreditMemo.fromJson(json["credit_memo"]),
      customerDetails: json["customer_details"] == null
          ? null
          : CustomerDetails.fromJson(json["customer_details"]),
      ewayBill: json["eway_bill"] == null
          ? null
          : EwayBill.fromJson(json["eway_bill"]),
      originalReference: json["original_reference"] == null
          ? null
          : EwayBill.fromJson(json["original_reference"]),
      contactDetails: json["contact_details"] == null
          ? null
          : ContactDetails.fromJson(json["contact_details"]),
      items: json["items"] == null
          ? []
          : List<Item>.from(json["items"]!.map((x) => Item.fromJson(x))),
      summary:
          json["summary"] == null ? null : Summary.fromJson(json["summary"]),
    );
  }

  Map<String, dynamic> toJson() => {
        "company": company?.toJson(),
        "qr_code": qrCode,
        "credit_memo": creditMemo?.toJson(),
        "customer_details": customerDetails?.toJson(),
        "eway_bill": ewayBill?.toJson(),
        "original_reference": originalReference?.toJson(),
        "contact_details": contactDetails?.toJson(),
        "items": items.map((x) => x.toJson()).toList(),
        "summary": summary?.toJson(),
      };

  @override
  String toString() {
    return "$company, $qrCode, $creditMemo, $customerDetails, $ewayBill, $originalReference, $contactDetails, $items, $summary, ";
  }
}

class Company {
  Company({
    this.companyName = "",
    this.companyAddress = "",
    this.pan = "",
    this.email = "",
    this.phone = "",
    this.gstNo = "",
    this.gstType = "",
  });

  final String companyName;
  final String companyAddress;
  final String pan;
  final String email;
  final String phone;
  final String gstNo;
  final String gstType;

  Company copyWith({
    String? companyName,
    String? companyAddress,
    String? pan,
    String? email,
    String? phone,
    String? gstNo,
    String? gstType,
  }) {
    return Company(
      companyName: companyName ?? this.companyName,
      companyAddress: companyAddress ?? this.companyAddress,
      pan: pan ?? this.pan,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      gstNo: gstNo ?? this.gstNo,
      gstType: gstType ?? this.gstType,
    );
  }

  factory Company.fromJson(Map<String, dynamic> json) {
    return Company(
      companyName: json["company_name"] ?? "",
      companyAddress: json["company_address"] ?? "",
      pan: json["pan"] ?? "",
      email: json["email"] ?? "",
      phone: json["phone"] ?? "",
      gstNo: json["gst_no"] ?? "",
      gstType: json["gst_type"] ?? "",
    );
  }

  Map<String, dynamic> toJson() => {
        "company_name": companyName,
        "company_address": companyAddress,
        "pan": pan,
        "email": email,
        "phone": phone,
        "gst_no": gstNo,
        "gst_type": gstType,
      };

  @override
  String toString() {
    return "$companyName, $companyAddress, $pan, $email, $phone, $gstNo, $gstType, ";
  }
}

class ContactDetails {
  ContactDetails({
    this.name = "",
    this.contactNumber,
    this.emailId = "",
  });

  final String name;
  final dynamic contactNumber;
  final String emailId;

  ContactDetails copyWith({
    String? name,
    dynamic contactNumber,
    String? emailId,
  }) {
    return ContactDetails(
      name: name ?? this.name,
      contactNumber: contactNumber ?? this.contactNumber,
      emailId: emailId ?? this.emailId,
    );
  }

  factory ContactDetails.fromJson(Map<String, dynamic> json) {
    return ContactDetails(
      name: json["name"] ?? "",
      contactNumber: json["contact_number"],
      emailId: json["email_id"] ?? "",
    );
  }

  Map<String, dynamic> toJson() => {
        "name": name,
        "contact_number": contactNumber,
        "email_id": emailId,
      };

  @override
  String toString() {
    return "$name, $contactNumber, $emailId, ";
  }
}

class CreditMemo {
  CreditMemo({
    this.number = "",
    this.date,
    this.customerRefNo,
    this.ackNo = "",
    this.ackDate = "",
    this.irnNo = "",
  });

  final String number;
  final DateTime? date;
  final dynamic customerRefNo;
  final String ackNo;
  final String ackDate;
  final String irnNo;

  CreditMemo copyWith({
    String? number,
    DateTime? date,
    dynamic customerRefNo,
    String? ackNo,
    String? ackDate,
    String? irnNo,
  }) {
    return CreditMemo(
      number: number ?? this.number,
      date: date ?? this.date,
      customerRefNo: customerRefNo ?? this.customerRefNo,
      ackNo: ackNo ?? this.ackNo,
      ackDate: ackDate ?? this.ackDate,
      irnNo: irnNo ?? this.irnNo,
    );
  }

  factory CreditMemo.fromJson(Map<String, dynamic> json) {
    return CreditMemo(
      number: json["number"] ?? "",
      date: DateTime.tryParse(json["date"] ?? ""),
      customerRefNo: json["customer_ref_no"],
      ackNo: json["ack_no"] ?? "",
      ackDate: json["ack_date"] ?? "",
      irnNo: json["irn_no"] ?? "",
    );
  }

  Map<String, dynamic> toJson() => {
        "number": number,
        "date": date?.toIso8601String(),
        "customer_ref_no": customerRefNo,
        "ack_no": ackNo,
        "ack_date": ackDate,
        "irn_no": irnNo,
      };

  @override
  String toString() {
    return "$number, $date, $customerRefNo, $ackNo, $ackDate, $irnNo, ";
  }
}

class CustomerDetails {
  CustomerDetails({
    this.customerName = "",
    this.customerCode = "",
    this.billingAddress = "",
    this.deliveryAddress = "",
    this.gstNo = "",
  });

  final String customerName;
  final String customerCode;
  final String billingAddress;
  final String deliveryAddress;
  final String gstNo;

  CustomerDetails copyWith({
    String? customerName,
    String? customerCode,
    String? billingAddress,
    String? deliveryAddress,
    String? gstNo,
  }) {
    return CustomerDetails(
      customerName: customerName ?? this.customerName,
      customerCode: customerCode ?? this.customerCode,
      billingAddress: billingAddress ?? this.billingAddress,
      deliveryAddress: deliveryAddress ?? this.deliveryAddress,
      gstNo: gstNo ?? this.gstNo,
    );
  }

  factory CustomerDetails.fromJson(Map<String, dynamic> json) {
    return CustomerDetails(
      customerName: json["customer_name"] ?? "",
      customerCode: json["customer_code"] ?? "",
      billingAddress: json["billing_address"] ?? "",
      deliveryAddress: json["delivery_address"] ?? "",
      gstNo: json["gst_no"] ?? "",
    );
  }

  Map<String, dynamic> toJson() => {
        "customer_name": customerName,
        "customer_code": customerCode,
        "billing_address": billingAddress,
        "delivery_address": deliveryAddress,
        "gst_no": gstNo,
      };

  @override
  String toString() {
    return "$customerName, $customerCode, $billingAddress, $deliveryAddress, $gstNo, ";
  }
}

class EwayBill {
  EwayBill({
    this.number = "",
    this.date = "",
  });

  final String number;
  final String date;

  EwayBill copyWith({
    String? number,
    String? date,
  }) {
    return EwayBill(
      number: number ?? this.number,
      date: date ?? this.date,
    );
  }

  factory EwayBill.fromJson(Map<String, dynamic> json) {
    return EwayBill(
      number: json["number"] ?? "",
      date: json["date"] ?? "",
    );
  }

  Map<String, dynamic> toJson() => {
        "number": number,
        "date": date,
      };

  @override
  String toString() {
    return "$number, $date, ";
  }
}

class Item {
  Item({
    this.itemCode = "",
    this.itemName = "",
    this.quantity = 0,
    this.unitPrice = 0,
    this.unitTotal = 0,
    this.lineTotal = 0,
    this.cgstRate = 0,
    this.cgstAmount = 0,
    this.sgstRate = 0,
    this.sgstAmount = 0,
    this.igstRate = 0,
    this.igstAmount = 0,
  });

  final String itemCode;
  final String itemName;
  final num quantity;
  final num unitPrice;
  final num unitTotal; // Added
  final num lineTotal;
  final num cgstRate;
  final num cgstAmount;
  final num sgstRate;
  final num sgstAmount;
  final num igstRate;
  final num igstAmount;

  Item copyWith({
    String? itemCode,
    String? itemName,
    num? quantity,
    num? unitPrice,
    num? unitTotal, // Added
    num? lineTotal,
    num? cgstRate,
    num? cgstAmount,
    num? sgstRate,
    num? sgstAmount,
    num? igstRate,
    num? igstAmount,
  }) {
    return Item(
      itemCode: itemCode ?? this.itemCode,
      itemName: itemName ?? this.itemName,
      quantity: quantity ?? this.quantity,
      unitPrice: unitPrice ?? this.unitPrice,
      unitTotal: unitTotal ?? this.unitTotal, // Added
      lineTotal: lineTotal ?? this.lineTotal,
      cgstRate: cgstRate ?? this.cgstRate,
      cgstAmount: cgstAmount ?? this.cgstAmount,
      sgstRate: sgstRate ?? this.sgstRate,
      sgstAmount: sgstAmount ?? this.sgstAmount,
      igstRate: igstRate ?? this.igstRate,
      igstAmount: igstAmount ?? this.igstAmount,
    );
  }

  factory Item.fromJson(Map<String, dynamic> json) {
    return Item(
      itemCode: json["item_code"] ?? "",
      itemName: json["item_name"] ?? "",
      quantity: json["quantity"] ?? 0,
      unitPrice: json["unit_price"] ?? 0,
      unitTotal: json["unit_total"] ?? 0, // Added
      lineTotal: json["line_total"] ?? 0,
      cgstRate: json["cgst_rate"] ?? 0,
      cgstAmount: json["cgst_amount"] ?? 0,
      sgstRate: json["sgst_rate"] ?? 0,
      sgstAmount: json["sgst_amount"] ?? 0,
      igstRate: json["igst_rate"] ?? 0,
      igstAmount: json["igst_amount"] ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
        "item_code": itemCode,
        "item_name": itemName,
        "quantity": quantity,
        "unit_price": unitPrice,
        "unit_total": unitTotal, // Added
        "line_total": lineTotal,
        "cgst_rate": cgstRate,
        "cgst_amount": cgstAmount,
        "sgst_rate": sgstRate,
        "sgst_amount": sgstAmount,
        "igst_rate": igstRate,
        "igst_amount": igstAmount,
      };

  @override
  String toString() {
    return "$itemCode, $itemName, $quantity, $unitPrice, $unitTotal, $lineTotal, $cgstRate, $cgstAmount, $sgstRate, $sgstAmount, $igstRate, $igstAmount";
  }
}

class Summary {
  Summary({
    this.subTotal = 0,
    this.cgstTotal = 0,
    this.sgstTotal = 0,
    this.igstTotal = 0,
    this.grossTotal = 0,
    this.discountPercent = 0,
    this.discountAmount = 0,
    this.roundOff = 0,
    this.total = "",
    this.amountInWords = "",
    this.remarks = "",
  });

  final num subTotal;
  final num cgstTotal;
  final num sgstTotal;
  final num igstTotal;
  final num grossTotal;
  final num discountPercent;
  final num discountAmount;
  final num roundOff;
  final String total;
  final String amountInWords;
  final String remarks;

  Summary copyWith({
    num? subTotal,
    num? cgstTotal,
    num? sgstTotal,
    num? igstTotal,
    num? grossTotal,
    num? discountPercent,
    num? discountAmount,
    num? roundOff,
    String? total,
    String? amountInWords,
    String? remarks,
  }) {
    return Summary(
      subTotal: subTotal ?? this.subTotal,
      cgstTotal: cgstTotal ?? this.cgstTotal,
      sgstTotal: sgstTotal ?? this.sgstTotal,
      igstTotal: igstTotal ?? this.igstTotal,
      grossTotal: grossTotal ?? this.grossTotal,
      discountPercent: discountPercent ?? this.discountPercent,
      discountAmount: discountAmount ?? this.discountAmount,
      roundOff: roundOff ?? this.roundOff,
      total: total ?? this.total,
      amountInWords: amountInWords ?? this.amountInWords,
      remarks: remarks ?? this.remarks,
    );
  }

  factory Summary.fromJson(Map<String, dynamic> json) {
    return Summary(
      subTotal: json["sub_total"] ?? 0,
      cgstTotal: json["cgst_total"] ?? 0,
      sgstTotal: json["sgst_total"] ?? 0,
      igstTotal: json["igst_total"] ?? 0,
      grossTotal: json["gross_total"] ?? 0,
      discountPercent: json["discount_percent"] ?? 0,
      discountAmount: json["discount_amount"] ?? 0,
      roundOff: json["round_off"] ?? 0,
      total: json["total"] ?? "",
      amountInWords: json["amount_in_words"] ?? "",
      remarks: json["remarks"] ?? "",
    );
  }

  Map<String, dynamic> toJson() => {
        "sub_total": subTotal,
        "cgst_total": cgstTotal,
        "sgst_total": sgstTotal,
        "igst_total": igstTotal,
        "gross_total": grossTotal,
        "discount_percent": discountPercent,
        "discount_amount": discountAmount,
        "round_off": roundOff,
        "total": total,
        "amount_in_words": amountInWords,
        "remarks": remarks,
      };

  @override
  String toString() {
    return "$subTotal, $cgstTotal, $sgstTotal, $igstTotal, $grossTotal, $discountPercent, $discountAmount, $roundOff, $total, $amountInWords, $remarks, ";
  }
}
