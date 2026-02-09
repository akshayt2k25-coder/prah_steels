import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/Variables.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/utils/app_formatter.dart';
import 'package:prabhusteels/core/utils/common_function.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/core/widgets/filter_section.dart';
import 'package:prabhusteels/core/widgets/no_data_found.dart';
import 'package:prabhusteels/core/widgets/custom_dropdown.dart';
import 'package:prabhusteels/core/widgets/custom_reusable_listview_seperator.dart';
import 'package:prabhusteels/Se/feature/target_achievement/widget/year_widget.dart';
import 'package:prabhusteels/Rsm/feature/sales_overview_report/controller/rsm_sesales_overviewreport_controller.dart';
import 'package:prabhusteels/Rsm/feature/sales_overview_report/view/rsm_sesales_overviewreport_for_individual.dart';
import 'package:prabhusteels/Rsm/feature/sales_overview_report/view/rsm_sesales_overviewreport_listscreen.dart';

class RsmsealessummaryreportList extends StatelessWidget {
  RsmsealessummaryreportList({super.key});
  static const routeName = "/rsmsealessummaryreportList";
  late final controller = Get.find<Rsmsesalessummarycontrolller>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            CusttomCommonAppBAr(
              appBArName: "Sales Overview Reports",
              //trailingIcon: Icons.list,
              // trailingPress: () {
              //   DsmtotalsalesfilterbottomSheet();
              // },
            ),
            Expanded(
                child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: AppSpacings.marginWidth,
                    vertical: AppSpacings.marginHeight),
                child: Obx(() {
                  return controller.isLoading.value
                      ? SpinKitDoubleBounce(
                          color: AppColors.secondaryThem,
                        )
                      : controller.productsList.value.isEmpty
                          ? Center(
                              child: AppTexts.fw4fz4("No results found."),
                            )
                          : Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                  height: 40,
                                  child: Obx(() {
                                    return ListView.separated(
                                      scrollDirection: Axis.horizontal,
                                      separatorBuilder: (_, __) =>
                                          const SizedBox(width: 10),
                                      itemCount: controller.productsList.length,
                                      itemBuilder: (context, index) {
                                        final data =
                                            controller.productsList[index];
                                        return Obx(() {
                                          final isSelected = controller
                                                  .selectedProduct.value ==
                                              data;
                                          return FilterButton(
                                            text: data.productName ?? "",
                                            onTap: () => controller
                                                .selectProductType(data),
                                            backgroundColor: isSelected
                                                ? AppColors.secondaryThem
                                                : AppColors.primary,
                                            textStyle: TextStyle(
                                              color: isSelected
                                                  ? AppColors.white
                                                  : AppColors.secondary,
                                            ),
                                          );
                                        });
                                      },
                                    );
                                  }),
                                ),
                                gap2,
                                AppTexts.fw4fz4(
                                  "Select a year and month to view Sales Overview Report.",
                                ),
                                gap2,
                                Row(
                                  children: [
                                    Expanded(
                                      child: CustomDropDownWidget<String>(
                                        title: "Select Month",
                                        suffixIconData:
                                            Icons.keyboard_arrow_down,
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
                                        selectedItem:
                                            controller.selectedMonth.value,
                                      ),
                                    ),
                                    SizedBox(
                                      width: 10,
                                    ),
                                    Expanded(
                                      child: YearDropdown(
                                        title: "Select Year",
                                        onChanged: (selectedYear) {
                                          controller.selectYearFunc(
                                              selectedYear ?? "2026");
                                        },
                                        hintText: "Select Year",
                                        selectedItem:
                                            controller.selectedYear.value,
                                      ),
                                    ),
                                  ],
                                ),
                                gap2,
                                controller.dataLoading.value
                                    ? SpinKitDoubleBounce(
                                        color: AppColors.secondaryThem,
                                      )
                                    : controller.productsList.value.isEmpty
                                        ? Center(
                                            child: AppTexts.fw4fz4(
                                                "No results found."),
                                          )
                                        : Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Obx(() {
                                                return Container(
                                                  width: MediaQuery.of(context)
                                                      .size
                                                      .width,
                                                  padding: EdgeInsets.symmetric(
                                                      horizontal: 10.w,
                                                      vertical: 16.h),
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12.r),
                                                    image: DecorationImage(
                                                      image: AssetImage(
                                                          'asset/report_card.png'),
                                                      fit: BoxFit
                                                          .cover, // Adjust this property as needed
                                                    ),
                                                  ),
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      AppTexts.Subheading(
                                                        "${controller.selectedMonth.value}, ${controller.selectedYear.value}",
                                                      ),
                                                      gap2,
                                                      AppTexts.Subtext(
                                                        " Total Qty ",
                                                      ),
                                                      AppTexts.boldHeadingText(
                                                          "  ${controller.Modelrsmsalessummaryreport.value.totalQtyForPeriod}",
                                                          color:
                                                              AppColors.green),
                                                      gap2,
                                                      AppTexts.Subtext(
                                                        " Total Sales Amount ",
                                                      ),
                                                      AppTexts.boldHeadingText(
                                                          " $rupee ${controller.Modelrsmsalessummaryreport.value.totalSalesForPeriod ?? ""}",
                                                          color: AppColors.red),
                                                    ],
                                                  ),
                                                );
                                              }),
                                              SizedBox(
                                                height: 5.h,
                                              ),
                                              Divider(),
                                              if (controller
                                                      .Modelrsmsalessummaryreport
                                                      .value
                                                      .salesReport
                                                      ?.isNotEmpty ==
                                                  true)
                                                SizedBox(
                                                  height: 5,
                                                ),
                                              if (controller
                                                      .Modelrsmsalessummaryreport
                                                      .value
                                                      .salesReport
                                                      ?.isNotEmpty ==
                                                  true)
                                                Row(
                                                  children: [
                                                    if (Variables.chooseType ==
                                                        "RSM") ...[
                                                      FilterButton(
                                                          text: "SE",
                                                          onTap: () {
                                                            controller
                                                                .filterFunction(
                                                                    "1");
                                                          },
                                                          backgroundColor: controller
                                                                      .filterValue
                                                                      .value ==
                                                                  "1"
                                                              ? AppColors
                                                                  .secondaryThem
                                                              : AppColors
                                                                  .primary,
                                                          textStyle: TextStyle(
                                                              color: controller
                                                                          .filterValue
                                                                          .value ==
                                                                      "1"
                                                                  ? AppColors
                                                                      .white
                                                                  : AppColors
                                                                      .secondary)),
                                                      SizedBox(
                                                        width: 9,
                                                      ),
                                                      FilterButton(
                                                          text: "ASO",
                                                          onTap: () {
                                                            controller
                                                                .filterFunction(
                                                                    "2");
                                                          },
                                                          backgroundColor: controller
                                                                      .filterValue
                                                                      .value ==
                                                                  "2"
                                                              ? AppColors
                                                                  .secondaryThem
                                                              : AppColors
                                                                  .primary,
                                                          textStyle: TextStyle(
                                                              color: controller
                                                                          .filterValue
                                                                          .value ==
                                                                      "2"
                                                                  ? AppColors
                                                                      .white
                                                                  : AppColors
                                                                      .secondary)),
                                                      SizedBox(
                                                        width: 9,
                                                      ),
                                                      FilterButton(
                                                          text: "DSM",
                                                          onTap: () {
                                                            controller
                                                                .filterFunction(
                                                                    "3");
                                                          },
                                                          backgroundColor: controller
                                                                      .filterValue
                                                                      .value ==
                                                                  "3"
                                                              ? AppColors
                                                                  .secondaryThem
                                                              : AppColors
                                                                  .primary,
                                                          textStyle: TextStyle(
                                                              color: controller
                                                                          .filterValue
                                                                          .value ==
                                                                      "3"
                                                                  ? AppColors
                                                                      .white
                                                                  : AppColors
                                                                      .secondary)),
                                                    ],
                                                    if (Variables.chooseType ==
                                                        "SM") ...[
                                                      FilterButton(
                                                          text: "SE",
                                                          onTap: () {
                                                            controller
                                                                .filterFunction(
                                                                    "1");
                                                          },
                                                          backgroundColor: controller
                                                                      .filterValue
                                                                      .value ==
                                                                  "1"
                                                              ? AppColors
                                                                  .secondaryThem
                                                              : AppColors
                                                                  .primary,
                                                          textStyle: TextStyle(
                                                              color: controller
                                                                          .filterValue
                                                                          .value ==
                                                                      "1"
                                                                  ? AppColors
                                                                      .white
                                                                  : AppColors
                                                                      .secondary)),
                                                      SizedBox(
                                                        width: 9,
                                                      ),
                                                      FilterButton(
                                                          text: "ASO",
                                                          onTap: () {
                                                            controller
                                                                .filterFunction(
                                                                    "2");
                                                          },
                                                          backgroundColor: controller
                                                                      .filterValue
                                                                      .value ==
                                                                  "2"
                                                              ? AppColors
                                                                  .secondaryThem
                                                              : AppColors
                                                                  .primary,
                                                          textStyle: TextStyle(
                                                              color: controller
                                                                          .filterValue
                                                                          .value ==
                                                                      "2"
                                                                  ? AppColors
                                                                      .white
                                                                  : AppColors
                                                                      .secondary)),
                                                      SizedBox(
                                                        width: 9,
                                                      ),
                                                      if (ProductUtils
                                                          .isTataTisconOrWiron(
                                                              controller
                                                                      .selectedProduct
                                                                      .value
                                                                      .productCode ??
                                                                  "")) ...[
                                                        FilterButton(
                                                            text: "DSM",
                                                            onTap: () {
                                                              controller
                                                                  .filterFunction(
                                                                      "3");
                                                            },
                                                            backgroundColor: controller
                                                                        .filterValue
                                                                        .value ==
                                                                    "3"
                                                                ? AppColors
                                                                    .secondaryThem
                                                                : AppColors
                                                                    .primary,
                                                            textStyle: TextStyle(
                                                                color: controller
                                                                            .filterValue
                                                                            .value ==
                                                                        "3"
                                                                    ? AppColors
                                                                        .white
                                                                    : AppColors
                                                                        .secondary)),
                                                        SizedBox(
                                                          width: 9,
                                                        ),
                                                        FilterButton(
                                                            text: "RSM",
                                                            onTap: () {
                                                              controller
                                                                  .filterFunction(
                                                                      "4");
                                                            },
                                                            backgroundColor: controller
                                                                        .filterValue
                                                                        .value ==
                                                                    "4"
                                                                ? AppColors
                                                                    .secondaryThem
                                                                : AppColors
                                                                    .primary,
                                                            textStyle: TextStyle(
                                                                color: controller
                                                                            .filterValue
                                                                            .value ==
                                                                        "4"
                                                                    ? AppColors
                                                                        .white
                                                                    : AppColors
                                                                        .secondary)),
                                                      ] else
                                                        FilterButton(
                                                            text: "ASM",
                                                            onTap: () {
                                                              controller
                                                                  .filterFunction(
                                                                      "3");
                                                            },
                                                            backgroundColor: controller
                                                                        .filterValue
                                                                        .value ==
                                                                    "3"
                                                                ? AppColors
                                                                    .secondaryThem
                                                                : AppColors
                                                                    .primary,
                                                            textStyle: TextStyle(
                                                                color: controller
                                                                            .filterValue
                                                                            .value ==
                                                                        "3"
                                                                    ? AppColors
                                                                        .white
                                                                    : AppColors
                                                                        .secondary)),
                                                    ]
                                                  ],
                                                ),
                                              gap2,
                                              if (controller
                                                      .Modelrsmsalessummaryreport
                                                      .value
                                                      .salesReport
                                                      ?.isNotEmpty ==
                                                  true)
                                                AppTexts.fw4fz4(
                                                  "View all sales made by Sales here.",
                                                  color: AppColors
                                                      .secondaryLightText,
                                                ),
                                              gap2,
                                              Obx(() {
                                                return controller
                                                        .salesReportList.isEmpty
                                                    ? NoDataFound()
                                                    : ReusableListViewBuilder(
                                                        itemList: controller
                                                                .salesReportList ??
                                                            [],
                                                        itemBuilder:
                                                            (context, index) {
                                                          var data = controller
                                                                  .salesReportList[
                                                              index];
                                                          return RsmSeSalessummaryListCard(
                                                            employeeName:
                                                                "${data.employeeName ?? ""} -${data.employeeCode ?? ""} ",
                                                            totalQty: data
                                                                    .totalQty
                                                                    ?.toDouble() ??
                                                                0,
                                                            totalSales: AppFormatter
                                                                .formatNumberFromStringtoDoblewithComas(
                                                                    (data.totalSalesReport ??
                                                                            0)
                                                                        .toStringAsFixed(
                                                                            2)),
                                                            onTAp: () {
                                                              Get.toNamed(
                                                                  Rsmsesalessummaryreportdetailedviewforindividual
                                                                      .routeName,
                                                                  arguments: {
                                                                    "product_id": controller
                                                                        .selectedProduct
                                                                        .value
                                                                        .productId
                                                                        .toString(),
                                                                    "app_bar_name":
                                                                        "${data.employeeName} - ${data.employeeCode}",
                                                                    "id": data
                                                                        .employeeId
                                                                        .toString(),
                                                                    "selected_month":
                                                                        controller
                                                                            .selectedMonth
                                                                            .value,
                                                                    "selected_year":
                                                                        controller
                                                                            .selectedYear
                                                                            .value
                                                                  });
                                                            },
                                                          );
                                                        });
                                              })
                                            ],
                                          )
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
