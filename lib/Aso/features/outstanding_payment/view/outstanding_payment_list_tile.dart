import 'package:flutter/material.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/utils/app_formatter.dart';
import 'package:prabhusteels/Aso/features/outstanding_payment/model/model_outstandingpayment.dart';

class OutstandingPaymentListScreen extends StatelessWidget {
  final ModelAsooutstandingpayment? model;
  final Function? onTap;
  const OutstandingPaymentListScreen({
    super.key,
    this.model,
    this.onTap,
  });
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (onTap != null) {
          onTap!();
        }
      },
      child: Container(
        color: Colors.transparent,
        width: 300,
        padding: const EdgeInsets.all(10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppTexts.fw4fz4("${model?.dealerCode.toString() ?? ""}",
                      fontWeight: FontWeight.w500),
                    gap,
                  AppTexts.fw4fz4(
                    model?.dealerName.toString() ?? "",
                  ),
                ],
              ),
            ),
            gap1,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  AppTexts.fw4fz4("Total Outstanding", fontSize: 10),
                    gap,
                  AppTexts.Subheading(
                      "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(model?.totalOutstandingAmount.toString() ?? "0.00")}",
                      color: AppColors.secondaryThem),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
