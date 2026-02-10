import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/utils/app_formatter.dart';
import 'package:prabhusteels/core/widgets/status_button.dart';
import 'package:prabhusteels/Sm/features/manage_order_approvals/model/model_manage_order_approvals.dart';

class ManageOrderApprovalsListScreen extends StatelessWidget {
  final String status;
  final Function? onTap;
  final Modelmanageorderapprovalslist? model;
  const ManageOrderApprovalsListScreen(
      {super.key, required this.status, this.onTap, this.model});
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
        child: Column(
          children: [
            Row(
              children: [
                AppTexts.heading("OD00${model?.id.toString() ?? ""}",
                    fontSize: 14.sp,),
                Spacer(),
                StatusButoon(
                  text: status,
                  backgroundColor: status == "Pending"
                      ? AppColors.orange.withOpacity(.1)
                      : (status == "Accounts Rejected" || status == "Rejected")
                          ? AppColors.red.withOpacity(.1)
                          : AppColors.green.withOpacity(.1),
                  textColor: status == "Pending"
                      ? AppColors.orange
                      : (status == "Accounts Rejected" || status == "Rejected")
                          ? AppColors.red
                          : AppColors.green,
                )
              ],
            ),
            SizedBox(
              height: 3.h,
            ),
            Row(
              children: [
                SizedBox(
                  width: MediaQuery.of(context).size.width / 1.74,
                  child: AppTexts.heading(model?.dealerName.toString() ?? "",
                      fontSize: 14.sp,),
                ),
                Spacer(),
                AppTexts.heading(model?.createdAt.toString() ?? "",
                    fontSize: 12.sp, ),
              ],
            ),
            SizedBox(
              height: 3.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppTexts.heading(
                    "Due Date : ${model?.dueDate.toString()}" ?? "",
                    fontSize: 12.sp,
                    color: AppColors.red,
                    fontWeight: FontWeight.w500),
                Spacer(),
                AppTexts.heading(
                    "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(model?.totalAmount?.toString() ?? "0.00")}",
                    fontSize: 14.sp,
                    ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
