import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/core/widgets/employee_name_search.dart';
import 'package:prabhusteels/core/widgets/filter_section.dart';
import 'package:prabhusteels/core/widgets/custom_dropdown.dart';
import 'package:prabhusteels/Core/widgets/rowTexts_common.dart';
import 'package:prabhusteels/Core/widgets/curvedbox_greycolor.dart';
import 'package:prabhusteels/Se/feature/target_achievement/widget/year_widget.dart';
import 'package:prabhusteels/Sm/features/sales_target_&_acheivement/controller/sales_target_&_acheivement_controller.dart';

class Salestargetandacheivement extends StatelessWidget {
  Salestargetandacheivement({super.key});
  static const routeName = "/salestargetandacheivement";
  late final controller = Get.find<SalesTargetAchievementController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            CusttomCommonAppBAr(
              appBArName: "Sales Target Overview",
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
                  return Column(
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
                                final isSelected = controller
                                        .selectedProduct.value.productId ==
                                    data.productId;
                                return FilterButton(
                                  text: data.productName ?? "",
                                  onTap: () =>
                                      controller.selectProductType(data),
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
                      gap,
                      SizedBox(
                        width: MediaQuery.of(context).size.width,
                        height: 40,
                        child: ListView(
                          padding: EdgeInsets.zero,
                          scrollDirection: Axis.horizontal,
                          children: [
                            FilterButton(
                                text: "Sales Executive",
                                onTap: () {
                                  controller.changeFilter("1");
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
                                text: "Area sales officers",
                                onTap: () {
                                  controller.changeFilter("2");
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
                                text: "District Sales Manager",
                                onTap: () {
                                  controller.changeFilter("3");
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
                                text: "Regional Sales Manager",
                                onTap: () {
                                  controller.changeFilter("4");
                                },
                                backgroundColor:
                                    controller.filterValue.value == "4"
                                        ? AppColors.secondaryThem
                                        : AppColors.primary,
                                textStyle: TextStyle(
                                    color: controller.filterValue.value == "4"
                                        ? AppColors.white
                                        : AppColors.secondary)),
                          ],
                        ),
                      ),
                      gap2,
                      SearchEmployeeByNmae(
                        id: controller.filterValue.value,
                        title: "Select Employee",
                        controller: controller.employeeController,
                        maxSelection: 1,
                        key: controller.employeeStateKey,
                        productId:controller
                                        .selectedProduct.value.productId.toString() ,
                        onChanged: (list) {
                          debugPrint("list $list");
                          controller.onEmployeeSelected(list);
                        },
                        items: [],
                      ),
                      gap2,
                      AppTexts.fw4fz4(
                          "Select a year and month to view Achievement.",
                          fontSize: 14.sp,
                          color: AppColors.secondary,
                          fontWeight: FontWeight.w300),
                      gap2,
                      Row(
                        children: [
                          Expanded(
                            child: CustomDropDownWidget<String>(
                              title: "Select Month",
                              suffixIconData: Icons.keyboard_arrow_down,
                              getItemTAble: (ak) => ak,
                              onSuffixIcon: () {},
                              onChanged: (va) {
                                controller.selectMonth(va ?? "");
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
                          Expanded(
                            child: YearDropdown(
                              title: "Select Year",
                              onChanged: (selectedYear) {
                                controller.selectYear(selectedYear ?? "2026");
                              },
                              hintText: "Select Year",
                              selectedItem: controller.selectedYear.value,
                            ),
                          ),
                        ],
                      ),
                      gap2,
                      Obx(() {
                        final employee = controller.selectedEmployee.value;
                        if (employee == null ||
                            (employee.name?.isEmpty ?? true)) {
                          return SizedBox.shrink();
                        }
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Divider(),
                            gap2,
                            AppTexts.heading(
                              "Target and Achievement",
                              color: AppColors.secondaryLightText,
                            ),
                            gap2,
                            CommonCurvedContentContainer(
                              backgroundColor: AppColors.primary,
                              children: [
                                rowTextsCommon(
                                    "Employee", employee.name ?? "Nil"),
                                rowTextsCommon(
                                    "Email", employee.email ?? "Nil"),
                                rowTextsCommon(
                                    "Phone", employee.phone ?? "Nil"),
                                rowTextsCommon(
                                    "District", employee.districtName ?? "Nil"),
                                rowTextsCommon("Designation",
                                    employee.designation ?? "Nil",
                                    padding: EdgeInsets.zero),
                              ],
                            ),
                            gap2,
                          ],
                        );
                      }),
                      AppTexts.fw4fz4(
                        "Showing reports for ${controller.selectedMonth.value} , ${controller.selectedYear.value}",
                      ),
                      gap2,
                      Column(
                        children: [
                          TargetCard(
                            title: "Unique Leads",
                            targetValue: controller
                                    .dataModel.value?.target?.uniqueLead
                                    .toString() ??
                                "0",
                            achievedValue: (controller
                                    .dataModel.value?.achieved?.uniqueLeads
                                    ?.toString() ??
                                '0'),
                            imagePath: "asset/card.png",
                            achievedImagePath: "asset/Achieved.png",
                            month: controller.selectedMonth.value ?? 'January',
                            year: controller.selectedYear.value ?? '2026',
                          ),
                          gap2,
                          TargetCard(
                            title: "Customer Visit",
                            targetValue: (controller
                                    .dataModel.value?.target?.customerVisit
                                    ?.toString() ??
                                '0'),
                            achievedValue: (controller
                                    .dataModel.value?.achieved?.customerVisit
                                    ?.toString() ??
                                '0'),
                            imagePath: "asset/card.png",
                            achievedImagePath: "asset/Achieved.png",
                            month: controller.selectedMonth.value ?? 'January',
                            year: controller.selectedYear.value ?? '2026',
                          ),
                          gap2,
                          TargetCard(
                            title: "Ashiyana",
                            targetValue: (controller
                                    .dataModel.value?.target?.aashiyana
                                    ?.toString() ??
                                '0'),
                            achievedValue: (controller
                                    .dataModel.value?.achieved?.aashiyana
                                    ?.toString() ??
                                '0'),
                            imagePath: "asset/card.png",
                            achievedImagePath: "asset/Achieved.png",
                            month: controller.selectedMonth.value ?? 'January',
                            year: controller.selectedYear.value ?? '2026',
                          ),
                          gap2,
                          TargetCard(
                            title: "Products",
                            targetValue: (controller
                                    .dataModel.value?.target?.aashiyana
                                    ?.toString() ??
                                '0'),
                            achievedValue: (controller
                                    .dataModel.value?.achieved?.aashiyana
                                    ?.toString() ??
                                '0'),
                            imagePath: "asset/card.png",
                            achievedImagePath: "asset/Achieved.png",
                            month: controller.selectedMonth.value ?? 'January',
                            year: controller.selectedYear.value ?? '2026',
                          ),
                        ],
                      ),
                      gap2,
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

class TargetCard extends StatelessWidget {
  final String title;
  final String targetValue;
  final String achievedValue;
  final String imagePath;
  final String achievedImagePath;
  final String month;
  final String year;

  TargetCard({
    required this.title,
    required this.targetValue,
    required this.achievedValue,
    required this.imagePath,
    required this.achievedImagePath,
    required this.month,
    required this.year,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16.0),
            child: Image.asset(
              imagePath,
              fit: BoxFit.cover,
            ),
          ),
        ),
        Container(
          width: MediaQuery.of(context).size.width,
          padding: EdgeInsets.symmetric(
              horizontal: AppSpacings.marginWidth,
              vertical: AppSpacings.marginHeight),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15.r),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(
                    color: Colors.black,
                    width: 1,
                  ),
                ),
                height: 22,
                width: 80,
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(4.0),
                    child: Text(
                      '$month, $year',
                      style: TextStyle(
                        fontSize: 10.0,
                        color: AppColors.secondary,
                      ),
                    ),
                  ),
                ),
              ),
              gap2,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppTexts.fw4fz4(
                    title,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: AppColors.secondary,
                  ),
                ],
              ),
              gap1,
              Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          AppTexts.fw4fz4(
                            "Target",
                            color: AppColors.secondary.withOpacity(.7),
                          ),
                          SizedBox(width: 5),
                          Image.asset(
                            "asset/Plus.png",
                            width: 10,
                            height: 10,
                          ),
                        ],
                      ),
                      gap1,
                      AppTexts.fw4fz4(
                        targetValue,
                        fontSize: 26,
                        fontWeight: FontWeight.w600,
                      ),
                    ],
                  ),
                  Spacer(),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          AppTexts.fw4fz4(
                            "Achieved",
                            color: AppColors.secondary.withOpacity(.7),
                          ),
                          SizedBox(width: 5),
                          Image.asset(
                            achievedImagePath,
                            width: 10,
                            height: 10,
                          ),
                        ],
                      ),
                      gap1,
                      AppTexts.fw4fz4(
                        achievedValue,
                        color: AppColors.green,
                        fontSize: 26,
                        fontWeight: FontWeight.w600,
                      ),
                    ],
                  ),
                ],
              )
            ],
          ),
        ),
      ],
    );
  }
}
