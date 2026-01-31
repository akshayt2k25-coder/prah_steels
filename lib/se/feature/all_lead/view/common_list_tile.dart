import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/status_button.dart';
import 'package:prabhusteels/Se/feature/create_lead/model/model_leadlist.dart';

class Listalllead extends StatelessWidget {
  final Modelleadlist model;
  final VoidCallback? onTap;
  const Listalllead({super.key, this.onTap, required this.model});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        color: Colors.white,
        child: Column(
          children: [
            Row(
              children: [
                AppTexts.Subtext(
                  "Status",
                ),
                Spacer(),
                StatusButoon(
                  text: model.status.toString(),
                  backgroundColor: model.status == "Follow Up"
                      ? AppColors.orange
                      : model.status == "Lost"
                          ? AppColors.red
                          : AppColors.green, 
                  textColor: AppColors.white,
                )
              ],
            ),
            SizedBox(
              height: 6.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  width: MediaQuery.of(context).size.width / 2.5,
                  child: AppTexts.heading(
                    model.customerName ?? "Nil",
                    fontSize: 14.sp,
                  ),
                ),
                AppTexts.heading(
                  model.createdAt ?? "",
                  fontSize: 14.sp,
                ),
              ],
            ),
            SizedBox(
              height: 10.h,
            ),
            Row(
              children: [
                AppTexts.heading(model.customerType?.name ?? "Nil",
                    fontSize: 16.sp,
                    color: AppColors.secondary.withOpacity(.7)),
                Spacer(),
                AppTexts.fw4fz4(model.locationName ?? "Nil",
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.secondary),
              ],
            ),
            SizedBox(
              height: 10.h,
            ),
            if (model.status == "Won") ...[
              Row(
                children: [
                  AppTexts.Subtext(
                    "Order Status",
                  ),
                  Spacer(),
                  StatusButoon(
                    text: model.orderstatus.toString(),
                    backgroundColor:
                        model.orderstatus?.toLowerCase() == "rejected"
                            ? AppColors.red
                            : model.orderstatus?.toLowerCase() == "accepted"
                                ? AppColors.green
                                : AppColors.orange,
                    textColor: AppColors.white,
                  ),
                ],
              ),
              SizedBox(
                height: 6.h,
              ),
            ]
          ],
        ),
      ),
    );
  }
}
