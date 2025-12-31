import 'package:flutter/material.dart';
import 'package:prabhusteels/Core/utils/app_formatter.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/Aso/features/outstanding_payment/model/model_outstandingpayment_dealer.dart';

class OutstandingPaymentDealerListScreen extends StatelessWidget {
  final Function? onTap;
  final Modeloutstandingpaymentdealer? model;
  const OutstandingPaymentDealerListScreen({super.key, this.onTap, this.model});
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
                  AppTexts.fw4fz4("Invoice Number", fontSize: 10),
                  gap,
                  AppTexts.fw4fz4(model?.invoiceNumber.toString() ?? "",
                      color: AppColors.secondary),
                  gap1,
                  AppTexts.fw4fz4("Invoice Date", fontSize: 10),
                  gap,
                  AppTexts.fw4fz4(model?.invoiceDate.toString() ?? "",
                      color: AppColors.secondary),
                ],
              ),
            ),
            Spacer(),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                AppTexts.fw4fz4("Due Date", fontSize: 10),
                gap,
                AppTexts.fw4fz4(model?.dueDate.toString() ?? "",
                    color: AppColors.secondary),
                gap1,
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    AppTexts.fw4fz4("Outstanding Amount", fontSize: 10),
                  ],
                ),
                  gap,
                AppTexts.fw4fz4(
                    "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(model?.outstandingAmount.toString() ?? "0.00") ?? "0.00"}",
                    color: AppColors.secondaryThem),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
