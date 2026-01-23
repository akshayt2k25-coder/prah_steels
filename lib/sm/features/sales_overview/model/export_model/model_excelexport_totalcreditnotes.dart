class ModelExcelexportTotalCreditNotes {
  ModelExcelexportTotalCreditNotes({
    this.sNo,
    this.dealerCode,
    this.dealerName,
    this.creditNoteNumber,
    this.date,
    this.returnedItems,
    this.totalReturnQty,
    this.totalRowAmount,
  });

  final int? sNo;
  final String? dealerCode;
  final String? dealerName;
  final String? creditNoteNumber;
  final DateTime? date;
  final List<dynamic>? returnedItems;
  final num? totalReturnQty;
  final num? totalRowAmount;

  ModelExcelexportTotalCreditNotes copyWith({
    int? sNo,
    String? dealerCode,
    String? dealerName,
    String? creditNoteNumber,
    DateTime? date,
    List<dynamic>? returnedItems,
    int? totalReturnQty,
    int? totalRowAmount,
  }) {
    return ModelExcelexportTotalCreditNotes(
      sNo: sNo ?? this.sNo,
      dealerCode: dealerCode ?? this.dealerCode,
      dealerName: dealerName ?? this.dealerName,
      creditNoteNumber: creditNoteNumber ?? this.creditNoteNumber,
      date: date ?? this.date,
      returnedItems: returnedItems ?? this.returnedItems,
      totalReturnQty: totalReturnQty ?? this.totalReturnQty,
      totalRowAmount: totalRowAmount ?? this.totalRowAmount,
    );
  }

  factory ModelExcelexportTotalCreditNotes.fromJson(Map<String, dynamic> json) {
    return ModelExcelexportTotalCreditNotes(
      sNo: json["s_no"],
      dealerCode: json["dealer_code"],
      dealerName: json["dealer_name"],
      creditNoteNumber: json["credit_note_number"],
      date: DateTime.tryParse(json["date"] ?? ""),
      returnedItems: json["returned_items"] == null
          ? []
          : List<dynamic>.from(json["returned_items"]),
      totalReturnQty: json["total_return_qty"],
      totalRowAmount: json["total_row_amount"],
    );
  }

  Map<String, dynamic> toJson() => {
        "s_no": sNo,
        "dealer_code": dealerCode,
        "dealer_name": dealerName,
        "credit_note_number": creditNoteNumber,
        "date": date != null
            ? "${date!.year.toString().padLeft(4, '0')}-${date!.month.toString().padLeft(2, '0')}-${date!.day.toString().padLeft(2, '0')}"
            : null,
        "returned_items": returnedItems ?? [],
        "total_return_qty": totalReturnQty,
        "total_row_amount": totalRowAmount,
      };
}
