import 'package:flutter/material.dart';
import 'package:prabhusteels/core/widgets/status_button.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/Se/feature/influencer_visit/model/model_Influencervisit_list.dart';

class InfluencerVisitListScreen extends StatelessWidget {
  final Function? onTap;
  final ModelInfluencerList? model;
  const InfluencerVisitListScreen({super.key, this.onTap, this.model});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (onTap != null) {
          onTap!();
        }
      },
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          color: Colors.transparent,
          child: Column(
            children: [
              Row(
                children: [
                  AppTexts.Subtext(
                    "Status",
                  ),
                  Spacer(),
                  StatusButoon(
                    text: model?.status.toString() ?? "",
                    backgroundColor: model?.status == "Follow Up"
                        ? AppColors.orange
                        : model?.status == "Lost"
                            ? AppColors.red
                            : AppColors.green, // Won / others
                    textColor: AppColors.white,
                  )
                ],
              ),
              gap1,
              Row(
                children: [
                  AppTexts.Subtext2(
                    "Influencer Name",
                  ),
                  const Spacer(),
                  AppTexts.Subtext2(
                    "Date",
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: MediaQuery.of(context).size.width / 3,
                    child: AppTexts.fw4fz4(model?.influencerName ?? "",
                        fontWeight: FontWeight.w500),
                  ),
                  SizedBox(
                    width: 5,
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      AppTexts.fw4fz4(
                        model?.status == "Follow Up"
                            ? (model?.followUpDate ?? "")
                            : (model?.createdAt ?? ""),
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                    ],
                  )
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
                  AppTexts.fw4fz4(model?.purpose ?? "",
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
      ),
    );
  }
}
