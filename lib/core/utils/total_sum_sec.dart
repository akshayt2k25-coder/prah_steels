import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/utils/app_formatter.dart';
import 'package:prabhusteels/core/utils/common_function.dart';
import 'package:prabhusteels/core/widgets/rowTexts_common.dart';
import 'package:prabhusteels/core/widgets/curvedbox_greycolor.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_product.dart';

class ProductSummarySection extends StatelessWidget {
  final Rx<ProductModel?> selectedProduct;
  final RxDouble totalAmount;
  final RxDouble? totalQuantity;
  final RxDouble? totalPieces;
  final RxDouble? totalTonnage;
  final RxDouble? balanceDealVolume;

  const ProductSummarySection({
    super.key,
    required this.selectedProduct,
    this.totalQuantity,
    this.totalPieces,
    this.totalTonnage,
    required this.totalAmount,
    this.balanceDealVolume,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final productName =
          selectedProduct.value?.productName?.toLowerCase() ?? "";
      final totalQuantityFormatted =
          AppFormatter.formatNumberFromStringtoDoblewithComas(
              totalQuantity?.value.toString() ?? "0");
      final totalPiecesFormatted =
          AppFormatter.formatNumberFromStringtoDoblewithComas(
              totalPieces?.value.toString() ?? "0");
      final totalTonage =
          totalTonnage != null ? totalTonnage!.toStringAsFixed(4) : "0.00";
      final totalAmountFormatted =
          AppFormatter.formatNumberFromStringtoDoblewithComas(
              totalAmount.value.toString());
      return CommonCurvedContentContainer(
        backgroundColor: AppColors.primary,
        children: ProductUtils.isDurashineOrStructura(
                selectedProduct.value?.productCode ?? "")
            ? [
                rowTextsCommon(
                  "Total Pieces",
                  "$totalPiecesFormatted Pieces",
                  rightTextStyle: GoogleFonts.poppins(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.secondary),
                ),
                ProductUtils.isStructura(
                        selectedProduct.value?.productCode ?? "")
                    ? rowTextsCommon(
                        "Total Ton",
                        "$totalTonage Ton",
                        rightTextStyle: GoogleFonts.poppins(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                            color: AppColors.secondary),
                      )
                    : SizedBox.shrink(),
                rowTextsCommon("Total Amount", "$rupee $totalAmountFormatted",
                    rightTextStyle: GoogleFonts.poppins(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.secondary),
                    padding: EdgeInsets.zero),
              ]
            : [
                rowTextsCommon(
                  "Total Quantity",
                  "$totalQuantityFormatted Ton",
                  rightTextStyle: GoogleFonts.poppins(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.secondary),
                ),
                if (balanceDealVolume != null)
                  rowTextsCommon(
                    "Balance Deal Volume",
                    "${AppFormatter.formatNumberFromStringtoDoblewithComas(balanceDealVolume.toString())}",
                    rightTextStyle: GoogleFonts.poppins(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                        color: AppColors.secondary),
                  ),
                rowTextsCommon("Total Amount", "$rupee $totalAmountFormatted",
                    rightTextStyle: GoogleFonts.poppins(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.secondary),
                    padding: EdgeInsets.zero),
              ],
      );
    });
  }
}

class ProductSummaryPreview extends StatelessWidget {
  final String? productName;
  final num totalAmount;
  final num? totalQuantity; // For non Durashine
  final num? totalTonnage; // For Durashine
  final num? totalPieces; // For Durashine
  final String? scheme;
  final bool showScheme;

  const ProductSummaryPreview({
    super.key,
    this.productName,
    required this.totalAmount,
    this.totalQuantity,
    this.totalTonnage,
    this.totalPieces,
    this.scheme,
    this.showScheme = false,
  });

  @override
  Widget build(BuildContext context) {
    final totalPiecesFormatted =
        AppFormatter.formatNumberFromStringtoDoblewithComas(
            totalPieces.toString());
    final totalAmountFormatted =
        AppFormatter.formatNumberFromStringtoDoblewithComas(
            totalAmount.toString());
    final totalQuantityFormatted =
        AppFormatter.formatNumberFromStringtoDoblewithComas(
            (totalQuantity ?? 0).toString());
    final totalTonFormatted =
        totalTonnage != null ? totalTonnage!.toStringAsFixed(3) : "0.00";

    return CommonCurvedContentContainer(
      backgroundColor: AppColors.primary,
      children: ProductUtils.isDurashineOrStructura(productName ?? "")
          ? [
              /// ✅ Durashine / Structura
              rowTextsCommon(
                "Total Pieces",
                "${totalPiecesFormatted ?? 0} Pieces",
                rightTextStyle: GoogleFonts.poppins(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.secondary),
              ),
              ProductUtils.isStructura(productName ?? "")
                  ? rowTextsCommon(
                      "Total Tonnage",
                      "$totalTonFormatted Ton",
                      rightTextStyle: GoogleFonts.poppins(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w500,
                          color: AppColors.secondary),
                    )
                  : SizedBox.shrink(),
              // if (showScheme && scheme != null && scheme!.isNotEmpty)
              rowTextsCommon(
                "Scheme",
                scheme!,
                rightTextStyle: GoogleFonts.poppins(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.secondary),
              ),
              rowTextsCommon(
                "Total Amount",
                "$rupee $totalAmountFormatted",
                rightTextStyle: GoogleFonts.poppins(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.secondaryThem,
                ),
                padding: EdgeInsets.zero,
              ),
            ]
          : [
              rowTextsCommon(
                "Total Quantity",
                "$totalQuantityFormatted Ton",
                rightTextStyle: GoogleFonts.poppins(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.secondary),
              ),
              // if (showScheme && scheme != null && scheme!.isNotEmpty)
              rowTextsCommon("Scheme", scheme!),
              rowTextsCommon(
                "Total Amount",
                "$rupee $totalAmountFormatted",
                rightTextStyle: GoogleFonts.poppins(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.secondaryThem,
                ),
                padding: EdgeInsets.zero,
              ),
            ],
    );
  }
}
