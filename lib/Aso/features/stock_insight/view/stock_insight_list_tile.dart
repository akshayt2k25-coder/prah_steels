import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/utils/app_formatter.dart';
import 'package:prabhusteels/core/widgets/status_button.dart';
import 'package:prabhusteels/Aso/features/stock_insight/model/model_stock.dart';
//import 'package:prabhusteels/Aso/features/stock_insight/model/model_stockinsight.dart';

class StockInsightListCard extends StatelessWidget {
  final String status;
  final Function? onTap;
  final ModelStock? model;
  const StockInsightListCard(
      {super.key, required this.status, this.onTap, this.model});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (onTap != null) {
          onTap!();
        }
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: MediaQuery.of(context).size.width / 1.9,
                child: AppTexts.fw4fz4(
                  model?.itemCode.toString() ?? "",
                ),
              ),
              const Spacer(),
              StatusButoon(
                  text: status,
                  backgroundColor: status == "Low Stock"
                      ? AppColors.orange.withOpacity(.1)
                      : status == "Out of Stock"
                          ? AppColors.red.withOpacity(.1)
                          : AppColors.green.withOpacity(.1),
                  textColor: status == "Low Stock"
                      ? AppColors.orange
                      : status == "Out of Stock"
                          ? AppColors.red
                          : AppColors.green)
            ],
          ),
          gap,
          Row(
            children: [
              AppTexts.fw4fz4(model?.itemName.toString() ?? "",
                  color: AppColors.secondary.withOpacity(.7)),
              Spacer(),
              AppTexts.Subheading(
                "${AppFormatter.formatNumberFromStringtoDoblewithComas(model?.onHand ?? "")}  Ton",
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class StockInsightDurashineListCard extends StatelessWidget {
  final String status;
  final Function? onTap;
  final ModelStock? model;

  const StockInsightDurashineListCard({
    super.key,
    required this.status,
    this.onTap,
    this.model,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onTap?.call(),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// ---- Header Row ----
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AppTexts.Subtext2("Item Description"),
                AppTexts.Subtext2("Status"),
              ],
            ),
            gap1,

            /// ---- Description + Status ----
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: AppTexts.Subtext(
                    model?.itemName ?? "",
                  ),
                ),
                StatusButoon(
                  text: status,
                  backgroundColor: _getStatusColor(status).withOpacity(.1),
                  textColor: _getStatusColor(status),
                ),
              ],
            ),
            gap1,

            /// ---- Second Header Row ----
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AppTexts.Subtext2("Item Number"),
                AppTexts.Subtext2("In Stock"),
              ],
            ),
            gap1,

            /// ---- Item number + stock values ----
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AppTexts.Subtext(
                  model?.itemCode ?? "",
                ),
                AppTexts.Subtext(
                  model != null
                      ? "${AppFormatter.formatNumberFromStringtoDoblewithComas(model!.onHand ?? "")} Ton"
                      : "0 Ton",
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// ---- Helper for status color ----
  Color _getStatusColor(String status) {
    if (status == "Low Stock") return AppColors.orange;
    if (status == "Out of Stock") return AppColors.red;
    return AppColors.green;
  }
}
