import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/Core/widgets/no_data_found.dart';
import 'package:prabhusteels/core/constants/Variables.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/core/widgets/custom_dropdown.dart';
import 'package:prabhusteels/core/widgets/filter_section.dart';
import 'package:prabhusteels/Se/feature/target_achievement/widget/year_widget.dart';
import 'package:prabhusteels/Core/widgets/custom_reusable_listview_seperator.dart';
import 'package:prabhusteels/Rsm/feature/order_overview_report/controller/rsm_seorder_overviewreport.dart';
import 'package:prabhusteels/Rsm/feature/order_overview_report/view/rsm_seorder_overviewreport_list_tile.dart';
import 'package:prabhusteels/Rsm/feature/order_overview_report/view/rsm_seorder_overviewreport_for_individual.dart';

class RsmseordersummaryListScreen extends StatelessWidget {
  RsmseordersummaryListScreen({super.key});
  static const routeName = "/rsmseordersummaryListScreen";
  //List<String> statusList = ["Pending", "Deliverd", "Dispatched"];
  late final controller = Get.find<Rsmseordersummarycontrolller>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            CusttomCommonAppBAr(
              appBArName: "Order Overview Reports",
              // trailingIcon: Icons.list,
              // trailingPress: () {
              //   OrderoverviwbottomSheet();
              // },
            ),
            Expanded(
                child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: AppSpacings.marginWidth,
                    vertical: AppSpacings.marginHeight),
                child: Column(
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
                            final data = controller.productsList[index];
                            return Obx(() {
                              final isSelected =
                                  controller.selectedProduct.value == data;
                              return FilterButton(
                                text: data.productName ?? "",
                                onTap: () => controller.selectProductType(data),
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
                      "Select a year and month to view Sales orders.",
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
                                  debugPrint("Selected Year: $va");
                                  controller.selectYearFunc(va ?? "2026");
                                  // controller.selectedYear.value = selectedYear ?? "";
                                  // int monthNumeric = _getMonthNumericValue(
                                  //     controller.selectedMonth.value);
                                  // controller.getTargetAchievement(
                                  //   monthNumeric.toString(), // Convert month to string
                                  //   selectedYear ?? "", // Pass selected year
                                  // );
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
                    Obx(() {
                      return Container(
                        width: MediaQuery.of(context).size.width,
                        padding: EdgeInsets.symmetric(
                            horizontal: 10.w, vertical: 16.h),
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage('asset/report_card.png'),
                            fit: BoxFit.cover,
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              AppTexts.Subheading(
                                "${controller.selectedMonth.value}, ${controller.selectedYear.value}",
                              ),
                              gap2,
                              AppTexts.Subtext(
                                "Total Orders ",
                              ),
                              AppTexts.boldHeadingText(
                                  controller.Modeldsmsorderreport.value
                                          .totalOrdersForPeriod
                                          .toString() ??
                                      "",
                                  color: AppColors.green),
                            ],
                          ),
                        ),
                      );
                    }),
                    SizedBox(
                      height: 5.h,
                    ),
                    Divider(),
                    SizedBox(
                      height: 10.h,
                    ),
                    Row(
                      children: [
                        AppTexts.fw4fz4(
                          "View Orders made by Sales here.",
                        ),
                      ],
                    ),
                    gap2,
                    Obx(() {
                      return Row(
                        children: [
                          if (Variables.chooseType == "RSM") ...[
                            FilterButton(
                                text: "SE",
                                onTap: () {
                                  controller.filterFunction("1");
                                },
                                backgroundColor:
                                    controller.filterValue.value == "1"
                                        ? AppColors.secondaryThem
                                        : AppColors.primary,
                                textStyle: TextStyle(
                                    color: controller.filterValue.value == "1"
                                        ? AppColors.white
                                        : AppColors.secondary)),
                            SizedBox(
                              width: 9,
                            ),
                            FilterButton(
                                text: "ASO",
                                onTap: () {
                                  controller.filterFunction("2");
                                },
                                backgroundColor:
                                    controller.filterValue.value == "2"
                                        ? AppColors.secondaryThem
                                        : AppColors.primary,
                                textStyle: TextStyle(
                                    color: controller.filterValue.value == "2"
                                        ? AppColors.white
                                        : AppColors.secondary)),
                            SizedBox(
                              width: 9,
                            ),
                            FilterButton(
                                text: "DSM",
                                onTap: () {
                                  controller.filterFunction("3");
                                },
                                backgroundColor:
                                    controller.filterValue.value == "3"
                                        ? AppColors.secondaryThem
                                        : AppColors.primary,
                                textStyle: TextStyle(
                                    color: controller.filterValue.value == "3"
                                        ? AppColors.white
                                        : AppColors.secondary)),
                          ],
                          if (Variables.chooseType == "SM") ...[
                            FilterButton(
                                text: "SE",
                                onTap: () {
                                  controller.filterFunction("1");
                                },
                                backgroundColor:
                                    controller.filterValue.value == "1"
                                        ? AppColors.secondaryThem
                                        : AppColors.primary,
                                textStyle: TextStyle(
                                    color: controller.filterValue.value == "1"
                                        ? AppColors.white
                                        : AppColors.secondary)),
                            SizedBox(
                              width: 9,
                            ),
                            FilterButton(
                                text: "ASO",
                                onTap: () {
                                  controller.filterFunction("2");
                                },
                                backgroundColor:
                                    controller.filterValue.value == "2"
                                        ? AppColors.secondaryThem
                                        : AppColors.primary,
                                textStyle: TextStyle(
                                    color: controller.filterValue.value == "2"
                                        ? AppColors.white
                                        : AppColors.secondary)),
                            SizedBox(
                              width: 9,
                            ),
                            FilterButton(
                                text: "DSM",
                                onTap: () {
                                  controller.filterFunction("3");
                                },
                                backgroundColor:
                                    controller.filterValue.value == "3"
                                        ? AppColors.secondaryThem
                                        : AppColors.primary,
                                textStyle: TextStyle(
                                    color: controller.filterValue.value == "3"
                                        ? AppColors.white
                                        : AppColors.secondary)),
                            SizedBox(
                              width: 9,
                            ),
                            FilterButton(
                                text: "RSM",
                                onTap: () {
                                  controller.filterFunction("4");
                                },
                                backgroundColor:
                                    controller.filterValue.value == "4"
                                        ? AppColors.secondaryThem
                                        : AppColors.primary,
                                textStyle: TextStyle(
                                    color: controller.filterValue.value == "4"
                                        ? AppColors.white
                                        : AppColors.secondary)),
                          ]
                        ],
                      );
                    }),
                    gap2,
                    Obx(() {
                      return controller.salesOrderList.value.isEmpty
                          ? NoDataFound()
                          : ReusableListViewBuilder(
                              itemList: controller.salesOrderList.value ?? [],
                              itemBuilder: (context, index) {
                                final seorderreport =
                                    controller.salesOrderList[index];
                                return RsmSeordersummaryListCard(
                                  onTap: () {
                                    Get.toNamed(
                                        Rsmseordersummarydetailedviewforindividual
                                            .routeName,
                                        arguments: {
                                          "product_id": controller
                                              .selectedProduct.value.productId
                                              .toString(),
                                          "app_bar_name":
                                              "${seorderreport.employeeName} - ${seorderreport.employeeCode}",
                                          "employee_id": seorderreport
                                              .employeeId
                                              .toString(),
                                          "total_order": seorderreport
                                              .totalOrders
                                              .toString(),
                                          "selected_month":
                                              controller.selectedMonth.value,
                                          "selected_year":
                                              controller.selectedYear.value
                                        });
                                  },
                                  model: controller.salesOrderList[index],
                                );
                              },
                            );
                    })
                  ],
                ),
              ),
            )),
          ],
        ),
      ),
    );
  }
}
