import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/Core/utils/app_formatter.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/status_button.dart';
import 'package:prabhusteels/Aso/features/dealer_order_request/model/model_dealer_order_request.dart';

class ListallOrderRequestManagemmentcard extends StatelessWidget {
  final String status;
  final Function? onTap;
  final ModelAsodealerorderlist? model;
  const ListallOrderRequestManagemmentcard(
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
        children: [
          Row(
            children: [
              AppTexts.Subheading(
                "OD00${model?.id.toString() ?? ""}",
              ),
              const Spacer(),
              StatusButoon(
                  text: status,
                  backgroundColor: status == "Pending"
                      ? AppColors.orange.withOpacity(.1)
                      : status == "Accounts Rejected"
                          ? AppColors.red.withOpacity(.1)
                          : AppColors.green.withOpacity(.1),
                  textColor: status == "Pending"
                      ? AppColors.orange
                      : status == "Accounts Rejected"
                          ? AppColors.red
                          : AppColors.green)
            ],
          ),
          SizedBox(
            height: 3.h,
          ),
          Row(
            children: [
              AppTexts.Subtext(model?.createdAt ?? "",
                  color: AppColors.secondary.withOpacity(.7)),
            ],
          ),
          SizedBox(
            height: 3.h,
          ),
          Row(
            children: [
              SizedBox(
                width: MediaQuery.of(context).size.width / 1.74,
                child: AppTexts.fw4fz4(model?.dealer?.name ?? "",
                    color: AppColors.secondary.withOpacity(.7)),
              ),
              const Spacer(),
              AppTexts.Subheading(
                  "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(model?.totalAmount.toString() ?? '0.00')}",
                  color: AppColors.secondary),
            ],
          ),
        ],
      ),
    );
  }
}
