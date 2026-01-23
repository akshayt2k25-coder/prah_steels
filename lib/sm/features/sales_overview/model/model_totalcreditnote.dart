class ModelsalesoverviewTotalcreditnote {
  ModelsalesoverviewTotalcreditnote({
    this.creditNoteAmount, 
    this.creditNoteCount, 
    this.orderCount,
  });

  final num? creditNoteAmount; 
  final int? creditNoteCount;
  final int? orderCount;

  factory ModelsalesoverviewTotalcreditnote.fromJson(
      Map<String, dynamic> json) {
    return ModelsalesoverviewTotalcreditnote(
      creditNoteAmount: json["credit_note_amount"], 
      creditNoteCount: json["credit_note_count"], 
      orderCount: json["order_count"], 
    );
  }
}
