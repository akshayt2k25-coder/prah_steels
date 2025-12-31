class ModelDayendSummary {
  ModelDayendSummary({
    this.expenseData,
    this.summary,
  });

  final List<ExpenseDatum>? expenseData;
  final Summary? summary;

  ModelDayendSummary copyWith({
    List<ExpenseDatum>? expenseData,
    Summary? summary,
  }) {
    return ModelDayendSummary(
      expenseData: expenseData ?? this.expenseData,
      summary: summary ?? this.summary,
    );
  }

  factory ModelDayendSummary.fromJson(Map<String, dynamic> json) {
    return ModelDayendSummary(
      expenseData: json["expense_data"] == null
          ? []
          : List<ExpenseDatum>.from(
              json["expense_data"]!.map((x) => ExpenseDatum.fromJson(x))),
      summary:
          json["summary"] == null ? null : Summary.fromJson(json["summary"]),
    );
  }

  Map<String, dynamic> toJson() => {
        "expense_data": expenseData?.map((x) => x.toJson()).toList() ?? [],
        "summary": summary?.toJson(),
      };

  @override
  String toString() {
    return "$expenseData, $summary";
  }
}

class ExpenseDatum {
  ExpenseDatum({
    this.id,
    this.employeeId,
    this.date,
    this.travelMethod,
    this.rate,
    this.kmTraveled,
    this.otherExpense,
    this.route,
    this.remarks,
    this.attachments,
    this.totalAmount,
  });

  final int? id;
  final int? employeeId;
  final String? date;
  final String? travelMethod;
  final num? rate;
  final num? kmTraveled;
  final num? otherExpense;
  final String? route;
  final String? remarks;
  final List<String>? attachments;
  final num? totalAmount;

  ExpenseDatum copyWith({
    int? id,
    int? employeeId,
    String? date,
    String? travelMethod,
    num? rate,
    num? kmTraveled,
    num? otherExpense,
    String? route,
    String? remarks,
    List<String>? attachments,
    num? totalAmount,
  }) {
    return ExpenseDatum(
      id: id ?? this.id,
      employeeId: employeeId ?? this.employeeId,
      date: date ?? this.date,
      travelMethod: travelMethod ?? this.travelMethod,
      rate: rate ?? this.rate,
      kmTraveled: kmTraveled ?? this.kmTraveled,
      otherExpense: otherExpense ?? this.otherExpense,
      route: route ?? this.route,
      remarks: remarks ?? this.remarks,
      attachments: attachments ?? this.attachments,
      totalAmount: totalAmount ?? this.totalAmount,
    );
  }

  factory ExpenseDatum.fromJson(Map<String, dynamic> json) {
    return ExpenseDatum(
      id: json["id"],
      employeeId: json["employee_id"],
      date: json["date"],
      travelMethod: json["travel_method"],
      rate: (json["rate"] ?? 0).toDouble(),
      kmTraveled: json["km_traveled"],
      otherExpense: (json["other_expense"] ?? 0).toDouble(),
      route: json["route"],
      remarks: (json["remarks"] == null || json["remarks"] == "")
          ? "No reason"
          : json["remarks"],
      attachments: json["attachments"] == null
          ? []
          : List<String>.from(json["attachments"].map((x) => x)),
      totalAmount: (json["total_amount"] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "employee_id": employeeId,
        "date": date,
        "travel_method": travelMethod,
        "rate": rate,
        "km_traveled": kmTraveled,
        "other_expense": otherExpense,
        "route": route,
        "remarks": remarks,
        "attachments": attachments,
        "total_amount": totalAmount,
      };

  @override
  String toString() {
    return "$id, $employeeId, $date, $travelMethod, $rate, $kmTraveled, $otherExpense,$route, $remarks, $attachments, $totalAmount";
  }
}

class Summary {
  Summary({
    this.totalExpenses,
    this.totalKm,
    this.totalOther,
    this.totalAmount,
    this.fromDate,
    this.toDate,
  });

  final num? totalExpenses;
  final num? totalKm;
  final num? totalOther;
  final num? totalAmount;
  final String? fromDate;
  final String? toDate;

  Summary copyWith({
    num? totalExpenses,
    num? totalKm,
    num? totalOther,
    num? totalAmount,
    String? fromDate,
    String? toDate,
  }) {
    return Summary(
      totalExpenses: totalExpenses ?? this.totalExpenses,
      totalKm: totalKm ?? this.totalKm,
      totalOther: totalOther ?? this.totalOther,
      totalAmount: totalAmount ?? this.totalAmount,
      fromDate: fromDate ?? this.fromDate,
      toDate: toDate ?? this.toDate,
    );
  }

  factory Summary.fromJson(Map<String, dynamic> json) {
    return Summary(
      totalExpenses: json["total_expenses"] ?? 0,
      totalKm: json["total_km"],
      totalOther: json["total_other"],
      totalAmount: (json["total_amount"] ?? 0).toDouble(),
      fromDate: json["from_date"],
      toDate: json["to_date"],
    );
  }

  Map<String, dynamic> toJson() => {
        "total_expenses": totalExpenses,
        "total_km": totalKm,
        "total_other": totalOther,
        "total_amount": totalAmount,
        "from_date": fromDate,
        "to_date": toDate,
      };

  @override
  String toString() {
    return "$totalExpenses, $totalKm, $totalOther, $totalAmount, $fromDate, $toDate";
  }
}
