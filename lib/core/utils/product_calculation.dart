class DurashineTotal {
  final double totalAmount;
  final double totalQuantity;
  final double totalTonnage;

  const DurashineTotal({
    required this.totalAmount,
    required this.totalQuantity,
    required this.totalTonnage,
  });
}

DurashineTotal calculateDurashineTotals(List<dynamic> details) {
  double total = 0.0;
  double totalQuantity = 0.0;
  double tonnage = 0.0;

  for (final detail in details) {
    final num quantity = detail.quantity ?? 0.0;
    final num rate = detail.rate ?? 0.0;
    final num tonnagePerUnit = detail.tonnage ?? 0.0;
    print("Quantity $quantity");
    print("Rate $rate");
    print("TonnagePerUnit $tonnagePerUnit");

    total += rate * quantity;
    totalQuantity += quantity;
    tonnage += tonnagePerUnit;
    print("Total $total");
    print("TotalQuantity $totalQuantity");
    print("Tonnage $tonnage");
  }

  return DurashineTotal(
    totalAmount: total,
    totalQuantity: totalQuantity,
    totalTonnage: tonnage,
  );
}

DurashineTotal calculateStructuaraTotals(List<dynamic> details) {
  double total = 0.0;
  double totalQuantity = 0.0;
  double tonnage = 0.0;

  for (final detail in details) {
    final num quantity = detail.quantity ?? 0.0;
    final num rate = detail.rate ?? 0.0;
    final num tonnagePerUnit = detail.tonnage ?? 0.0;
    print("$quantity$total$tonnage");
    total += rate * tonnagePerUnit;
    totalQuantity += quantity;
    tonnage += tonnagePerUnit;
    print("$totalQuantity$total$tonnage");
  }

  return DurashineTotal(
    totalAmount: total,
    totalQuantity: totalQuantity,
    totalTonnage: tonnage,
  );
}
