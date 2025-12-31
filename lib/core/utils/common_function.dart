import 'package:flutter/material.dart';

class ProductUtils {
  /// Returns TRUE fo
  /// r Durashine & Structura
  static bool isDurashineOrStructura(String product) {
    final lower = product.toLowerCase();
    return lower == "durashine" || lower == "structura";
  }

  /// Returns TRUE for Tata Tiscon & Wiron
  static bool isTataTisconOrWiron(String product) {
    final lower = product.toLowerCase();
    return lower == "tata tiscon"  || lower == "wiron";
  }
  static bool isStructura(String product) {
    final lower = product.toLowerCase();
    return lower == "structura";
  }
}

String toFirstLetterTitleCase(String text) {
  if (text.isEmpty) return text;

  return text
      .toLowerCase()
      .split(" ")
      .where((word) => word.isNotEmpty)
      .map((word) => word[0].toUpperCase() + word.substring(1))
      .join(" ");
}
int getMonthNumericValue(String monthName) {
    const monthMap = {
      "January": 1,
      "February": 2,
      "March": 3,
      "April": 4,
      "May": 5,
      "June": 6,
      "July": 7,
      "August": 8,
      "September": 9,
      "October": 10,
      "November": 11,
      "December": 12,
    };

    return monthMap[monthName] ?? 1; // Default to January (1) if not found
  }

void calculateAndUpdateTonnage<T>({
  required String piece,
  required int index,
  required List<T> details,
  required List<TextEditingController> tonnageControllers,
  required double Function(T item) tonPerPiece,
  required T Function(T item, double tonnage, num? pieces) copyWithUpdater,
}) {
  final item = details[index];

  final double singleTon = tonPerPiece(item);
  final double pieces = double.tryParse(piece) ?? 1;

  final double totalTonnage =
      piece.isNotEmpty ? pieces * singleTon : singleTon;

 
  tonnageControllers[index].text =
      totalTonnage.toStringAsFixed(4);


  details[index] = copyWithUpdater(
    item,
    totalTonnage,
    num.tryParse(piece),
  );
}
