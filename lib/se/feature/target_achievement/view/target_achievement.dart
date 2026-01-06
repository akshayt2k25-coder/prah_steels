import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/core/widgets/app_texts.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/widgets/custom_dropdown.dart';
import 'package:prabhusteels/core/widgets/filter_section.dart';
import 'package:prabhusteels/Se/feature/target_achievement/widget/year_widget.dart';
import 'package:prabhusteels/Se/feature/target_achievement/widget/target_acheivement_card.dart';
import 'package:prabhusteels/Se/feature/target_achievement/controller/target_achievement.dart';

class SeTargetAchievementScreen extends StatelessWidget {
  SeTargetAchievementScreen({super.key});
  static const routeName = "/SeTargetAchievementScreen";
  final controller = Get.find<TargetAchievementController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            const CusttomCommonAppBAr(appBArName: "My Targets"),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(AppSpacings.marginWidth),
                child: Column(
                  children: [
                    greyContentText(
                        "Select a year and month to view your targets and achievements."),
                    gap,
                    SizedBox(
                      height: 45,
                      child: Obx(() {
                        return ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: controller.productsList.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(width: 10),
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
                                        : AppColors.secondary),
                              );
                            });
                          },
                        );
                      }),
                    ),
                    gap,
                    Row(
                      children: [
                        Expanded(child: _monthDropdown()),
                        SizedBox(width: 10),
                        Expanded(child: _yearDropdown()),
                      ],
                    ),
                    gap2,
                    Obx(() {
                      final data = controller.targetAchievement.value;
                      if (controller.isLoading.value) {
                        return const CircularProgressIndicator();
                      }
                      if (data == null) {
                        return greyContentText("No data found");
                      }
                      return Column(
                        children: [
                          Obx(() {
                            return TargetAchievementCard(
                              title: "Unique Leads",
                              month:
                                  controller.selectedMonth.value ?? 'January',
                              year: controller.selectedYear.value ?? '2026',
                              targetValue: controller.targetAchievement.value
                                      ?.target?.uniqueLead
                                      ?.toString() ??
                                  '0',
                              achievedValue: controller.targetAchievement.value
                                      ?.achieved?.uniqueLeads
                                      ?.toString() ??
                                  '0',
                            );
                          }),
                          gap2,
                          Obx(() {
                            return TargetAchievementCard(
                              title: "Influencer Visit",
                              month:
                                  controller.selectedMonth.value ?? 'January',
                              year: controller.selectedYear.value ?? '2026',
                              targetValue: controller.targetAchievement.value
                                      ?.target?.customerVisit
                                      ?.toString() ??
                                  '0',
                              achievedValue: controller.targetAchievement.value
                                      ?.achieved?.customerVisit
                                      ?.toString() ??
                                  '0',
                            );
                          }),
                          gap2,
                          Obx(() {
                            return TargetAchievementCard(
                              title: "Ashiyana",
                              month:
                                  controller.selectedMonth.value ?? 'January',
                              year: controller.selectedYear.value ?? '2026',
                              targetValue: controller.targetAchievement.value
                                      ?.target?.aashiyana
                                      ?.toString() ??
                                  '0',
                              achievedValue: controller.targetAchievement.value
                                      ?.achieved?.aashiyana
                                      ?.toString() ??
                                  '0',
                            );
                          }),
                          gap2,
                          Obx(() {
                            return TargetAchievementCard(
                              title: "Products",
                              month:
                                  controller.selectedMonth.value ?? 'January',
                              year: controller.selectedYear.value ?? '2026',
                              targetValue: controller.targetAchievement.value
                                      ?.target?.orderQuantity
                                      ?.toString() ??
                                  '0',
                              achievedValue: controller.targetAchievement.value
                                      ?.achieved?.orderQuantity
                                      ?.toString() ??
                                  '0',
                              showTon: true,
                            );
                          }),
                        ],
                      );
                    }),
                    gap2,
                    AppTexts.fw4fz4(
                      "Targets and achievements update automatically.",
                      fontSize: 12.sp,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
  // Widget _productFilter() {
  //   return Obx(() {
  //     return ListView.separated(
  //       scrollDirection: Axis.horizontal,
  //       itemCount: controller.productsList.length,
  //       separatorBuilder: (_, __) => const SizedBox(width: 10),
  //       itemBuilder: (context, index) {
  //         final data = controller.productsList[index];
  //         final isSelected = controller.selectedProduct.value == data;
  //         return FilterButton(
  //           text: data.productName ?? "",
  //           onTap: () => controller.selectProductType(data),
  //           backgroundColor:
  //               isSelected ? AppColors.secondaryThem : AppColors.primary,
  //           textStyle: TextStyle(
  //               color: isSelected ? AppColors.white : AppColors.secondary),
  //         );
  //       },
  //     );
  //   });
  // }

  Widget _monthDropdown() {
    return Obx(() {
      return CustomDropDownWidget<String>(
        title: "Select Month",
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
        getItemTAble: (ak) => ak,
        selectedItem: controller.selectedMonth.value,
        onChanged: (value) => controller.changeMonth(value ?? ""),
      );
    });
  }

  Widget _yearDropdown() {
    return Obx(() {
      return YearDropdown(
        selectedItem: controller.selectedYear.value,
        onChanged: (value) => controller.changeYear(value ?? ""),
        title: "Select Year",
      );
    });
  }
}
