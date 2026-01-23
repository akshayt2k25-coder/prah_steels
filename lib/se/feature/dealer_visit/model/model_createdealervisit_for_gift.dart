class ModelCreateDealerVisitforGift {
  ModelCreateDealerVisitforGift(
      {this.dealerId,
      this.asoId,
      this.purposeOfVisit,
      this.itemType,
      this.remarks,
      this.attachments,
      this.dealerName,
      this.dealerCode,
      this.districtName,
      this.areaSalesOfficeName,
      this.itemName});

  int? dealerId;
  final String? dealerName;
  final String? dealerCode;
  final String? districtName;
  final String? areaSalesOfficeName;
  final String? itemName;
  int? asoId;
  String? purposeOfVisit;
  String? itemType;
  String? remarks;
  List<String>? attachments;

  ModelCreateDealerVisitforGift copyWith({
    int? dealerId,
    int? asoId,
    String? purposeOfVisit,
    String? itemType,
    String? remarks,
    List<String>? attachments,
  }) {
    return ModelCreateDealerVisitforGift(
      dealerId: dealerId ?? this.dealerId,
      asoId: asoId ?? this.asoId,
      purposeOfVisit: purposeOfVisit ?? this.purposeOfVisit,
      itemType: itemType ?? this.itemType,
      remarks: remarks ?? this.remarks,
      attachments: attachments ?? this.attachments,
    );
  }

 
factory ModelCreateDealerVisitforGift.fromJson(Map<String, dynamic> json) {
  return ModelCreateDealerVisitforGift(
    dealerId: (json["dealer_id"]?.toString().isNotEmpty ?? false)
        ? json["dealer_id"]
        : "nil",
    asoId: (json["aso_id"]?.toString().isNotEmpty ?? false)
        ? json["aso_id"]
        : "nil",
    purposeOfVisit: (json["purpose_of_visit"]?.toString().isNotEmpty ?? false)
        ? json["purpose_of_visit"]
        : "nil",
    itemType: (json["item_type"]?.toString().isNotEmpty ?? false)
        ? json["item_type"]
        : "nil",
    remarks: (json["remarks"]?.toString().isNotEmpty ?? false)
        ? json["remarks"]
        : "nil",
    attachments: (json["attachments"] != null && json["attachments"] is List)
        ? List<String>.from(json["attachments"])
        : ["nil"],
  );
}

  Map<String, dynamic> toJson() => {
        "dealer_id": dealerId,
        "aso_id": asoId,
        "purpose_of_visit": purposeOfVisit,
        "item_type": itemType,
        "remarks": remarks,
        "attachments": attachments ?? [],
      };
}
