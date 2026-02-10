import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';

class RsmsesalessummaryreportListscreen extends StatelessWidget {
  final String status;
  final Function? onTap;
  final String? name;
  final String? date;
  final String? orderid;
  final num? qty;
  final String? amount;

  const RsmsesalessummaryreportListscreen(
      {super.key,
      required this.status,
      this.onTap,
      this.name,
      this.date,
      this.orderid,
      this.qty,
      this.amount});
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
              AppTexts.fw4fz4(orderid ?? "orderid",
                  fontWeight: FontWeight.w500),
              Spacer(),
              AppTexts.fw4fz4(
                date ?? "",
              ),
            ],
          ),
          SizedBox(
            height: 10.h,
          ),
          Row(
            children: [
              SizedBox(
                width: MediaQuery.of(context).size.width / 2,
                child: AppTexts.fw4fz4(name ?? "",
                    color: AppColors.secondary.withOpacity(.7)),
              ),
              Spacer(),
              AppTexts.Subheading("${qty}" ?? "", fontWeight: FontWeight.w500),
            ],
          ),
          SizedBox(
            height: 10.h,
          ),
          Row(
            children: [
              AppTexts.fw4fz4(
                "Total amount :" ?? "",
                fontWeight: FontWeight.w200,
              ),
              Spacer(),
              AppTexts.Subheading("$rupee ${amount}" ?? "",
                  fontWeight: FontWeight.w500, color: AppColors.red),
            ],
          ),
          Divider(
            thickness: 1,
          )
        ],
      ),
    );
  }
}
