import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/utils/app_formatter.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/core/widgets/custom_dropdown.dart';
import 'package:prabhusteels/core/widgets/filter_section.dart';
import 'package:prabhusteels/Sm/features/sales_overview/model/model_region.dart';
import 'package:prabhusteels/Sm/features/sales_overview/widget/Target_card.dart';
import 'package:prabhusteels/Sm/features/sales_overview/widget/year_widget.dart';
import 'package:prabhusteels/Sm/features/sales_overview/widget/Card_total.dart';
import 'package:prabhusteels/Sm/features/sales_overview/widget/Row_item_container.dart';
import 'package:prabhusteels/Sm/features/sales_overview/widget/credit_note_card.dart';
import 'package:prabhusteels/Sm/features/sales_overview/view/sfgrid/sales_performance_sfgrid_view.dart';
import 'package:prabhusteels/Sm/features/sales_overview/view/sfgrid/stock_insight_sfgrid_view.dart';
import 'package:prabhusteels/Sm/features/sales_overview/controller/sales_overview_controller.dart';

class SalesOverview extends StatelessWidget {
  SalesOverview({super.key});
  static const routeName = "/salesOverview";
  late final controller = Get.find<SalesOverviewController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            CusttomCommonAppBAr(
              appBArName: " Sales Overview ",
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
                                AppTexts.heading(
                                    AppFormatter.formatToEventLongDate(
                                      "${DateTime.now()}",
                                    ),
                                    color: AppColors.secondaryThem),
                                gap2,
                                AppTexts.heading(
                                  "Sales & Leads Summary ",
                                ),
                                gap2,
                                Row(
                                  children: [
                                    SizedBox(
                                      width: MediaQuery.of(context).size.width *
                                          .31,
                                      child: YearDropdown(
                                        title: "",
                                        onChanged: (va) =>
                                            controller.updateSelection(
                                          context: "sales",
                                          year: va ?? "2025",
                                        ),
                                        hintText: "Select Year",
                                        selectedItem: controller
                                            .selectedYear_salesandleadsummary
                                            .value,
                                      ),
                                    ),
                                    SizedBox(
                                      width: 15.w,
                                    ),
                                    SizedBox(
                                      width: MediaQuery.of(context).size.width *
                                          .39,
                                      child: CustomDropDownWidget<String>(
                                        title: "",
                                        suffixIconData: Icons.arrow_drop_down,
                                        getItemTAble: (ak) => ak,
                                        onSuffixIcon: () {},
                                        onChanged: (va) =>
                                            controller.updateSelection(
                                          context: "sales",
                                          month: va ?? "",
                                        ),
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
                                        selectedItem: controller
                                            .selectedMonth_salesandleadsummary
                                            .value,
                                      ),
                                    ),
                                    Spacer(),
                                  ],
                                ),
                                gap2,
                                CardTotal(
                                  context: context,
                                  Title: "Total Sales Quantity ",
                                  BorderColor: Color(0xFF85BEFF),
                                  onTap: () {
                                    controller
                                        .exportDataGridToExcel_TotalSalesQuantity();
                                  },
                                  TotalAmount:
                                      " ${controller.ModelSalesoverview_salesandleadsummary.value.totalSalesQuantityTon.toString()} " ??
                                          '0',
                                  TotalAmountColor: AppColors.lightblue,
                                  Ton: true,
                                  TextCount: "Order Count",
                                  Ordercount: controller
                                          .ModelSalesoverview_salesandleadsummary
                                          .value
                                          .totalSalesOrderCount
                                          .toString() ??
                                      '0',
                                  ImagePath: "lib/Sm/asset/bluecard.png",
                                ),
                                gap2,
                                Obx(() {
                                  return CardTotal(
                                    context: context,
                                    Title: "Total Lead Generated ",
                                    BorderColor: Color(0xFFFFBB84),
                                    onTap: () {
                                      controller
                                          .exportDataGridToExcel_TotalLeadGenerated();
                                    },
                                    TotalAmount:
                                        " ${controller.ModelSalesoverview_filtersalesandleadsummary.value.totalLeadsGenerated.toString()}" ??
                                            '0',
                                    icon: true,
                                    TotalAmountColor: AppColors.orange,
                                    Middletext: "${controller.leadType.value}, "
                                        "${controller.customerType.value?.customerTypeName}",
                                    ImagePath: "lib/Sm/asset/browncard.png",
                                  );
                                }),
                                gap2,
                                AppTexts.heading(
                                  " Outstanding Payments ",
                                ),
                                gap2,
                                // Row(
                                //   children: [
                                //     SizedBox(
                                //       width: MediaQuery.of(context).size.width * .31,
                                //       child: YearDropdown(
                                //         title: "",
                                //         onChanged: (va) => controller.updateSelection(
                                //           context: "outstanding",
                                //           year: va ?? "2025",
                                //         ),
                                //         hintText: "Select Year",
                                //         selectedItem: controller
                                //             .selectedYear_outstandingpayment.value,
                                //       ),
                                //     ),
                                //     SizedBox(
                                //       width: 15.w,
                                //     ),
                                //     SizedBox(
                                //       width: MediaQuery.of(context).size.width * .28,
                                //       child: CustomDropDownWidget<String>(
                                //         title: "",
                                //         suffixIconData: Icons.arrow_drop_down,
                                //         getItemTAble: (ak) => ak,
                                //         onSuffixIcon: () {},
                                //         onChanged: (va) => controller.updateSelection(
                                //           context: "outstanding",
                                //           month: va ?? "",
                                //         ),
                                //         itemList: const [
                                //           "January",
                                //           "February",
                                //           "March",
                                //           "April",
                                //           "May",
                                //           "June",
                                //           "July",
                                //           "August",
                                //           "September",
                                //           "October",
                                //           "November",
                                //           "December"
                                //         ],
                                //         selectedItem: controller
                                //             .selectedMonth_outstandingpayment.value,
                                //       ),
                                //     ),
                                //     Spacer()
                                //   ],
                                // ),
                                //gap2,
                                CardTotal(
                                  rupeesign: true,
                                  context: context,
                                  Title: "Total Outstanding Payments ",
                                  BorderColor: Color(0xFFFFA8A6),
                                  onTap: () {
                                    controller
                                        .exportDataGridToExcel_TotalOutstandingPayment();
                                  },
                                  TotalAmount:
                                      " ${controller.ModelSalesoverview_outstandingpaymentcollection.value.totalOutstandingAmount?.toStringAsFixed(2) ?? "0"}",
                                  TotalAmountColor: AppColors.red,
                                  ImagePath: "lib/Sm/asset/redcard.png",
                                ),
                                gap2,
                                CardTotal(
                                  rupeesign: true,
                                  context: context,
                                  Title:
                                      "Total Collection Against Outstanding Payments ",
                                  BorderColor: Color(0xFF54FF7F),
                                  onTap: () {
                                    controller
                                        .exportDataGridToExcel_TotalCollectionAgainstOutstandingPayment();
                                  },
                                  TotalAmount:
                                      " ${controller.ModelSalesoverview_outstandingpaymentcollection.value.totalCollectionAmount?.toStringAsFixed(2) ?? "0"}",
                                  TotalAmountColor: AppColors.green,
                                  ImagePath: "lib/Sm/asset/greencard.png",
                                ),
                                gap2,
                                AppTexts.heading(
                                  " Targets & Achievements ",
                                ),
                                gap2,
                                Column(
                                  children: [
                                    SingleChildScrollView(
                                      scrollDirection: Axis.horizontal,
                                      child: Row(
                                        children: [
                                          SizedBox(
                                            width: MediaQuery.of(context)
                                                    .size
                                                    .width *
                                                0.34,
                                            child: YearDropdown(
                                              title: "",
                                              onChanged: (va) =>
                                                  controller.updateSelection(
                                                context: "target",
                                                year: va ?? "2025",
                                              ),
                                              hintText: "Select Year",
                                              selectedItem: controller
                                                  .selectedYear_target.value,
                                            ),
                                          ),
                                          SizedBox(
                                            width: 15.w,
                                          ),
                                          SizedBox(
                                            width: MediaQuery.of(context)
                                                    .size
                                                    .width *
                                                0.40,
                                            child: CustomDropDownWidget<String>(
                                              title: "",
                                              suffixIconData:
                                                  Icons.arrow_drop_down,
                                              getItemTAble: (ak) => ak,
                                              onSuffixIcon: () {},
                                              onChanged: (va) =>
                                                  controller.updateSelection(
                                                context: "target",
                                                month: va ?? "",
                                              ),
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
                                              selectedItem: controller
                                                  .selectedMonth_target.value,
                                            ),
                                          ),
                                          SizedBox(
                                            width: 15.w,
                                          ),
                                          SizedBox(
                                            width: MediaQuery.of(context)
                                                    .size
                                                    .width *
                                                0.3,
                                            child: CustomDropDownWidget<
                                                EmployeeType>(
                                              title: "",
                                              hintText: "SE",
                                              suffixIconData:
                                                  Icons.arrow_drop_down,
                                              getItemTAble: (ak) => ak.name,
                                              onSuffixIcon: () {},
                                              onChanged: (va) {
                                                controller.select_Emptype(va);
                                              },
                                              itemList:
                                                  controller.employeeList.value,
                                              selectedItem: controller
                                                  .selecedEmployeeType.value,
                                            ),
                                          ),
                                          // Expanded(
                                          //   child: CustomDropDownWidget<String>(
                                          //     title: "",
                                          //     hintText: "SE",
                                          //     suffixIconData: Icons.arrow_drop_down,
                                          //     getItemTAble: (ak) => ak,
                                          //     onSuffixIcon: () {},
                                          //     onChanged: (va) {
                                          //       controller.select_employeetype(va ?? "");
                                          //     },
                                          //     itemList: const [
                                          //       "SE",
                                          //       "ASO",
                                          //       "DSM",
                                          //       "RSM",
                                          //     ],
                                          //     selectedItem:
                                          //         controller.selected_employeetype.value,
                                          //   ),
                                          // ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                gap2,
                                Column(
                                  children: [
                                    TargetCard(
                                      title: "Unique Leads ",
                                      BorderColor: Color(0xFF67B3FF),
                                      onTap: () {
                                        controller
                                            .exportDataGridToExcel_Target_Uniqueleads();
                                      },
                                      targetValue: controller
                                              .ModelSalesoverview_target
                                              .value
                                              ?.targets
                                              ?.uniqueLeads
                                              .toString() ??
                                          "0",
                                      achievedValue: controller
                                              .ModelSalesoverview_target
                                              .value
                                              ?.achievements
                                              ?.uniqueLeads
                                              .toString() ??
                                          "0",
                                      imagePath:
                                          "lib/Sm/asset/blueinvertedcard.png",
                                    ),
                                    gap2,
                                    TargetCard(
                                      title: "Influencer Visit ",
                                      BorderColor: Color(0xFF67B3FF),
                                      onTap: () {
                                        controller
                                            .exportDataGridToExcel_Target_Influencervisit();
                                      },
                                      targetValue: controller
                                              .ModelSalesoverview_target
                                              .value
                                              .targets
                                              ?.influencerVisits
                                              .toString() ??
                                          "0",
                                      achievedValue: controller
                                              .ModelSalesoverview_target
                                              .value
                                              .achievements
                                              ?.influencerVisits
                                              .toString() ??
                                          "0",
                                      imagePath:
                                          "lib/Sm/asset/blueinvertedcard.png",
                                    ),
                                    gap2,
                                    TargetCard(
                                      title: "Ashiyanaa ",
                                      BorderColor: Color(0xFF67B3FF),
                                      onTap: () {
                                        controller
                                            .exportDataGridToExcelTargetAshiyanaa();
                                      },
                                      targetValue: controller
                                              .ModelSalesoverview_target
                                              .value
                                              .targets
                                              ?.aashiyanaOrders
                                              .toString() ??
                                          "0",
                                      achievedValue: controller
                                              .ModelSalesoverview_target
                                              .value
                                              .achievements
                                              ?.aashiyanaOrders
                                              .toString() ??
                                          "0",
                                      imagePath:
                                          "lib/Sm/asset/blueinvertedcard.png",
                                    ),
                                    gap2,
                                    TargetCard(
                                      title: "Products ",
                                      BorderColor: Color(0xFF67B3FF),
                                      onTap: () {
                                        controller
                                            .exportDataGridToExcelTargetProduct();
                                      },
                                      targetsign: true,
                                      targetValue:
                                          "${controller.ModelSalesoverview_target.value.targets?.productQuantity.toString() ?? "0"} ",
                                      acheivedign: true,
                                      achievedValue:
                                          "${controller.ModelSalesoverview_target.value.achievements?.productQuantity.toString() ?? "0"} "
                                          "TON",
                                      imagePath:
                                          "lib/Sm/asset/blueinvertedcard.png",
                                    ),
                                  ],
                                ),
                                gap2,
                                AppTexts.heading(
                                  "Dealer & Influencer Visit\nSummary ",
                                ),
                                gap2,
                                Row(
                                  children: [
                                    SizedBox(
                                      width: MediaQuery.of(context).size.width *
                                          .31,
                                      child: YearDropdown(
                                        title: "",
                                        onChanged: (va) =>
                                            controller.updateSelection(
                                          context: "dealerandinfluencer",
                                          year: va ?? "2025",
                                        ),
                                        hintText: "Select Year",
                                        selectedItem: controller
                                            .selectedYear_dealerandinfluencer
                                            .value,
                                      ),
                                    ),
                                    SizedBox(
                                      width: 15.w,
                                    ),
                                    SizedBox(
                                      width: MediaQuery.of(context).size.width *
                                          .39,
                                      child: CustomDropDownWidget<String>(
                                        title: "",
                                        suffixIconData: Icons.arrow_drop_down,
                                        getItemTAble: (ak) => ak,
                                        onSuffixIcon: () {},
                                        onChanged: (va) =>
                                            controller.updateSelection(
                                          context: "dealerandinfluencer",
                                          month: va ?? "",
                                        ),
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
                                        selectedItem: controller
                                            .selectedMonth_dealerandinfluencer
                                            .value,
                                      ),
                                    ),
                                    Spacer()
                                  ],
                                ),
                                gap2,
                                CardTotal(
                                  context: context,
                                  Title: "Dealer visit ",
                                  BorderColor: Color(0xFF66E75A),
                                  onTap: () {
                                    controller
                                        .exportDataGridToExcelDealerVisit();
                                  },
                                  Middletext:
                                      "${controller.selectedMonth_dealerandinfluencer.value} , ${controller.selectedYear_dealerandinfluencer.value}",
                                  TotalAmount:
                                      "${controller.ModelSalesoverview_outstandingpaymentcollection.value.totalOutstandingAmount?.toStringAsFixed(2) ?? "0"}",
                                  TotalAmountColor: Color(0xFF66E75A),
                                  ImagePath: "lib/Sm/asset/lightgreencard.png",
                                ),
                                gap2,
                                CardTotal(
                                  context: context,
                                  Title: "Influencer visit ",
                                  BorderColor: Color(0xFFA367E5),
                                  onTap: () {
                                    controller
                                        .exportDataGridToExcel_InfluencerVisit();
                                  },
                                  Middletext:
                                      "${controller.selectedMonth_dealerandinfluencer.value} , ${controller.selectedYear_dealerandinfluencer.value}",
                                  TotalAmount:
                                      "${controller.ModelSalesoverview_outstandingpaymentcollection.value.totalOutstandingAmount?.toStringAsFixed(2) ?? "0"}",
                                  TotalAmountColor: Color(0xFFA367E5),
                                  ImagePath: "lib/Sm/asset/violetcard.png",
                                ),
                                gap2,
                                AppTexts.heading(
                                  " Stock Insights ",
                                ),
                                gap2,
                                AppTexts.fw4fz4(
                                  " This shows the current stock status for TATA Tiscon products.",
                                ),
                                gap2,
                                Container(
                                  height: 274.h,
                                  width: Get.width,
                                  child: Obx(() =>
                                      controller.isloading_stockinsight.value ==
                                              true
                                          ? Center(
                                              child: CircularProgressIndicator(
                                              strokeWidth: 0.7,
                                              color: AppColors.primary,
                                            ))
                                          : StockInsight_SfgridView()
                                              .sfgrid_desktop()),
                                ),
                                gap2,
                                Divider(
                                  color: Colors.black,
                                  thickness: .5,
                                  height: 20,
                                ),
                                gap2,
                                AppTexts.heading(
                                  " Total Credit Note Amount ",
                                ),
                                gap2,
                                Row(
                                  children: [
                                    SizedBox(
                                      width: MediaQuery.of(context).size.width *
                                          .31,
                                      child: YearDropdown(
                                        title: "",
                                        onChanged: (va) =>
                                            controller.updateSelection(
                                          context: "creditnote",
                                          year: va ?? "2025",
                                        ),
                                        hintText: "Select Year",
                                        selectedItem: controller
                                            .selectedYear_totalcreditnote.value,
                                      ),
                                    ),
                                    SizedBox(
                                      width: 15.w,
                                    ),
                                    SizedBox(
                                      width: MediaQuery.of(context).size.width *
                                          .39,
                                      child: CustomDropDownWidget<String>(
                                        title: "",
                                        suffixIconData: Icons.arrow_drop_down,
                                        getItemTAble: (ak) => ak,
                                        onSuffixIcon: () {},
                                        onChanged: (va) =>
                                            controller.updateSelection(
                                          context: "creditnote",
                                          month: va ?? "",
                                        ),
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
                                        selectedItem: controller
                                            .selectedMonth_totalcreditnote
                                            .value,
                                      ),
                                    ),
                                  ],
                                ),
                                gap2,
                                Creditnotecard(
                                  ImagePath: "lib/Sm/asset/yellowcard.png",
                                  TotalAmount:
                                      " ${controller.ModelSalesoverview_totalcreditnotes.value.creditNoteAmount.toString() ?? "0"}",
                                  BorderColor: Color(0xFFE1E774),
                                  onTap: () {
                                    controller
                                        .exportDataGridToExcelTotalCreditNoteAmount();
                                  },
                                  Title: " Credit Note Value ",
                                ),
                                gap1,
                                Divider(
                                  color: AppColors.secondary,
                                  thickness: .5,
                                  height: 20,
                                ),
                                gap2,
                                AppTexts.heading(
                                  " Sales Performance ",
                                  color: AppColors.secondary,
                                ),
                                gap2,
                                Column(
                                  children: [
                                    SingleChildScrollView(
                                      scrollDirection: Axis.horizontal,
                                      child: Row(
                                        children: [
                                          SizedBox(
                                            width: MediaQuery.of(context)
                                                    .size
                                                    .width *
                                                0.35,
                                            child: YearDropdown(
                                              title: "",
                                              onChanged: (va) {
                                                controller.updateSelection(
                                                  context: "salesperformance",
                                                  year: va ?? "2025",
                                                );
                                              },
                                              hintText: "Select Year",
                                              selectedItem: controller
                                                  .selectedYear_totalsalesperformance
                                                  .value,
                                            ),
                                          ),
                                          SizedBox(
                                            width: 15.w,
                                          ),
                                          SizedBox(
                                            width: MediaQuery.of(context)
                                                    .size
                                                    .width *
                                                0.3,
                                            child: CustomDropDownWidget<String>(
                                              title: "",
                                              suffixIconData:
                                                  Icons.arrow_drop_down,
                                              getItemTAble: (ak) => ak,
                                              onSuffixIcon: () {},
                                              onChanged: (va) {
                                                controller.updateSelection(
                                                  context: "salesperformance",
                                                  month: va ?? "",
                                                );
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
                                              selectedItem: controller
                                                  .selectedMonth_totalsalesperformance
                                                  .value,
                                            ),
                                          ),
                                          SizedBox(
                                            width: 15.w,
                                          ),
                                          SizedBox(
                                            width: MediaQuery.of(context)
                                                    .size
                                                    .width *
                                                0.32,
                                            child: Obx(() {
                                              return CustomDropDownWidget<
                                                  ModelsalesoverviewRegion>(
                                                title: "",
                                                hintText: "Region",
                                                suffixIconData:
                                                    Icons.arrow_drop_down,
                                                getItemTAble: (ak) =>
                                                    ak.name ?? "",
                                                onSuffixIcon: () {},
                                                onChanged: (va) {
                                                  controller
                                                      .selectedregion(va!);
                                                },
                                                itemList: controller
                                                    .ModelSalesoverview_region_list
                                                    .value,
                                                selectedItem: controller
                                                    .selected_region.value,
                                              );
                                            }),
                                          ),
                                          SizedBox(width: 10.w),
                                          SizedBox(
                                            width: MediaQuery.of(context)
                                                    .size
                                                    .width *
                                                .48,
                                            child: Obx(() {
                                              return CustomDropDownWidget<
                                                  EmployeeType>(
                                                title: "",
                                                hintText: "Employee Type",
                                                suffixIconData:
                                                    Icons.arrow_drop_down,
                                                getItemTAble: (ak) => ak.name,
                                                onSuffixIcon: () {},
                                                onChanged: (va) {
                                                  controller
                                                      .select_Emptype_salesperformance(
                                                          va);
                                                },
                                                itemList: controller
                                                    .employeeList.value,
                                                selectedItem: controller
                                                    .seleced_Employeetype.value,
                                              );
                                            }),
                                          ),
                                          SizedBox(width: 10.w),
                                          GestureDetector(
                                            onTap: () {
                                              controller
                                                  .exportDataGridToExcel_Salesperformance();
                                            },
                                            child: Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 16,
                                                      vertical: 12),
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                                border: Border.all(
                                                    color: AppColors.secondary
                                                        .withOpacity(.5)),
                                              ),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: const [
                                                  Text(
                                                    "Export",
                                                    style: TextStyle(
                                                      color:
                                                          AppColors.secondary,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                    ),
                                                  ),
                                                  SizedBox(width: 8),
                                                  Icon(
                                                    Icons
                                                        .file_download_outlined,
                                                    color: AppColors.secondary,
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                gap2,
                                controller
                                        .ModelSalesoverview_totalsalesperformance
                                        .value
                                        .isEmpty
                                    ? Center(
                                        child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Text(
                                            'No data available',
                                            style: TextStyle(
                                              fontSize: 16,
                                              color: AppColors.secondary,
                                            ),
                                          ),
                                        ),
                                      )
                                    : Container(
                                        height: 272.h,
                                        width: Get.width,
                                        child: Obx(() => controller
                                                .isloading_salesperfomance.value
                                            ? Center(
                                                child:
                                                    CircularProgressIndicator(
                                                  strokeWidth: 0.7,
                                                  color: AppColors.primary,
                                                ),
                                              )
                                            : SalesPerformance_SfgridView()
                                                .sfgrid_desktop()),
                                      ),
                                gap2,
                                AppTexts.heading(
                                  " Highest and Lowest Selling Product ",
                                  color: AppColors.secondary,
                                ),
                                gap2,
                                Row(
                                  children: [
                                    SizedBox(
                                      width: MediaQuery.of(context).size.width *
                                          .31,
                                      child: YearDropdown(
                                        title: "",
                                        onChanged: (va) =>
                                            controller.updateSelection(
                                          context:
                                              "highestandlowestsellingproduct",
                                          year: va ?? "2025",
                                        ),
                                        hintText: "Select Year",
                                        selectedItem: controller
                                            .selectedYear_highestandlowestsellingproduct
                                            .value,
                                      ),
                                    ),
                                    SizedBox(
                                      width: 15.w,
                                    ),
                                    SizedBox(
                                      width: MediaQuery.of(context).size.width *
                                          .39,
                                      child: CustomDropDownWidget<String>(
                                        title: "",
                                        suffixIconData: Icons.arrow_drop_down,
                                        getItemTAble: (ak) => ak,
                                        onSuffixIcon: () {},
                                        onChanged: (va) =>
                                            controller.updateSelection(
                                          context:
                                              "highestandlowestsellingproduct",
                                          month: va ?? "",
                                        ),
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
                                        selectedItem: controller
                                            .selectedMonth_highestandlowestsellingproduct
                                            .value,
                                      ),
                                    ),
                                    Spacer()
                                  ],
                                ),
                                gap2,
                                Column(
                                  children: [
                                    buildSellingItemContainer(
                                      backgroundColor: Color(0xFFD9FFE3),
                                      textColor: Colors.green,
                                      title: " Highest Selling Item ",
                                      quantity: controller
                                              .ModelSalesoverview_highestandlowestsellingproduct
                                              .value
                                              .highestSellingItem
                                              ?.productTypeName
                                              ?.toString() ??
                                          "Nil",
                                    ),
                                    buildSellingItemContainer(
                                      backgroundColor: Color(0xFFFFECEA),
                                      textColor: Colors.red,
                                      title: " Lowest Selling Item ",
                                      quantity: controller
                                              .ModelSalesoverview_highestandlowestsellingproduct
                                              .value
                                              .lowestSellingItem
                                              ?.productTypeName
                                              ?.toString() ??
                                          "Nil",
                                    ),
                                  ],
                                ),
                                gap2,
                                Divider(
                                  color: AppColors.secondary,
                                  thickness: .5,
                                  height: 20,
                                ),
                                gap2,
                                AppTexts.heading(
                                  " Customer Performance ",
                                  color: AppColors.secondary,
                                ),
                                gap2,
                                Row(
                                  children: [
                                    SizedBox(
                                      width: MediaQuery.of(context).size.width *
                                          .31,
                                      child: YearDropdown(
                                        title: "",
                                        onChanged: (va) {
                                          controller.updateSelection(
                                            context: "customerperformance",
                                            year: va ?? "2025",
                                          );
                                        },
                                        hintText: "Select Year",
                                        selectedItem: controller
                                            .selectedYear_customerperformance
                                            .value,
                                      ),
                                    ),
                                    SizedBox(
                                      width: 15.w,
                                    ),
                                    SizedBox(
                                      width: MediaQuery.of(context).size.width *
                                          .39,
                                      child: CustomDropDownWidget<String>(
                                        title: "",
                                        suffixIconData: Icons.arrow_drop_down,
                                        getItemTAble: (ak) => ak,
                                        onSuffixIcon: () {},
                                        onChanged: (va) =>
                                            controller.updateSelection(
                                          context: "customerperformance",
                                          month: va ?? "",
                                        ),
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
                                        selectedItem: controller
                                            .selectedMonth_customerperfomance
                                            .value,
                                      ),
                                    ),
                                    Spacer()
                                  ],
                                ),
                                gap2,
                                AppTexts.Subheading(
                                  " Most Purchased Customer ",
                                  color: AppColors.green,
                                ),
                                gap2,
                                Obx(() {
                                  return Column(
                                    children: [
                                      buildSellingItemContainer(
                                        backgroundColor: Color(0xFFF5F5F5),
                                        textColor: AppColors.secondary,
                                        title: " Customer Name ",
                                        quantity: " Purchase Qty(TON) ",
                                      ),
                                      controller.ModelSalesoverview_customerperformance
                                                  .value.mostPurchased ==
                                              null
                                          ? Container(
                                              padding: EdgeInsets.all(16),
                                              alignment: Alignment.center,
                                              child: Text(
                                                "No orders found for the selected month and year.",
                                                style: TextStyle(
                                                  color: Colors.grey,
                                                  fontSize: 14,
                                                  fontStyle: FontStyle.italic,
                                                ),
                                              ),
                                            )
                                          : buildSellingItemContainer(
                                              backgroundColor: AppColors.white,
                                              textColor: AppColors.secondary,
                                              title: controller
                                                      .ModelSalesoverview_customerperformance
                                                      .value
                                                      .mostPurchased
                                                      ?.dealerName
                                                      ?.toString() ??
                                                  "",
                                              quantity: controller
                                                      .ModelSalesoverview_customerperformance
                                                      .value
                                                      .mostPurchased
                                                      ?.totalQuantity
                                                      ?.toString() ??
                                                  "",
                                            ),
                                    ],
                                  );
                                }),
                                gap1,
                                Divider(
                                  color: Colors.black,
                                  thickness: .5,
                                  height: 20,
                                ),
                                gap2,
                                AppTexts.Subheading(
                                  " Least Purchased Customer ",
                                  color: AppColors.red,
                                ),
                                gap2,
                                Obx(() {
                                  return Column(
                                    children: [
                                      buildSellingItemContainer(
                                        backgroundColor: Color(0xFFF5F5F5),
                                        textColor: AppColors.secondary,
                                        title: " Customer Name ",
                                        quantity: " Purchase Qty(TON) ",
                                      ),
                                      controller.ModelSalesoverview_customerperformance
                                                  .value.leastPurchased ==
                                              null
                                          ? Container(
                                              padding: EdgeInsets.all(16),
                                              alignment: Alignment.center,
                                              child: Text(
                                                " No orders found for the selected month and year. ",
                                                style: TextStyle(
                                                  color: Colors.grey,
                                                  fontSize: 14,
                                                  fontStyle: FontStyle.italic,
                                                ),
                                              ),
                                            )
                                          : buildSellingItemContainer(
                                              backgroundColor: AppColors.white,
                                              textColor: AppColors.secondary,
                                              title: controller
                                                      .ModelSalesoverview_customerperformance
                                                      .value
                                                      .leastPurchased
                                                      ?.dealerName
                                                      ?.toString() ??
                                                  "",
                                              quantity: controller
                                                      .ModelSalesoverview_customerperformance
                                                      .value
                                                      .leastPurchased
                                                      ?.totalQuantity
                                                      ?.toString() ??
                                                  "",
                                            ),
                                    ],
                                  );
                                }),
                                gap1,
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
