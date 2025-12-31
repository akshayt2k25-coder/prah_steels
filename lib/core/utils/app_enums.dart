enum ProductType {
  tataTiscon,
  durashine,
  structura,
  // none
}

extension ProductTypeExtension on ProductType {
  String get displayName {
    switch (this) {
      case ProductType.tataTiscon:
        return "Tata Tiscon";
      case ProductType.durashine:
        return "Durashine";
      case ProductType.structura:
        return "Structura";

      // case ProductType.none:
      //   // TODO: Handle this case.
      //   throw UnimplementedError();
    }
  }

  List<String> get permissions {
    switch (this) {
      case ProductType.tataTiscon:
        return ["SE", "ASO", "DSM", "RSM", "SM", "Dealer"];
      case ProductType.durashine:
        return [
          "SE",
          "ASO",
          "ASM",
          "SM",
          "Dealer"
        ];
      case ProductType.structura:
        return [
          "SE",
          "ASO",
          "ASM",
          "SM",
          "Dealer"
          // Permission.advanceApprovals,
        ];

      default:
        return [];
    }
  }

  bool hasPermission(String permission) {
    return permissions.contains(permission);
  }
}
