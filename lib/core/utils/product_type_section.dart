import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/Core/widgets/curvedbox_greycolor.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/utils/common_function.dart';
import 'package:prabhusteels/core/widgets/rowTexts_common.dart';

class DurashineProductDetailCard extends StatelessWidget {
  final String productType;
  final String productCode;
  final num pieces;
  final num tonnage;
  final num price;
  final String rupee;

  const DurashineProductDetailCard({
    super.key,
    required this.productType,
    required this.pieces,
    required this.tonnage,
    required this.price,
    required this.rupee,
    required this.productCode,
  });

  @override
  Widget build(BuildContext context) {
    return CommonCurvedContentContainer(
      backgroundColor: AppColors.primary,
      children: [
        rowTextsCommon(
          "Product Type",
          productType,
          rightTextStyle: GoogleFonts.poppins(
              fontSize: 12.sp,
              fontWeight: FontWeight.w500,
              color: AppColors.secondary),
        ),
        rowTextsCommon(
          "Pieces",
          "$pieces Pieces",
          rightTextStyle: GoogleFonts.poppins(
              fontSize: 12.sp,
              fontWeight: FontWeight.w500,
              color: AppColors.secondary),
        ),
        ProductUtils.isStructura(productCode ?? "")
            ? rowTextsCommon(
                "Tonnage",
                "$tonnage Ton",
                rightTextStyle: GoogleFonts.poppins(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.secondary),
              )
            : SizedBox.shrink(),
        rowTextsCommon(
          "Price",
          "$rupee $price",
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

class TataTisconProductDetailCard extends StatelessWidget {
  final String typeName;
  final String quantity;
  final String rate;
  final EdgeInsetsGeometry? padding;

  const TataTisconProductDetailCard({
    super.key,
    required this.typeName,
    required this.quantity,
    required this.rate,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding ?? EdgeInsets.only(bottom: 20.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          /// Left
          Expanded(
            child: Text(
              typeName,
              style: GoogleFonts.poppins(
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
                color: AppColors.secondary,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),

          /// Center
          Expanded(
            child: Text(
              "$quantity Ton",
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
                color: AppColors.secondary,
              ),
            ),
          ),

          /// Right
          Expanded(
              // flex: 2,
              child: Align(
            alignment: Alignment.centerRight,
            child: Text(
              "$rate",
              textAlign: TextAlign.end,
              maxLines: 2,
              softWrap: true,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.poppins(
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.secondaryThem,
                fontFeatures: const [
                  FontFeature.tabularFigures(), // 🔥 stable numbers
                ],
              ),
            ),
          )),
        ],
      ),
    );
  }
}
