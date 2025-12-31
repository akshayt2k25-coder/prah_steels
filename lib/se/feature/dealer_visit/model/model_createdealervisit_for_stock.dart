class ModelCreateDealerVisitforStock {
  ModelCreateDealerVisitforStock({
    this.dealerId,
    this.asoId,
    this.purposeOfVisit,
    this.remarks,
    this.attachments = const [],
    this.stocks = const [],
    this.dealerName, this.dealerCode, this.districtName, this.areaSalesOfficeName
  });

  int? dealerId;
  int? asoId;
  String? purposeOfVisit;
  String? remarks;
  List<String> attachments;
  List<Stock> stocks;
  final String? dealerName;
  final String? dealerCode;
  final String? districtName;
  final String? areaSalesOfficeName;

  ModelCreateDealerVisitforStock copyWith({
    int? dealerId,
    int? asoId,
    String? purposeOfVisit,
    String? remarks,
    List<String>? attachments,
    List<Stock>? stocks,
  }) {
    return ModelCreateDealerVisitforStock(
      dealerId: dealerId ?? this.dealerId,
      asoId: asoId ?? this.asoId,
      purposeOfVisit: purposeOfVisit ?? this.purposeOfVisit,
      remarks: remarks ?? this.remarks,
      attachments: attachments ?? this.attachments,
      stocks: stocks ?? this.stocks,
    );
  }

  // factory ModelCreateDealerVisitforStock.fromJson(Map<String, dynamic> json) {
  //   return ModelCreateDealerVisitforStock(
  //     dealerId: json["dealer_id"],
  //     asoId: json["aso_id"],
  //     purposeOfVisit: json["purpose_of_visit"],
  //     remarks: json["remarks"],
  //     attachments: json["attachments"] != null
  //         ? List<String>.from(json["attachments"])
  //         : [],
  //     stocks: json["stocks"] != null
  //         ? List<Stock>.from(json["stocks"].map((x) => Stock.fromJson(x)))
  //         : [],
  //   );
  // }
  factory ModelCreateDealerVisitforStock.fromJson(Map<String, dynamic> json) {
  return ModelCreateDealerVisitforStock(
    dealerId: json["dealer_id"] ?? "N/A",
    asoId: json["aso_id"] ?? "N/A",
    purposeOfVisit: (json["purpose_of_visit"]?.toString().isNotEmpty ?? false)
        ? json["purpose_of_visit"]
        : "N/A",
    remarks: (json["remarks"]?.toString().isNotEmpty ?? false)
        ? json["remarks"]
        : "N/A",
    attachments: (json["attachments"] != null && json["attachments"].isNotEmpty)
        ? List<String>.from(json["attachments"])
        : ["N/A"],
    stocks: (json["stocks"] != null && json["stocks"].isNotEmpty)
        ? List<Stock>.from(json["stocks"].map((x) => Stock.fromJson(x)))
        : [],
  );
}


  Map<String, dynamic> toJson() => {
        "dealer_id": dealerId,
        "aso_id": asoId,
        "purpose_of_visit": purposeOfVisit,
        "remarks": remarks,
        "attachments": attachments,
        "stocks": stocks.map((x) => x.toJson()).toList(),
      };
}

class Stock {
  String? type;
  num? quantity;
  String? brand;

  Stock({this.type, this.quantity, this.brand});

  Stock copyWith({
    String? type,
    num? quantity,
    String? brand,
  }) {
    return Stock(
      type: type ?? this.type,
      quantity: quantity ?? this.quantity,
      brand: brand ?? this.brand,
    );
  }

  factory Stock.fromJson(Map<String, dynamic> json) {
    return Stock(
      type: json["type"],
      quantity: json["quantity"],
      brand: json["brand"],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "type": type,
      "quantity": quantity,
      "brand": brand,
    };
  }
}

