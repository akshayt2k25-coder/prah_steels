class ModelExcelexportTargetAshiyanaa {
  ModelExcelexportTargetAshiyanaa({
    this.sNo = 0,
    this.invoiceNo = 0,
    this.invoiceTotal = 0.0,
    this.leadCustomer = '',
    this.dealerCode = '',
    this.dealerName = '',
    this.createdBy = '',
    this.createdDate,
    this.createdByDealerCode = '',
    this.createdByDealerName = '',
    this.target = 0,
    this.achieved = 0,
  });

  final int sNo;
  final int invoiceNo;
  final double invoiceTotal;
  final String leadCustomer;
  final String dealerCode;
  final String dealerName;
  final String createdBy;
  final DateTime? createdDate;
  final String createdByDealerCode;
  final String createdByDealerName;
  final num target;
  final num achieved;

  ModelExcelexportTargetAshiyanaa copyWith({
    int? sNo,
    int? invoiceNo,
    double? invoiceTotal,
    String? leadCustomer,
    String? dealerCode,
    String? dealerName,
    String? createdBy,
    DateTime? createdDate,
    String? createdByDealerCode,
    String? createdByDealerName,
    num? target,
    num? achieved,
  }) {
    return ModelExcelexportTargetAshiyanaa(
      sNo: sNo ?? this.sNo,
      invoiceNo: invoiceNo ?? this.invoiceNo,
      invoiceTotal: invoiceTotal ?? this.invoiceTotal,
      leadCustomer: leadCustomer ?? this.leadCustomer,
      dealerCode: dealerCode ?? this.dealerCode,
      dealerName: dealerName ?? this.dealerName,
      createdBy: createdBy ?? this.createdBy,
      createdDate: createdDate ?? this.createdDate,
      createdByDealerCode: createdByDealerCode ?? this.createdByDealerCode,
      createdByDealerName: createdByDealerName ?? this.createdByDealerName,
      target: target ?? this.target,
      achieved: achieved ?? this.achieved,
    );
  }

  factory ModelExcelexportTargetAshiyanaa.fromJson(Map<String, dynamic> json) {
    return ModelExcelexportTargetAshiyanaa(
      sNo: json["S.No"] ?? 0,
      invoiceNo: json["Invoice No"] ?? 0,
      invoiceTotal: (json["Invoice Total"] is String)
          ? double.tryParse(json["Invoice Total"]) ?? 0.0
          : (json["Invoice Total"] ?? 0.0).toDouble(),
      leadCustomer: json["Lead Customer"] ?? '',
      dealerCode: json["Dealer Code"] ?? '',
      dealerName: json["Dealer Name"] ?? '',
      createdBy: json["Created By"] ?? '',
      createdDate: DateTime.tryParse(json["Created Date"] ?? ''),
      createdByDealerCode: json["Created By Dealer Code"] ?? '',
      createdByDealerName: json["Created By Dealer Name"] ?? '',
      target: json["Target"] ?? 0,
      achieved: json["Achieved"] ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
        "S.No": sNo,
        "Invoice No": invoiceNo,
        "Invoice Total": invoiceTotal,
        "Lead Customer": leadCustomer,
        "Dealer Code": dealerCode,
        "Dealer Name": dealerName,
        "Created By": createdBy,
        "Created Date": createdDate != null
            ? "${createdDate!.year.toString().padLeft(4, '0')}-${createdDate!.month.toString().padLeft(2, '0')}-${createdDate!.day.toString().padLeft(2, '0')}"
            : null,
        "Created By Dealer Code": createdByDealerCode,
        "Created By Dealer Name": createdByDealerName,
        "Target": target,
        "Achieved": achieved,
      };

  @override
  String toString() {
    return "$sNo, $invoiceNo, $invoiceTotal, $leadCustomer, $dealerCode, $dealerName, $createdBy, $createdDate, $createdByDealerCode, $createdByDealerName, $target, $achieved";
  }
}
