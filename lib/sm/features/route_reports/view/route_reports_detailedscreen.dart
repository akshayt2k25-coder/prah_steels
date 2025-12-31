import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/Core/widgets/curvedbox_greycolor.dart';
import 'package:prabhusteels/Core/widgets/rowTexts_common.dart';
import 'package:prabhusteels/Core/widgets/custom_reusable_listview_seperator.dart';
import 'package:prabhusteels/Sm/features/route_reports/view/route_report_detailedscreen_tile.dart';
import 'package:prabhusteels/Sm/features/route_reports/controller/route_reports_detailerscreen_controller.dart';

class Routereportoverviewdetailedscreen extends StatelessWidget {
  Routereportoverviewdetailedscreen({super.key});
  static const routeName = "/routereportoverviewdetailedscreen";
  late final controller =
      Get.find<Routereportoverviewdetailedscreencontrolller>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            Obx(() {
              return CusttomCommonAppBAr(
                appBArName: controller.appBArName.value,
                //trailingIcon: Icons.list,
                // trailingPress: () {
                //   DsmtotalsalesfilterbottomSheet();
                // },
              );
            }),
            Expanded(
                child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: AppSpacings.marginWidth,
                    vertical: AppSpacings.marginHeight),
                child: Obx(() {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppTexts.Subheading(
                        "Date Details",
                        color: AppColors.secondaryLightText,
                      ),
                      gap2,
                      CommonCurvedContentContainer(
                        backgroundColor: AppColors.primary,
                        children: [
                          rowTextsCommon("Date",
                              controller.dataModel.value.assignDate ?? ""),
                          rowTextsCommon(
                              "Month", controller.dataModel.value.month ?? ""),
                          rowTextsCommon(
                              "Year", controller.dataModel.value.year ?? "",
                              padding: EdgeInsets.zero),
                        ],
                      ),
                      gap2,
                      AppTexts.heading(
                        "Route Summary",
                        color: AppColors.secondaryLightText,
                      ),
                      gap2,
                      Obx(() {
                        final routeSummaryList =
                            controller.dataModel.value.routeSummary ?? [];

                        if (routeSummaryList.isEmpty) {
                          return Center(
                            child: Text(
                              "No dealer assigned",
                              style:
                                  TextStyle(fontSize: 16, color: Colors.grey),
                            ),
                          );
                        }
                        return ReusableListViewBuilder(
                          itemList: routeSummaryList,
                          itemBuilder: (context, index) {
                            final data = routeSummaryList[index];
                            return RoutereportdetailedListCard(
                              model: data,
                              status: data.status ?? "",
                            );
                          },
                        );
                      })
                    ],
                  );
                }),
              ),
            ))
          ],
        ),
      ),
    );
  }
}
