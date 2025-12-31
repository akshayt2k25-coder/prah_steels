class ModelExcelexportDealervisit {
  ModelExcelexportDealervisit({
    this.sNo,
    this.dealerName,
    this.asoName,
    this.purposeOfVisit,
    this.remarks,
    this.itemTypeForGiftMarketing,
    this.stockDetailsForStockTaking,
    this.newOrderForCasual,
    this.orderAmountForOrderTakingCasualYes,
    this.orderItems,
    this.createdBy,
  });

  final int? sNo;
  final String? dealerName;
  final String? asoName;
  final String? purposeOfVisit;
  final String? remarks;
  final String? itemTypeForGiftMarketing;
  final String? stockDetailsForStockTaking;
  final String? newOrderForCasual;
  final dynamic orderAmountForOrderTakingCasualYes;
  final String? orderItems;
  final String? createdBy;

  ModelExcelexportDealervisit copyWith({
    int? sNo,
    String? dealerName,
    String? asoName,
    String? purposeOfVisit,
    String? remarks,
    String? itemTypeForGiftMarketing,
    String? stockDetailsForStockTaking,
    String? newOrderForCasual,
    dynamic orderAmountForOrderTakingCasualYes,
    String? orderItems,
    String? createdBy,
  }) {
    return ModelExcelexportDealervisit(
      sNo: sNo ?? this.sNo,
      dealerName: dealerName ?? this.dealerName,
      asoName: asoName ?? this.asoName,
      purposeOfVisit: purposeOfVisit ?? this.purposeOfVisit,
      remarks: remarks ?? this.remarks,
      itemTypeForGiftMarketing:
          itemTypeForGiftMarketing ?? this.itemTypeForGiftMarketing,
      stockDetailsForStockTaking:
          stockDetailsForStockTaking ?? this.stockDetailsForStockTaking,
      newOrderForCasual: newOrderForCasual ?? this.newOrderForCasual,
      orderAmountForOrderTakingCasualYes: orderAmountForOrderTakingCasualYes ??
          this.orderAmountForOrderTakingCasualYes,
      orderItems: orderItems ?? this.orderItems,
      createdBy: createdBy ?? this.createdBy,
    );
  }

  factory ModelExcelexportDealervisit.fromJson(Map<String, dynamic> json) {
    return ModelExcelexportDealervisit(
      sNo: json["S.No"],
      dealerName: json["Dealer Name"],
      asoName: json["ASO Name"],
      purposeOfVisit: json["Purpose of Visit"],
      remarks: json["Remarks"],
      itemTypeForGiftMarketing: json["Item Type (for Gift/Marketing)"],
      stockDetailsForStockTaking: json["Stock Details (for Stock Taking)"],
      newOrderForCasual: json["New Order (for Casual)"],
      orderAmountForOrderTakingCasualYes:
          json["Order Amount (for Order Taking / Casual + Yes)"],
      orderItems: json["Order Items"],
      createdBy: json["Created By"],
    );
  }

  Map<String, dynamic> toJson() => {
        "S.No": sNo,
        "Dealer Name": dealerName,
        "ASO Name": asoName,
        "Purpose of Visit": purposeOfVisit,
        "Remarks": remarks,
        "Item Type (for Gift/Marketing)": itemTypeForGiftMarketing,
        "Stock Details (for Stock Taking)": stockDetailsForStockTaking,
        "New Order (for Casual)": newOrderForCasual,
        "Order Amount (for Order Taking / Casual + Yes)":
            orderAmountForOrderTakingCasualYes,
        "Order Items": orderItems,
        "Created By": createdBy,
      };

  @override
  String toString() {
    return "$sNo, $dealerName, $asoName, $purposeOfVisit, $remarks, $itemTypeForGiftMarketing, $stockDetailsForStockTaking, $newOrderForCasual, $orderAmountForOrderTakingCasualYes, $orderItems, $createdBy, ";
  }
}
