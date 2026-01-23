class ModelExcelexportTargetUniqueLeads {
  ModelExcelexportTargetUniqueLeads({
    this.sNo = 0,
    this.customerName = '',
    this.phone = '',
    this.city = '',
    this.address = '',
    this.typeOfVisit = '',
    this.constructionType = '',
    this.stageOfConstruction = '',
    this.followUpDate,
    this.followUpReason = '',
    this.leadScore = '',
    this.leadSource = '',
    this.sourceName = '',
    this.totalQuantity = '',
    this.status = '',
    this.createdBy = '',
    this.target = 0.0,
    this.achieved = 0.0,
    this.createdDate,
    this.orderDetailsIfWon = '',
    this.lostDetailsIfLost = '',
  });

  final int sNo;
  final String customerName;
  final String phone;
  final String city;
  final String address;
  final String typeOfVisit;
  final String constructionType;
  final String stageOfConstruction;
  final DateTime? followUpDate;
  final String followUpReason;
  final String leadScore;
  final String leadSource;
  final String sourceName;
  final String totalQuantity;
  final String status;
  final String createdBy;
  final num target;
  final num achieved;
  final DateTime? createdDate;
  final String orderDetailsIfWon;
  final String lostDetailsIfLost;

  factory ModelExcelexportTargetUniqueLeads.fromJson(
      Map<String, dynamic> json) {
    return ModelExcelexportTargetUniqueLeads(
      sNo: json["S.No"] ?? 0,
      customerName: json["Customer Name"] ?? '',
      phone: json["Phone"] ?? '',
      city: json["City"] ?? '',
      address: json["Address"] ?? '',
      typeOfVisit: json["Type of Visit"] ?? '',
      constructionType: json["Construction Type"] ?? '',
      stageOfConstruction: json["Stage of Construction"] ?? '',
      followUpDate: DateTime.tryParse(json["Follow Up Date"] ?? ''),
      followUpReason: json["Follow Up Reason"] ?? '',
      leadScore: json["Lead Score"] ?? '',
      leadSource: json["Lead Source"] ?? '',
      sourceName: json["Source Name"] ?? '',
      totalQuantity: json["Total Quantity"] ?? '',
      status: json["Status"] ?? '',
      createdBy: json["Created By"] ?? '',
      target: json["Target"] ?? 0,
      achieved: json["Achieved"] ?? 0,
      createdDate: DateTime.tryParse(json["Created Date"] ?? ''),
      orderDetailsIfWon: json["Order Details (if Won)"] ?? '',
      lostDetailsIfLost: json["Lost Details (if Lost)"] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        "S.No": sNo,
        "Customer Name": customerName,
        "Phone": phone,
        "City": city,
        "Address": address,
        "Type of Visit": typeOfVisit,
        "Construction Type": constructionType,
        "Stage of Construction": stageOfConstruction,
        "Follow Up Date": followUpDate != null
            ? "${followUpDate!.year.toString().padLeft(4, '0')}-${followUpDate!.month.toString().padLeft(2, '0')}-${followUpDate!.day.toString().padLeft(2, '0')}"
            : "",
        "Follow Up Reason": followUpReason,
        "Lead Score": leadScore,
        "Lead Source": leadSource,
        "Source Name": sourceName,
        "Total Quantity": totalQuantity,
        "Status": status,
        "Created By": createdBy,
        "Target": target,
        "Achieved": achieved,
        "Created Date": createdDate != null
            ? "${createdDate!.year.toString().padLeft(4, '0')}-${createdDate!.month.toString().padLeft(2, '0')}-${createdDate!.day.toString().padLeft(2, '0')}"
            : "",
        "Order Details (if Won)": orderDetailsIfWon,
        "Lost Details (if Lost)": lostDetailsIfLost,
      };

  @override
  String toString() {
    return "$sNo, $customerName, $phone, $city, $address, $typeOfVisit, $constructionType, $stageOfConstruction, $followUpDate, $followUpReason, $leadScore, $leadSource, $sourceName, $totalQuantity, $status, $createdBy, $target, $achieved, $createdDate, $orderDetailsIfWon, $lostDetailsIfLost";
  }
}
