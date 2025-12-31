import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/Se/feature/dealer_visit/model/model_dealervisit_list.dart';

class DealervisitListScreen extends StatelessWidget {
  final Function? onTap;
  final ModelDealervisitlist? model;
  const DealervisitListScreen({super.key, this.onTap, this.model});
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
                AppTexts.Subtext2(
                  "Dealer Name",
                ),
                const Spacer(),
                AppTexts.Subtext2(
                  "Date",
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: MediaQuery.of(context).size.width / 1.74,
                  child: AppTexts.fw4fz4(model?.dealerName ?? "",
                      fontWeight: FontWeight.w500),
                ),
                Spacer(),
                AppTexts.fw4fz4(
                  model?.date ?? "",
                  fontWeight: FontWeight.w500,
                ),
              ],
            ),
            SizedBox(
              height: 4.h,
            ),
            Row(
              children: [
                AppTexts.Subtext2(
                  "Purpose of visit",
                ),
                const Spacer(),
                AppTexts.heading("",
                    color: AppColors.secondary,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppTexts.fw4fz4(model?.purposeOfVisit ?? "",
                    fontWeight: FontWeight.w500),
                const Spacer(),
                Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                  color: AppColors.secondary,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
