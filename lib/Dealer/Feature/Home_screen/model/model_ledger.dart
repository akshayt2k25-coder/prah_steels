class ModelLedger {
  final num? openingBalance;
  final num? closingBalance;
  final List<Ledger>? ledger;

  ModelLedger({
    this.openingBalance,
    this.closingBalance,
    this.ledger,
  });

  ModelLedger copyWith({
    num? openingBalance,
    num? closingBalance,
    List<Ledger>? ledger,
  }) {
    return ModelLedger(
      openingBalance: openingBalance ?? this.openingBalance,
      closingBalance: closingBalance ?? this.closingBalance,
      ledger: ledger ?? this.ledger,
    );
  }

  factory ModelLedger.fromJson(Map<String, dynamic> json) {
    return ModelLedger(
      openingBalance: json['opening_balance'] ?? 0,
      closingBalance: json['closing_balance'] ?? 0,
      ledger: (json['ledger'] as List<dynamic>?)
              ?.map((e) => Ledger.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() => {
        'opening_balance': openingBalance,
        'closing_balance': closingBalance,
        'ledger': ledger?.map((x) => x.toJson()).toList(),
      };
}

class Ledger {
  final String? docNumber;
  final String? refDate;
  final String? transType;
  final String? shortName;
  final String? cardName;
  final String? contraActName;
  final num? debit;
  final num? credit;
  final num? ob;

  Ledger({
    this.docNumber,
    this.refDate,
    this.transType,
    this.shortName,
    this.cardName,
    this.contraActName,
    this.debit,
    this.credit,
    this.ob,
  });

  Ledger copyWith({
    String? docNumber,
    String? refDate,
    String? transType,
    String? shortName,
    String? cardName,
    String? contraActName,
    num? debit,
    num? credit,
    num? ob,
  }) {
    return Ledger(
      docNumber: docNumber ?? this.docNumber,
      refDate: refDate ?? this.refDate,
      transType: transType ?? this.transType,
      shortName: shortName ?? this.shortName,
      cardName: cardName ?? this.cardName,
      contraActName: contraActName ?? this.contraActName,
      debit: debit ?? this.debit,
      credit: credit ?? this.credit,
      ob: ob ?? this.ob,
    );
  }

  factory Ledger.fromJson(Map<String, dynamic> json) {
    return Ledger(
      docNumber: json['DocNumber'] ?? 'Nil',
      refDate: json['RefDate'] ?? 'Nil',
      transType: json['TransType'] ?? 'Nil',
      shortName: json['ShortName'] ?? 'Nil',
      cardName: json['CardName'] ?? 'Nil',
      contraActName: json['Contra ActName'] ?? 'Nil',
      debit: json['Debit'] ?? 0,
      credit: json['Credit'] ?? 0,
      ob: json['OB'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
        'DocNumber': docNumber,
        'RefDate': refDate,
        'TransType': transType,
        'ShortName': shortName,
        'CardName': cardName,
        'Contra ActName': contraActName,
        'Debit': debit,
        'Credit': credit,
        'OB': ob,
      };
}
