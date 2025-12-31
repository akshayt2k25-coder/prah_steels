class ModelAsodealerorderlist {
    ModelAsodealerorderlist({
        required this.id,
        required this.totalAmount,
        required this.status,
        required this.createdAt,
        required this.dealer,
    });

    final int id;
    final num totalAmount;
    final String status;
    final String createdAt;
    final Dealer? dealer;

    ModelAsodealerorderlist copyWith({
        int? id,
        num? totalAmount,
        String? status,
        String? createdAt,
        Dealer? dealer,
    }) {
        return ModelAsodealerorderlist(
            id: id ?? this.id,
            totalAmount: totalAmount ?? this.totalAmount,
            status: status ?? this.status,
            createdAt: createdAt ?? this.createdAt,
            dealer: dealer ?? this.dealer,
        );
    }

    factory ModelAsodealerorderlist.fromJson(Map<String, dynamic> json){ 
        return ModelAsodealerorderlist(
            id: json["id"] ?? 0,
            totalAmount: json["total_amount"] ?? 0,
            status: json["status"] ?? "",
            createdAt: json["created_at"] ?? "",
            dealer: json["dealer"] == null ? null : Dealer.fromJson(json["dealer"]),
        );
    }

    Map<String, dynamic> toJson() => {
        "id": id,
        "total_amount": totalAmount,
        "status": status,
        "created_at": createdAt,
        "dealer": dealer?.toJson(),
    };

    @override
    String toString(){
        return "$id, $totalAmount, $status, $createdAt, $dealer, ";
    }
}

class Dealer {
    Dealer({
        required this.id,
        required this.name,
        required this.code,
    });

    final int id;
    final String name;
    final String code;

    Dealer copyWith({
        int? id,
        String? name,
        String? code,
    }) {
        return Dealer(
            id: id ?? this.id,
            name: name ?? this.name,
            code: code ?? this.code,
        );
    }

    factory Dealer.fromJson(Map<String, dynamic> json){ 
        return Dealer(
            id: json["id"] ?? 0,
            name: json["name"] ?? "",
            code: json["code"] ?? "",
        );
    }

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "code": code,
    };

    @override
    String toString(){
        return "$id, $name, $code, ";
    }
}
