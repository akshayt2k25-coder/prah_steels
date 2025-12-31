class Modeltypeofitems {
  Modeltypeofitems({
    this.itemId,
    this.type,
  });

  final int? itemId;
  final String? type;

  Modeltypeofitems copyWith({
    int? itemId,
    String? type,
  }) {
    return Modeltypeofitems(
      itemId: itemId ?? this.itemId,
      type: type ?? this.type,
    );
  }

  factory Modeltypeofitems.fromJson(Map<String, dynamic> json) {
    return Modeltypeofitems(
      itemId: json["item_id"],
      type: json["type"],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "item_id": itemId,
      "type": type,
    };
  }

  @override
  String toString() {
    return 'Modeltypeofitems(itemId: $itemId, type: $type)';
  }
}
