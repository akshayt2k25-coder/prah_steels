import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/core/widgets/rowTexts_common.dart';
import 'package:prabhusteels/core/widgets/custom_dropdown.dart';
import 'package:prabhusteels/core/widgets/curvedbox_greycolor.dart';
import 'package:prabhusteels/Se/feature/activity/view/activity_detailed_view.dart';
import 'package:prabhusteels/Se/feature/target_achievement/widget/year_widget.dart';
import 'package:prabhusteels/core/widgets/custom_reusable_listview_seperator.dart';
import 'package:prabhusteels/Dsm/feature/se_activity_summary/view/dsm_seactivity_summaryreport_individual_list_screen.dart';
import 'package:prabhusteels/Dsm/feature/se_activity_summary/controller/dsm_seactivity_summary_for_individual_controller.dart';

class Dsmseactivitysummarydetailedviewforindividual extends StatelessWidget {
  Dsmseactivitysummarydetailedviewforindividual({super.key});
  static const routeName = "/dsmseactivitysummarydetailedviewforindividual";
  late final controller =
      Get.find<dsmseactivitysummaryforindividualcontrolller>();
  List<String> statusList = ["Pending", "Deliverd", "Dispatched"];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            Obx(() {
              return CusttomCommonAppBAr(
                  appBArName: controller.appBarName.value);
            }),
            Expanded(
                child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: AppSpacings.marginWidth,
                    vertical: AppSpacings.marginHeight),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppTexts.fw4fz4(
                      "Select a year and month to view Activities.",
                    ),
                    gap2,
                    Obx(() {
                      return Row(
                        children: [
                          Expanded(
                            child: CustomDropDownWidget<String>(
                              title: "Select Month",
                              suffixIconData: Icons.keyboard_arrow_down,
                              getItemTAble: (ak) => ak,
                              onSuffixIcon: () {},
                              onChanged: (va) {
                                controller.selectMonthFunc(va ?? "");
                              },
                              itemList: const [
                                "January",
                                "February",
                                "March",
                                "April",
                                "May",
                                "June",
                                "July",
                                "August",
                                "September",
                                "October",
                                "November",
                                "December"
                              ],
                              selectedItem: controller.selectedMonth.value,
                            ),
                          ),
                          SizedBox(
                            width: 10,
                          ),
                          Obx(() {
                            return Expanded(
                              child: YearDropdown(
                                title: "Select Year",
                                onChanged: (va) {
                                  controller.selectYearFunc(va ?? "2025");
                                },
                                hintText: "Select Year",
                                selectedItem: controller.selectedYear.value,
                              ),
                            );
                          }),
                        ],
                      );
                    }),
                    gap2,
                    AppTexts.Subheading(
                      "${controller.selectedMonth.value}, ${controller.selectedYear.value}",
                    ),
                    gap2,
                    AppTexts.Subtext("Total Activity"),
                    gap1,
                    Obx(() {
                      return AppTexts.boldHeadingText(
                        (controller.selectedtotalactivty.value ?? 0).toString(),
                        color: AppColors.green,
                      );
                    }),
                    Divider(),
                    SizedBox(
                      height: 5.h,
                    ),
                    AppTexts.Subheading(
                      "Basic Information",
                    ),
                    SizedBox(
                      height: 10.h,
                    ),
                    Obx(() {
                      return CommonCurvedContentContainer(
                        backgroundColor: AppColors.primary,
                        children: [
                          rowTextsCommon(
                              " Employee Name",
                              controller
                                      .Modeldsmactivityreportforindividualreport
                                      .value
                                      .employeeDetails
                                      ?.employeeName ??
                                  "Nil"),
                          rowTextsCommon(
                              " Employee Code",
                              controller
                                      .Modeldsmactivityreportforindividualreport
                                      .value
                                      .employeeDetails
                                      ?.employeeCode ??
                                  "Nil"),
                          rowTextsCommon(
                              " Email",
                              controller
                                      .Modeldsmactivityreportforindividualreport
                                      .value
                                      .employeeDetails
                                      ?.email ??
                                  "Nil"),
                          rowTextsCommon(
                              " Phone",
                              controller
                                      .Modeldsmactivityreportforindividualreport
                                      .value
                                      .employeeDetails
                                      ?.phone ??
                                  "Nil",
                              padding: EdgeInsets.zero),
                        ],
                      );
                    }),
                    gap2,
                    AppTexts.fw4fz4(
                      "View total Activity for this Sales Executive.",
                      color: AppColors.secondaryLightText,
                    ),
                    gap2,
                    Obx(() {
                      return ReusableListViewBuilder(
                        itemList: controller
                                .Modeldsmactivityreportforindividualreport
                                .value
                                .activities ??
                            [],
                        itemBuilder: (context, index) =>
                            DsmseactivitysummarydetailedscreenListscreen(
                                onTap: () {
                                  Get.toNamed(
                                      EventTimeDetailedviewScreen.routeName,
                                      arguments: {
                                        "id": controller
                                            .Modeldsmactivityreportforindividualreport
                                            .value
                                            .activities![index]
                                            .activityId
                                            .toString(),
                                      });
                                },
                                status: controller
                                        .Modeldsmactivityreportforindividualreport
                                        .value
                                        .activities![index]
                                        .status ??
                                    "",
                                model: controller
                                    .Modeldsmactivityreportforindividualreport
                                    .value
                                    .activities![index]),
                      );
                    })
                  ],
                ),
              ),
            ))
          ],
        ),
      ),
    );
  }
}
