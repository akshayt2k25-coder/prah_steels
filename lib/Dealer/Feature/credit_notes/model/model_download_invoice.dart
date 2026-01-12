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
  String? companyName;
  String? companyAddress;
  String? companyGst;
  String? companyPan;
  String? companyState;
  String? companyStateCode;
  String? companyEmail;
  String? companyPh;

  Branch? branch1;

  String? invoiceNumber;
  String? invoiceDate;
  String? refNo;
  String? refDate;

  String? customerCode;
  String? customerName;
  String? customerNumber;
  String? customerGst;
  String? customerPan;

  String? billingAddress;
  String? shippingAddress;

  String? ewayBillNumber;
  String? ewayBillDate;
  String? vehicleNo;
  String? transporterName;
  String? driverNumber;

  String? paymentDueDate;
  String? paymentTerm;
  String? shippingTerms;
  String? segment;
  String? remarks;

  String? qrCode;
  String? ackNo;
  String? ackDt;
  String? irnNo;
  String? qrPath;

  double? docTotal;
  double? roundOff;

  Invoice({
    this.companyName,
    this.companyAddress,
    this.companyGst,
    this.companyPan,
    this.companyState,
    this.companyStateCode,
    this.companyEmail,
    this.companyPh,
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
    this.docTotal,
    this.roundOff,
  });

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
      docTotal: json['doc_total']?.toDouble(),
      roundOff: json['round_off']?.toDouble(),
    );
  }
}
class Branch {
  String? compName;
  String? locStreet;
  String? locBlock;
  String? locBuilding;
  String? locCity;
  String? locZipcode;
  String? locPanNo;
  String? locCinNo;
  String? locCountryName;
  String? locStateName;
  String? locGstn;
  String? locStatCode;
  String? locStaGstn;
  String? locGstType;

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
  String? itemCode;
  String? description;
  String? hsnCode;
  double? quantity;
  String? uom;
  double? unitPrice;
  double? lineTotal;

  double? cgstRate;
  double? cgstAmount;
  double? sgstRate;
  double? sgstAmount;
  double? igstRate;
  double? igstAmount;

  double? tcsRate;
  double? tcsAmount;
  double? discount;

  InvoiceItem({
    this.itemCode,
    this.description,
    this.hsnCode,
    this.quantity,
    this.uom,
    this.unitPrice,
    this.lineTotal,
    this.cgstRate,
    this.cgstAmount,
    this.sgstRate,
    this.sgstAmount,
    this.igstRate,
    this.igstAmount,
    this.tcsRate,
    this.tcsAmount,
    this.discount,
  });

  factory InvoiceItem.fromJson(Map<String, dynamic> json) {
    return InvoiceItem(
      itemCode: json['item_code'],
      description: json['description'],
      hsnCode: json['hsn_code'],
      quantity: json['quantity']?.toDouble(),
      uom: json['uom'],
      unitPrice: json['unit_price']?.toDouble(),
      lineTotal: json['line_total']?.toDouble(),
      cgstRate: json['cgst_rate']?.toDouble(),
      cgstAmount: json['cgst_amount']?.toDouble(),
      sgstRate: json['sgst_rate']?.toDouble(),
      sgstAmount: json['sgst_amount']?.toDouble(),
      igstRate: json['igst_rate']?.toDouble(),
      igstAmount: json['igst_amount']?.toDouble(),
      tcsRate: json['tcs_rate']?.toDouble(),
      tcsAmount: json['tcs_amount']?.toDouble(),
      discount: json['discount']?.toDouble(),
    );
  }
}
