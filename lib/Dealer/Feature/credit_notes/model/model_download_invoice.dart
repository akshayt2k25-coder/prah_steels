class GstInvoiceModel {
  final String? gstNoBp;
  final String? docEntry;
  final String? docNum;
  final String? docDate;
  final String? cardCode;
  final String? cardName;
  final String? itemCode;
  final String? description;
  final String? quantity;
  final String? price;
  final String? lineTotal;
  final String? docTotal;
  final String? cgstAmount;
  final String? sgstAmount;
  final String? igstAmount;
  final String? vehicleNo;
  final String? eWayBill;
  final String? invoiceHeading;
  final String? invoiceDate;

  GstInvoiceModel({
    this.gstNoBp,
    this.docEntry,
    this.docNum,
    this.docDate,
    this.cardCode,
    this.cardName,
    this.itemCode,
    this.description,
    this.quantity,
    this.price,
    this.lineTotal,
    this.docTotal,
    this.cgstAmount,
    this.sgstAmount,
    this.igstAmount,
    this.vehicleNo,
    this.eWayBill,
    this.invoiceHeading,
    this.invoiceDate,
  });

  factory GstInvoiceModel.fromJson(Map<String, dynamic> json) {
    return GstInvoiceModel(
      gstNoBp: json['GSTNOBP'],
      docEntry: json['DocEntry'],
      docNum: json['DocNum'],
      docDate: json['DocDate'],
      cardCode: json['CardCode'],
      cardName: json['CardName'],
      itemCode: json['ItemCode'],
      description: json['Dscription'],
      quantity: json['Quantity'],
      price: json['Price'],
      lineTotal: json['Line Total'],
      docTotal: json['Doc Total'],
      cgstAmount: json['CGSTAmount'],
      sgstAmount: json['SGSTAmount'],
      igstAmount: json['IGSTAmount'],
      vehicleNo: json['U_VehicleNo'],
      eWayBill: json['U_EWayBill'],
      invoiceHeading: json['Invoice Heading'],
      invoiceDate: json['Invoice Date'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'GSTNOBP': gstNoBp,
      'DocEntry': docEntry,
      'DocNum': docNum,
      'DocDate': docDate,
      'CardCode': cardCode,
      'CardName': cardName,
      'ItemCode': itemCode,
      'Dscription': description,
      'Quantity': quantity,
      'Price': price,
      'Line Total': lineTotal,
      'Doc Total': docTotal,
      'CGSTAmount': cgstAmount,
      'SGSTAmount': sgstAmount,
      'IGSTAmount': igstAmount,
      'U_VehicleNo': vehicleNo,
      'U_EWayBill': eWayBill,
      'Invoice Heading': invoiceHeading,
      'Invoice Date': invoiceDate,
    };
  }
}
