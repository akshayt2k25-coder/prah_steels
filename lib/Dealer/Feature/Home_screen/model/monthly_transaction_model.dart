class MonthlyTransactionModel {
  MonthlyTransactionModel({
    this.month,
    this.year,
    this.totalQuantity,
    this.totalTransaction,
  });

  final String? month;
  final String? year;
  final double? totalQuantity;
  final int? totalTransaction;

  MonthlyTransactionModel copyWith({
    String? month,
    String? year,
    double? totalQuantity,
    int? totalTransaction,
  }) {
    return MonthlyTransactionModel(
      month: month ?? this.month,
      year: year ?? this.year,
      totalQuantity: totalQuantity ?? this.totalQuantity,
      totalTransaction: totalTransaction ?? this.totalTransaction,
    );
  }

  factory MonthlyTransactionModel.fromJson(Map<String, dynamic> json) {
    return MonthlyTransactionModel(
      month: json["month"],
      year: json["year"],
      totalQuantity: (json["total_quantity"] is int)
          ? (json["total_quantity"] as int).toDouble()
          : json["total_quantity"],
      totalTransaction: json["total_transaction"],
    );
  }

  Map<String, dynamic> toJson() => {
        "month": month,
        "year": year,
        "total_quantity": totalQuantity,
        "total_transaction": totalTransaction,
      };

  @override
  String toString() {
    return "$month, $year, $totalQuantity, $totalTransaction, ";
  }
}
