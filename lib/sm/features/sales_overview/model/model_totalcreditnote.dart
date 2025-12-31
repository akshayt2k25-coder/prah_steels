class ModelsalesoverviewTotalcreditnote {
  ModelsalesoverviewTotalcreditnote({
    this.creditNoteAmount, // Optional number (double or int)
    this.creditNoteCount, // Optional integer
    this.orderCount, // Optional integer
  });

  final num? creditNoteAmount; // num allows both int and double
  final int? creditNoteCount;
  final int? orderCount;

  factory ModelsalesoverviewTotalcreditnote.fromJson(
      Map<String, dynamic> json) {
    return ModelsalesoverviewTotalcreditnote(
      creditNoteAmount: json["credit_note_amount"], // Extract value from JSON
      creditNoteCount: json["credit_note_count"], // Extract value from JSON
      orderCount: json["order_count"], // Extract value from JSON
    );
  }
}
