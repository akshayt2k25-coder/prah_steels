import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/peromance_card.dart';

class SalesPerfomanceCard extends StatelessWidget {
  final String salesCode;
  final String manager;
  final String ordersCount;
  final String leadsCount;
  final String activityCount;
  final Function? onTap;
  const SalesPerfomanceCard({
    super.key,
    required this.salesCode,
    required this.manager,
    required this.ordersCount,
    required this.leadsCount,
    required this.activityCount,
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
      child: SizedBox(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 10.h),
          child: Column(
            children: [
              Row(
                children: [
                  AppTexts.fw4fz4(salesCode, fontWeight: FontWeight.w500),
                  Spacer(),
                  AppTexts.fw4fz4(manager, fontSize: 10.sp),
                ],
              ),
              SizedBox(
                height: 10.h,
              ),
              Row(
                children: [
                  PerfomanceCard(
                    name: "Leads",
                    value: leadsCount,
                    nameSize: 10.sp,
                    valueSize: 14.sp,
                  ),
                  Spacer(),
                  PerfomanceCard(
                    name: "Orders",
                    value: ordersCount,
                    nameSize: 10.sp,
                    valueSize: 14.sp,
                  ),
                  Spacer(),
                  PerfomanceCard(
                    name: "Activities",
                    value: activityCount,
                    nameSize: 10.sp,
                    valueSize: 14.sp,
                  ),
                  Spacer(),
                  Icon(
                    Icons.arrow_forward,
                    color: AppColors.secondary,
                    size: 25.sp,
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
