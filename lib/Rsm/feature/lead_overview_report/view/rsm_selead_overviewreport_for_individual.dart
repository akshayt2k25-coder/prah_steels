import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/Rsm/feature/lead_overview_report/view/rsm_selead_overviewreport_individual_list_screen.dart';
import 'package:prabhusteels/Se/feature/all_lead/view/won_lead_list_preview_screen.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/core/widgets/filter_section.dart';
import 'package:prabhusteels/core/widgets/rowTexts_common.dart';
import 'package:prabhusteels/core/widgets/curvedbox_greycolor.dart';
import 'package:prabhusteels/core/widgets/custom_dropdown.dart';
import 'package:prabhusteels/Se/feature/all_lead/view/lost_lead_detailed_screen.dart';
import 'package:prabhusteels/Se/feature/all_lead/view/open_lead_detailed_screen.dart';
import 'package:prabhusteels/Se/feature/target_achievement/widget/year_widget.dart';
import 'package:prabhusteels/Dsm/feature/se_lead_summary/view/dsm_selead_summaryreport_individual_list_screen.dart';
import 'package:prabhusteels/Rsm/feature/lead_overview_report/controller/rsm_selead_overview%20for_individual_controller.dart';

class Rsmseleadsummarydetailedviewforindividual extends StatelessWidget {
  Rsmseleadsummarydetailedviewforindividual({super.key});
  static const routeName = "/rsmseleadsummarydetailedviewforindividual";
  late final _controller =
      Get.find<Rsmseleadoverviewforindividualcontrolller>();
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
                  appBArName: _controller.appBarNAme.value);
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
                      "Select a year and month to view Leads.",
                      color: AppColors.secondaryLightText,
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
                                _controller.selectMonthFunc(va ?? "");
                                // debugPrint("Selected month: $va");
                                // controller.selectedMonth.value = va ?? "";
                                // int monthNumeric = _getMonthNumericValue(va ?? "");
                                // debugPrint(monthNumeric);
                                // controller.getTargetAchievement(
                                //   monthNumeric.toString(),
                                //   controller.selectedYear.value,
                                // );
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
                              selectedItem: _controller.selectedMonth.value,
                            ),
                          ),
                          SizedBox(
                            width: 10,
                          ),
                          Obx(() {
                            return Expanded(
                              child: YearDropdown(
                                title: "Select Year",
                                onChanged: (selectedYear) {
                                  _controller
                                      .selectYearFunc(selectedYear ?? "");
                                  // debugPrint("Selected Year: $selectedYear");
                                  // controller.selectedYear.value = selectedYear ?? "";
                                  // int monthNumeric = _getMonthNumericValue(
                                  //     controller.selectedMonth.value);
                                  // controller.getTargetAchievement(
                                  //   monthNumeric.toString(), // Convert month to string
                                  //   selectedYear ?? "", // Pass selected year
                                  // );
                                },
                                hintText: "Select Year",
                                selectedItem: _controller.selectedYear.value,
                              ),
                            );
                          }),
                        ],
                      );
                    }),
                    gap2,
                    Obx(() {
                      return AppTexts.heading(
                          "${_controller.selectedMonth.value},${_controller.selectedYear.value}");
                    }),
                    gap2,
                    Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AppTexts.Subtext("Lead open"),
                            gap1,
                            Obx(() {
                              return AppTexts.heading(
                                _controller
                                        .Modeldsmseleadreportforindividualreport
                                        .value
                                        .totalLeads
                                        ?.opened
                                        .toString() ??
                                    "0",
                                color: AppColors.orange,
                              );
                            }),
                          ],
                        ),
                        Spacer(),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AppTexts.Subtext("Lead won"),
                           gap1,
                            Obx(() {
                              return AppTexts.heading(
                                _controller
                                        .Modeldsmseleadreportforindividualreport
                                        .value
                                        .totalLeads
                                        ?.won
                                        .toString() ??
                                    "0",
                                color: AppColors.green,
                              );
                            }),
                          ],
                        ),
                        Spacer(),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AppTexts.Subtext("Lead lost"),
                         gap1,
                            Obx(() {
                              return AppTexts.heading(
                                _controller
                                        .Modeldsmseleadreportforindividualreport
                                        .value
                                        .totalLeads
                                        ?.lost
                                        .toString() ??
                                    "",
                                color: AppColors.red,
                              );
                            }),
                          ],
                        )
                      ],
                    ),
                    Divider(),
                    gap2,
                    AppTexts.heading("Basic Information", fontSize: 16.sp),
                    gap2,
                    Obx(() {
                      return CommonCurvedContentContainer(
                        backgroundColor: AppColors.primary,
                        children: [
                          rowTextsCommon(
                              " Employee Name",
                              _controller
                                      .Modeldsmseleadreportforindividualreport
                                      .value
                                      .employee
                                      ?.employeeName ??
                                  ""),
                          rowTextsCommon(
                              " Employee Code",
                              _controller
                                      .Modeldsmseleadreportforindividualreport
                                      .value
                                      .employee
                                      ?.employeeCode ??
                                  ""),
                          rowTextsCommon(
                              " Email",
                              _controller
                                      .Modeldsmseleadreportforindividualreport
                                      .value
                                      .employee
                                      ?.email ??
                                  ""),
                          rowTextsCommon(
                              " Phone",
                              _controller
                                      .Modeldsmseleadreportforindividualreport
                                      .value
                                      .employee
                                      ?.phone ??
                                  "",
                              padding: EdgeInsets.zero),
                        ],
                      );
                    }),
                    gap2,
                    AppTexts.fw4fz4(
                      "View total leads for this Sales.",
                    ),
                    gap2,
                    Obx(() {
                      return Container(
                        width: Get.width,
                        height: 40.h,
                        child: ListView(
                          scrollDirection: Axis.horizontal,
                          children: [
                            FilterButton(
                                text: "Open Leads",
                                onTap: () {
                                  _controller.slecteFilter("Opened");
                                },
                                backgroundColor:
                                    _controller.filter.value == "Opened"
                                        ? AppColors.secondaryThem
                                        : AppColors.primary,
                                textStyle: TextStyle(
                                    color: _controller.filter.value == "Opened"
                                        ? AppColors.white
                                        : AppColors.secondary)),
                            SizedBox(
                              width: 10.w,
                            ),
                            FilterButton(
                                text: "Won Leads",
                                onTap: () {
                                  _controller.slecteFilter("Won");
                                },
                                backgroundColor:
                                    _controller.filter.value == "Won"
                                        ? AppColors.secondaryThem
                                        : AppColors.primary,
                                textStyle: TextStyle(
                                    color: _controller.filter.value == "Won"
                                        ? AppColors.white
                                        : AppColors.secondary)),
                            SizedBox(
                              width: 10.w,
                            ),
                            FilterButton(
                                text: "Lost Leads",
                                onTap: () {
                                  _controller.slecteFilter("Lost");
                                },
                                backgroundColor:
                                    _controller.filter.value == "Lost"
                                        ? AppColors.secondaryThem
                                        : AppColors.primary,
                                textStyle: TextStyle(
                                    color: _controller.filter.value == "Lost"
                                        ? AppColors.white
                                        : AppColors.secondary)),
                          ],
                        ),
                      );
                    }),
                    gap2,
                    Obx(() {
                      return ListView.builder(
                          shrinkWrap: true,
                          padding: EdgeInsets.zero,
                          physics: ScrollPhysics(),
                          itemCount: _controller.leadList.value.length,
                          itemBuilder: (context, index) {
                            var data = _controller.leadList.value[index];
                            return RsmseleadsummarydetailedscreenListscreen(
                              date: data.createdAt ?? "",
                              name: data.customerName ?? "",
                              type: data.customerType ?? "",
                              location: data.location ?? "",
                              onTap: () {
                                _controller.filter.value == "Opened"
                                    ? Get.toNamed(
                                        OpenLeadDetailedScreen.routeName,
                                        arguments: {
                                            "id": _controller
                                                .leadList.value[index].id
                                                .toString(),
                                            "name": _controller.leadList
                                                .value[index].customerName
                                          })
                                    : _controller.filter.value == "Won"
                                        ? Get.toNamed(
                                            WonLeadListPreviewScreen.routeName,
                                            arguments: {
                                                "id": _controller
                                                    .leadList.value[index].id
                                                    .toString(),
                                                "name": _controller.leadList
                                                    .value[index].customerName
                                              })
                                        : Get.toNamed(
                                            LostLeaddetailedScreen.routeName,
                                            arguments: {
                                                "isEdit": true,
                                                "id": _controller
                                                    .leadList.value[index].id
                                                    .toString(),
                                                "name": _controller.leadList
                                                    .value[index].customerName
                                              });
                              },
                            );
                          });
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
