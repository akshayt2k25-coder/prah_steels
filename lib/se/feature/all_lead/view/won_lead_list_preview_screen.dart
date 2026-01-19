import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/utils/app_formatter.dart';
import 'package:prabhusteels/core/utils/common_function.dart';
import 'package:prabhusteels/core/utils/total_sum_sec.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/core/widgets/rowTexts_common.dart';
import 'package:prabhusteels/core/widgets/custom_borderArrowText.dart';
import 'package:prabhusteels/core/widgets/curvedbox_greycolor.dart';
import 'package:prabhusteels/Se/feature/all_lead/view/basic_infomation.dart';
import 'package:prabhusteels/Se/feature/activity/widget/attachment_view_widget.dart';
import 'package:prabhusteels/Se/feature/all_lead/controller/won_lead_list_preview_controller.dart';

class WonLeadListPreviewScreen extends StatefulWidget {
  const WonLeadListPreviewScreen({super.key});
  static const routeName = "/wonleadlistpreviewscreen";
  @override
  State<WonLeadListPreviewScreen> createState() => _WonLeadListPreviewScreenState();
}

class _WonLeadListPreviewScreenState extends State<WonLeadListPreviewScreen> {
  final _wonController = Get.find<WonLeadListPreviewController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Obx(
          () => Column(
            children: [
              CusttomCommonAppBAr(
                appBArName: _wonController.customerName.value,
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSpacings.marginWidth,
                    vertical: AppSpacings.marginHeight,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      rowTextsCommon(
                        padding: EdgeInsets.only(bottom: 10.h),
                        "Status",
                        "Date",
                      ),
                      rowTextsCommon(
                        "Won",
                        AppFormatter.convertDate(
                          _wonController.viewLead.value.updatedAt?.toString() ??
                              "",
                          2026,
                        ),
                        leftTextStyle: GoogleFonts.poppins(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w700,
                          color: AppColors.secondary.withOpacity(.7),
                        ),
                        rightTextStyle: GoogleFonts.poppins(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w700,
                          color: AppColors.secondary.withOpacity(.7),
                        ),
                      ),
                      gap1,
                      Row(
                        children: [
                          Expanded(
                            child: BorderedTextArrowButton(
                              color: AppColors.lightred,
                              heading: "Basic information",
                              onTAp: () {
                                Get.toNamed(
                                  BasicInfomationScreen.routeName,
                                  arguments: {
                                    "passed": true,
                                    "data": _wonController.viewLead.value
                                  },
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                      gap2,
                      Divider(),
                      10.verticalSpace,
                      AppTexts.Subheading("Follow-Up Information"),
                      gap2,
                      CommonCurvedContentContainer(
                        backgroundColor: AppColors.primary,
                        children: [
                          rowTextsCommon(
                            "Type of visit",
                            _wonController.viewLead.value.typeOfVisit ??
                                "No Data",
                          ),
                          rowTextsCommon(
                            "Construction Type",
                            _wonController.viewLead.value.constructionType ??
                                "No Data",
                          ),
                          if ((_wonController
                                      .viewLead.value.constructiontypename ??
                                  "")
                              .isNotEmpty)
                            rowTextsCommon(
                              "Other Construction Type",
                              _wonController
                                  .viewLead.value.constructiontypename!,
                            ),
                          rowTextsCommon(
                            "Stage of construction",
                            _wonController.viewLead.value.stageOfConstruction ??
                                "No Data",
                          ),
                          rowTextsCommon(
                            "Lead score",
                            _wonController.viewLead.value.leadScore ??
                                "No Data",
                          ),
                          rowTextsCommon(
                            "Source",
                            _wonController.viewLead.value.leadSource ??
                                "No Data",
                          ),
                          if ((_wonController.viewLead.value.leadSource ??
                                      "") !=
                                  "Own" &&
                              (_wonController.viewLead.value.leadSource ??
                                      "") !=
                                  "Dealer")
                            rowTextsCommon(
                              "Source Name",
                              _wonController.viewLead.value.sourceName ??
                                  "No Data",
                            ),
                          if ((_wonController.viewLead.value.leadSource ==
                              "Dealer"))
                            rowTextsCommon(
                              "Dealer Name ",
                              _wonController.viewLead.value.dealers?.name ??
                                  "No Data",
                            ),
                          rowTextsCommon(
                            "Total Deal Volume",
                            "${AppFormatter.formatNumberFromStringtoDoblewithComas((_wonController.viewLead.value.totalDealVolume ?? 0).toString())} Ton",
                          ),
                          if ((_wonController.viewLead.value.wonVolume ?? 0) >
                              0)
                            rowTextsCommon(
                              "Won Volume",
                              "${AppFormatter.formatNumberFromStringtoDoblewithComas((_wonController.viewLead.value.wonVolume ?? 0).toString())} Ton",
                            ),
                          if ((_wonController.viewLead.value.lostV ?? 0) > 0)
                            rowTextsCommon(
                              "Lost Volume",
                              "${AppFormatter.formatNumberFromStringtoDoblewithComas((_wonController.viewLead.value.lostV ?? 0).toString())} Ton",
                            ),
                          if (_wonController.currentDealVolume.value > 0)
                            rowTextsCommon(
                              "Balance Deal Volume",
                              "${AppFormatter.formatNumberFromStringtoDoblewithComas(_wonController.currentDealVolume.value.toString())} Ton",
                                 padding: EdgeInsets.zero,
                            ),
                        ],
                      ),
                      gap2,
                      AppTexts.heading("Order Information", fontSize: 16.sp),
                      gap2,
                      CommonCurvedContentContainer(
                        backgroundColor: AppColors.primary,
                        children: [
                          rowTextsCommon(
                            "Dealer Code",
                            _wonController.viewLead.value.dealers?.id != null
                                ? "D00${_wonController.viewLead.value.dealers?.id}"
                                : "No Data",
                          ),
                          rowTextsCommon(
                            "Dealer Name",
                            _wonController.viewLead.value.dealers?.name ??
                                "No Data",
                          ),
                          rowTextsCommon(
                            "Payment Type",
                            _wonController.viewLead.value.paymentTerms?.name ??
                                "No Data",
                          ),
                          if (_wonController.viewLead.value.paymentTerms?.id !=
                              2) ...[
                            AttachmentViewWidget(
                              imageList:
                                  _wonController.viewLead.value.attachment ??
                                      [],
                            ),
                          ],
                          if ((_wonController.viewLead.value.paymentTerms?.id ??
                                  "") ==
                              2)
                            rowTextsCommon(
                              "Credit Days",
                              _wonController
                                      .viewLead.value.order?[0].creditdays ??
                                  "No Data",
                              padding: EdgeInsets.zero,
                            ),
                        ],
                      ),
                      gap2,
                      AppTexts.heading(
                        "Product Type and Quantity",
                        fontSize: 16.sp,
                      ),
                      gap2,
                      if (_wonController.viewLead.value.order != null)
                        ..._wonController.viewLead.value.order!.map((order) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (order.orderItems != null)
                                ...order.orderItems!.map((item) {
                                  Widget
                                      content; // <-- We'll assign based on condition

                                  if (ProductUtils.isDurashineOrStructura(
                                      item.productCode ?? "")) {
                                    // 🟦 Durashine layout
                                    content = Column(
                                      children: [
                                        CommonCurvedContentContainer(
                                          backgroundColor: AppColors.primary,
                                          children: [
                                            rowTextsCommon("Product Name",
                                                item.productName ?? "",
                                                padding: EdgeInsets.zero),
                                          ],
                                        ),
                                        gap1,
                                        if (item.productDetails != null &&
                                            item.productDetails!.isNotEmpty)
                                          ...item.productDetails!.map((detail) {
                                            return Column(
                                              children: [
                                                CommonCurvedContentContainer(
                                                  backgroundColor:
                                                      AppColors.primary,
                                                  children: [
                                                    rowTextsCommon(
                                                      "Product Type",
                                                      "${detail.typeName}",
                                                    ),
                                                    rowTextsCommon(
                                                      "Pieces",
                                                      "${detail.pieces} Pieces",
                                                    ),
                                                    rowTextsCommon(
                                                      "Tonnage",
                                                      "${detail.tonnage} Ton",
                                                    ),
                                                    rowTextsCommon(
                                                      "Price",
                                                      "₹ ${detail.rate}",
                                                      padding: EdgeInsets.zero,
                                                    ),
                                                  ],
                                                ),
                                                gap2,
                                              ],
                                            );
                                          }),
                                        ProductSummaryPreview(
                                          productName: item.productName,
                                          totalPieces: order
                                                  .orderItems![0].totalPieces
                                                  ?.toDouble() ??
                                              0,
                                          totalTonnage: order
                                                  .orderItems![0].totalTon
                                                  ?.toDouble() ??
                                              0,
                                          totalAmount:
                                              order.totalAmount?.toDouble() ??
                                                  0,
                                        )
                                      ],
                                    );
                                  } else {
                                    // 🟥 TATA TISCON layout
                                    content = Column(
                                      children: [
                                        CommonCurvedContentContainer(
                                          backgroundColor: AppColors.primary,
                                          children: [
                                            rowTextsCommon("Product Name",
                                                item.productName ?? "",
                                                padding: EdgeInsets.zero),
                                          ],
                                        ),
                                        gap2,
                                        rowthreeline(
                                            "Type", "Quantity", "Price"),
                                        if (item.productDetails != null &&
                                            item.productDetails!.isNotEmpty)
                                          ...item.productDetails!.map((detail) {
                                            return rowthreeline(
                                              detail.typeName ?? "No type",
                                              "${detail.quantity ?? 0} Ton",
                                              "₹ ${AppFormatter.formatNumberFromStringtoDoblewithComas(detail.rate?.toString() ?? "0.00")}",
                                              leftTextStyle:
                                                  GoogleFonts.poppins(
                                                      fontSize: 14.sp,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      color:
                                                          AppColors.secondary),
                                              centerTextStyle:
                                                  GoogleFonts.poppins(
                                                      fontSize: 14.sp,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      color:
                                                          AppColors.secondary),
                                              rightTextStyle:
                                                  GoogleFonts.poppins(
                                                      fontSize: 14.sp,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      color: AppColors
                                                          .secondaryThem),
                                              padding:
                                                  EdgeInsets.only(bottom: 20.h),
                                            );
                                          }),
                                        CommonCurvedContentContainer(
                                          backgroundColor: AppColors.primary,
                                          children: [
                                            rowTextsCommon(
                                              "Total Quantity",
                                              "${AppFormatter.formatNumberFromStringtoDoblewithComas(item.totalQuantity?.toString() ?? "0.00")} Ton",
                                            ),
                                            rowTextsCommon(
                                              "Total Amount",
                                              "₹ ${AppFormatter.formatNumberFromStringtoDoblewithComas(order.totalAmount?.toString() ?? "0.00")}",
                                              padding: EdgeInsets.zero,
                                            ),
                                          ],
                                        ),
                                      ],
                                    );
                                  }
                                  return content;
                                }),
                            ],
                          );
                        }),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
