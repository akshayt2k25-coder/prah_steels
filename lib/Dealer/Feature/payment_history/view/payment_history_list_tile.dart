import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/utils/app_formatter.dart';
import 'package:prabhusteels/Dealer/feature/payment_history/model/payment_history_list_model.dart';

class PaymenthistoryListTile extends StatelessWidget {
  final Function? onTap;
  final PaymentHistoryListModel? model;
  const PaymenthistoryListTile({super.key, this.onTap, this.model});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (onTap != null) {
          onTap!();
        }
      },
      child: Column(
        children: [
          Row(
            children: [
              AppTexts.heading("OD00${model?.orderId.toString() ?? ""}",
                  fontSize: 14.sp, fontWeight: FontWeight.w500),
              const Spacer(),
              AppTexts.heading("Paid Amount",
                  fontSize: 10.sp, fontWeight: FontWeight.w400),
            ],
          ),
          SizedBox(
            height: 4.h,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppTexts.heading(model?.paymentDate ?? "",
                  fontSize: 12.sp, fontWeight: FontWeight.w400),
              const Spacer(),
              AppTexts.heading(
                  "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(model?.paymentTotal?.toString() ?? "0.00")}",
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColors.secondaryThem.withOpacity(.7)),
            ],
          ),
        ],
      ),
    );
  }
}
