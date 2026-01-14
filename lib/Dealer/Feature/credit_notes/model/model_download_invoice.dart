class ModelInvoice {
  Invoice? invoice;
  List<InvoiceItem>? items;

  ModelInvoice({this.invoice, this.items});

  factory ModelInvoice.fromJson(Map<String, dynamic> json) {
    return ModelInvoice(
      invoice:
          json['invoice'] != null ? Invoice.fromJson(json['invoice']) : null,
      items: json['items'] != null
          ? List<InvoiceItem>.from(
              json['items'].map((x) => InvoiceItem.fromJson(x)))
          : null,
    );
  }
}

class Invoice {
  final String? companyName;
  final String? companyAddress;
  final String? companyGst;
  final String? companyPan;
  final String? companyState;
  final String? companyStateCode;
  final String? companyEmail;
  final String? companyPh;
  final List<String> branches;
  final Branch? branch1;
  final String? invoiceNumber;
  final String? invoiceDate;
  final String? refNo;
  final String? refDate;
  final String? customerCode;
  final String? customerName;
  final String? customerNumber;
  final String? customerGst;
  final String? customerPan;
  final String? billingAddress;
  final String? shippingAddress;
  final String? ewayBillNumber;
  final String? ewayBillDate;
  final String? vehicleNo;
  final String? transporterName;
  final String? driverNumber;
  final String? paymentDueDate;
  final String? paymentTerm;
  final String? shippingTerms;
  final String? segment;
  final String? remarks;
  final String? qrCode;
  final String? ackNo;
  final String? ackDt;
  final String? irnNo;
  final String? qrPath;
  final double docTotal;
  final double roundOff;
  final String? branch;
  final String? IFSC;
  final String? AccNo;
  final String? BankName;
  final String? BankAcc;

  Invoice(
      {this.companyName,
      this.companyAddress,
      this.companyGst,
      this.companyPan,
      this.companyState,
      this.companyStateCode,
      this.companyEmail,
      this.companyPh,
      required this.branches,
      this.branch1,
      this.invoiceNumber,
      this.invoiceDate,
      this.refNo,
      this.refDate,
      this.customerCode,
      this.customerName,
      this.customerNumber,
      this.customerGst,
      this.customerPan,
      this.billingAddress,
      this.shippingAddress,
      this.ewayBillNumber,
      this.ewayBillDate,
      this.vehicleNo,
      this.transporterName,
      this.driverNumber,
      this.paymentDueDate,
      this.paymentTerm,
      this.shippingTerms,
      this.segment,
      this.remarks,
      this.qrCode,
      this.ackNo,
      this.ackDt,
      this.irnNo,
      this.qrPath,
      required this.docTotal,
      required this.roundOff,
      this.branch,
      this.IFSC,
      this.AccNo,
      this.BankName,
      this.BankAcc});

  factory Invoice.fromJson(Map<String, dynamic> json) {
    return Invoice(
      companyName: json['company_name'],
      companyAddress: json['company_address'],
      companyGst: json['company_gst'],
      companyPan: json['company_pan'],
      companyState: json['company_state'],
      companyStateCode: json['company_state_code'],
      companyEmail: json['company_email'],
      companyPh: json['company_ph'],
      branches: (json['branches'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
      branch1:
          json['branch1'] != null ? Branch.fromJson(json['branch1']) : null,
      invoiceNumber: json['invoice_number'],
      invoiceDate: json['invoice_date'],
      refNo: json['ref_no'],
      refDate: json['ref_date'],
      customerCode: json['customer_code'],
      customerName: json['customer_name'],
      customerNumber: json['customer_number'],
      customerGst: json['customer_gst'],
      customerPan: json['customer_pan'],
      billingAddress: json['billing_address'],
      shippingAddress: json['shipping_address'],
      ewayBillNumber: json['eway_bill_number'],
      ewayBillDate: json['eway_bill_date'],
      vehicleNo: json['vehicle_no'],
      transporterName: json['transporter_name'],
      driverNumber: json['driver_number'],
      paymentDueDate: json['payment_due_date'],
      paymentTerm: json['payment_term'],
      shippingTerms: json['shipping_terms'],
      segment: json['segment'],
      remarks: json['remarks'],
      qrCode: json['qr_code'],
      ackNo: json['ack_no'],
      ackDt: json['ack_dt'],
      irnNo: json['irn_no'],
      qrPath: json['qr_path'],
      docTotal: (json['doc_total'] ?? 0).toDouble(),
      roundOff: (json['round_off'] ?? 0).toDouble(),
      branch: json['Branch'],
      IFSC: json['IFSC'],
      AccNo: json['AccNo'],
      BankName: json['BankName'],
      BankAcc: json['BankAcc']
    );
  }
}

class Branch {
  final String? compName;
  final String? locStreet;
  final String? locBlock;
  final String? locBuilding;
  final String? locCity;
  final String? locZipcode;
  final String? locPanNo;
  final String? locCinNo;
  final String? locCountryName;
  final String? locStateName;
  final String? locGstn;
  final String? locStatCode;
  final String? locStaGstn;
  final String? locGstType;

  Branch({
    this.compName,
    this.locStreet,
    this.locBlock,
    this.locBuilding,
    this.locCity,
    this.locZipcode,
    this.locPanNo,
    this.locCinNo,
    this.locCountryName,
    this.locStateName,
    this.locGstn,
    this.locStatCode,
    this.locStaGstn,
    this.locGstType,
  });

  factory Branch.fromJson(Map<String, dynamic> json) {
    return Branch(
      compName: json['CompName'],
      locStreet: json['Loc Street'],
      locBlock: json['Loc Block'],
      locBuilding: json['Loc Building'],
      locCity: json['Loc City'],
      locZipcode: json['Loc Zipcode'],
      locPanNo: json['Loc PAN No'],
      locCinNo: json['Loc CIN No'],
      locCountryName: json['Loc Country Name'],
      locStateName: json['Loc State Name'],
      locGstn: json['LocGSTN'],
      locStatCode: json['LocStatCod'],
      locStaGstn: json['LocStaGSTN'],
      locGstType: json['LocGSTType'],
    );
  }
}

class InvoiceItem {
  final String? itemCode;
  final String? description;
  final String? pieces;
  final String? hsnCode;
  final double quantity;
  final String? uom;
  final double unitPrice;
  final double lineTotal;
  final double cgstRate;
  final double cgstAmount;
  final double sgstRate;
  final double sgstAmount;
  final double igstRate;
  final double igstAmount;
  final double tcsRate;
  final double tcsAmount;
  final double discount;

  InvoiceItem({
    this.itemCode,
    this.description,
    this.pieces,
    this.hsnCode,
    required this.quantity,
    this.uom,
    required this.unitPrice,
    required this.lineTotal,
    required this.cgstRate,
    required this.cgstAmount,
    required this.sgstRate,
    required this.sgstAmount,
    required this.igstRate,
    required this.igstAmount,
    required this.tcsRate,
    required this.tcsAmount,
    required this.discount,
  });

  factory InvoiceItem.fromJson(Map<String, dynamic> json) {
    return InvoiceItem(
      itemCode: json['item_code'],
      description: json['description'],
      hsnCode: json['hsn_code'],
      pieces: json['U_AQty'],
      quantity: (json['quantity'] ?? 0).toDouble(),
      uom: json['uom'],
      unitPrice: (json['unit_price'] ?? 0).toDouble(),
      lineTotal: (json['line_total'] ?? 0).toDouble(),
      cgstRate: (json['cgst_rate'] ?? 0).toDouble(),
      cgstAmount: (json['cgst_amount'] ?? 0).toDouble(),
      sgstRate: (json['sgst_rate'] ?? 0).toDouble(),
      sgstAmount: (json['sgst_amount'] ?? 0).toDouble(),
      igstRate: (json['igst_rate'] ?? 0).toDouble(),
      igstAmount: (json['igst_amount'] ?? 0).toDouble(),
      tcsRate: (json['tcs_rate'] ?? 0).toDouble(),
      tcsAmount: (json['tcs_amount'] ?? 0).toDouble(),
      discount: (json['discount'] ?? 0).toDouble(),
    );
  }
}
