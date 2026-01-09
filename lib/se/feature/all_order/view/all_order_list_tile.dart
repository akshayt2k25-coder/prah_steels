import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/utils/app_formatter.dart';
import 'package:prabhusteels/core/widgets/status_button.dart';
import 'package:prabhusteels/Se/feature/all_order/model/model_orderlist.dart';
import 'package:prabhusteels/se/feature/all_order/view/opoovermenu.dart';

class ListAllOrdersCard extends StatelessWidget {
  final String status;
  final VoidCallback? onTap;
  final String? date;
  final String? id;
  final String? name;
  final String? totalAmount;
  final Orderlist? model;

  const ListAllOrdersCard({
    super.key,
    required this.status,
    this.onTap,
    this.model,
    this.date,
    this.id,
    this.name,
    this.totalAmount,
  });
  Color get _statusColor {
    switch (status) {
      case "Pending":
        return AppColors.orange;
      case "Rejected":
      case "Accounts Rejected":
        return AppColors.red;
      default:
        return AppColors.green;
    }
  }

  @override
  Widget build(BuildContext context) {
    final formattedAmount = AppFormatter.formatNumberFromStringtoDoblewithComas(
      totalAmount ?? "0",
    );
    return InkWell(
      onTap: onTap,
      splashColor: AppColors.primary.withOpacity(0.1),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
        decoration: BoxDecoration(
          color: Colors.white,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                AppTexts.heading(
                  "OD00${id ?? 'N/A'}",
                  fontSize: 14.sp,
                ),
                const Spacer(), 
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    StatusButoon(
                      text: status,
                      backgroundColor: _statusColor.withOpacity(0.1),
                      textColor: _statusColor,
                    ),
                   // SizedBox(width: 8.w),
                    // IconButton(
                    //   icon: Icon(
                    //     Icons.delete_outline,
                    //     color: AppColors.red,
                    //     size: 25.sp,
                    //   ),
                    //   onPressed: () {
                    //     showDeleteOrderDialog(
                    //       context: context,
                    //       onConfirm: () {
                    //         print("Order deleted: $id");
                    //       },
                    //     );
                    //   },
                    // ),
                  ],
                ),
              ],
            ),
            gap,
            Row(
              children: [
                if (date != null && date!.isNotEmpty)
                  AppTexts.Subtext(date!,
                      color: AppColors.secondary, fontWeight: FontWeight.w500),
                Spacer(),
              ],
            ),
            gap,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  width: MediaQuery.of(context).size.width / 3,
                  child: AppTexts.fw4fz4(
                    name ?? "Unnamed Dealer",
                    maxlines: 2,
                    color: AppColors.secondary.withOpacity(0.8),
                  ),
                ),
                AppTexts.Subheading(
                  "$rupee $formattedAmount",
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
