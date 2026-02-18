import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:prabhusteels/core/utils/total_sum_sec.dart';
import 'package:prabhusteels/core/widgets/app_texts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/utils/app_formatter.dart';
import 'package:prabhusteels/core/widgets/app_button.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/core/utils/common_function.dart';
import 'package:prabhusteels/core/widgets/custom_dropdown.dart';
import 'package:prabhusteels/core/widgets/new_input_card.dart';
import 'package:prabhusteels/core/widgets/rowTexts_common.dart';
import 'package:prabhusteels/core/widgets/dealer_name_search.dart';
import 'package:prabhusteels/Core/widgets/curvedbox_greycolor.dart';
import 'package:prabhusteels/core/utils/durashine_proct_section.dart';
import 'package:prabhusteels/core/utils/product_type_section.dart';
import 'package:prabhusteels/core/utils/tata_wiron_productSec.dart';
import 'package:prabhusteels/Se/feature/dealer_visit/model/competitor_model.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_product.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_creditdays.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_paymentterm.dart';
import 'package:prabhusteels/core/widgets/attachment/custom_attachment_widget.dart';
import 'package:prabhusteels/Se/feature/activity/widget/attachment_view_widget.dart';
import 'package:prabhusteels/Se/feature/influencer_visit/controller/preview_influencervisit_list_controller.dart';

class PreviewInfluencerVisitListOpenScreen extends StatefulWidget {
  PreviewInfluencerVisitListOpenScreen({super.key});
  static const routeName = "/previewInfluencerVisitListOpenScreen";

  @override
  State<PreviewInfluencerVisitListOpenScreen> createState() =>
      _PreviewInfluencerVisitListOpenScreenState();
}

class _PreviewInfluencerVisitListOpenScreenState
    extends State<PreviewInfluencerVisitListOpenScreen> {
  late final _controller = Get.put(PreviewInfluencerVisitListController());

  @override
  Widget build(BuildContext context) {
    final visit = _controller.Viewinfluencervisit.value;
    final bool hasAnyBelowData = hasValue(visit.wonVolume) ||
        hasValue(visit.lostVolume) ||
        (visit.status == "Follow Up" && visit.followUps?.isNotEmpty == true);

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            CusttomCommonAppBAr(
              appBArName: "Preview",
            ),
            Expanded(
                child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: AppSpacings.marginWidth,
                    vertical: AppSpacings.marginHeight),
                child: Obx(() {
                  final visit = _controller.Viewinfluencervisit.value;
                  return _controller.isLoading.value
                      ? Center(
                          child: SpinKitDoubleBounce(
                          color: AppColors.secondaryThem,
                        ))
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width / 1.14,
                                  child: greyContentText(
                                    fontSize: 12.sp,
                                    "Overview of the dealer’s profile.",
                                  ),
                                ),
                              ],
                            ),
                            gap2,
                            CommonCurvedContentContainer(
                              backgroundColor: AppColors.primary,
                              children: [
                                rowTextsCommon("Influence Name",
                                    visit.influencerName.toString() ?? ""),
                                rowTextsCommon(
                                  "Phone",
                                  visit.phone.toString() ?? "",
                                ),
                                rowTextsCommon(
                                    "Place", visit.place.toString() ?? ""),
                                rowTextsCommon(
                                  "Type of Influencer",
                                  visit.influencerType ?? "Nil",
                                ),
                                rowTextsCommon(
                                  "Purpose of Visit",
                                  _controller
                                          .Viewinfluencervisit.value.purpose ??
                                      "Nil",
                                ),
                                rowTextsCommon(
                                  "District",
                                  visit.district?.name.toString() ?? "Nil",
                                ),
                                rowTextsCommon(
                                  "Lead Type",
                                  visit.leadType.toString() ?? "Nil",
                                ),
                                rowTextsCommon(
                                  "Current Running Project",
                                  visit.currentProject.toString() ?? "Nil",
                                ),
                                rowTextsCommon("Upcoming Project",
                                    visit.upcomingProject.toString() ?? "Nil",
                                    padding: EdgeInsets.zero),
                              ],
                            ),
                            gap2,
                            CommonCurvedContentContainer(
                              backgroundColor: AppColors.primary,
                              children: [
                                Text(
                                  "Steel Used",
                                  style: TextStyle(
                                      fontSize: 12.sp,
                                      color:
                                          AppColors.secondary.withOpacity(.7),
                                      fontWeight: FontWeight.w400),
                                ),
                                gap1,
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      visit.steelUsed.join(", ") ?? "Nil",
                                      style: TextStyle(
                                          color: AppColors.secondary,
                                          fontWeight: FontWeight.w500),
                                    ),
                                  ],
                                ),
                                if (visit.otherSteels != null &&
                                    visit.otherSteels!.isNotEmpty)
                                  Padding(
                                    padding: const EdgeInsets.only(top: 4.0),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        gap1,
                                        Text(
                                          "Steel name",
                                          style: TextStyle(
                                              fontSize: 12.sp,
                                              color: AppColors.secondary
                                                  .withOpacity(.7),
                                              fontWeight: FontWeight.w400),
                                        ),
                                        gap1,
                                        Text(
                                          "${visit.otherSteels}",
                                          style: TextStyle(
                                              color: AppColors.secondary,
                                              fontWeight: FontWeight.w500),
                                        ),
                                      ],
                                    ),
                                  ),
                              ],
                            ),
                            gap2,
                            CommonCurvedContentContainer(
                              backgroundColor: AppColors.primary,
                              children: [
                                rowTextsCommon(
                                  "Lead Status",
                                  visit.status.toString() ?? "Nil",
                                ),
                                rowTextsCommon(
                                  "Total Deal Volume",
                                  "$rupee ${visit.totalDealVolume.toString() ?? "Nil"} ",
                                  rightTextStyle: GoogleFonts.poppins(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.secondary,
                                  ),
                                ),
                                if (hasValue(_controller
                                    .Viewinfluencervisit.value.wonVolume))
                                  Column(
                                    children: [
                                      rowTextsCommon(
                                        "Won Volume",
                                        "${visit.wonVolume} Ton",
                                        rightTextStyle: GoogleFonts.poppins(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w500,
                                          color: AppColors.secondary,
                                        ),
                                      ),
                                    ],
                                  ),
                                if (hasValue(_controller
                                    .Viewinfluencervisit.value.lostVolume))
                                  Column(
                                    children: [
                                      rowTextsCommon(
                                        "Lost Volume",
                                        "${visit.lostVolume} Ton",
                                        rightTextStyle: GoogleFonts.poppins(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w500,
                                          color: AppColors.secondary,
                                        ),
                                        padding: EdgeInsets.zero,
                                      ),
                                    ],
                                  ),
                                if (visit.status?.toLowerCase() ==
                                        "follow up" &&
                                    visit.followUps != null &&
                                    visit.followUps!.isNotEmpty) ...[
                                  rowTextsCommon(
                                    "New Follow Up Date",
                                    formatDate(_controller.Viewinfluencervisit
                                        .value.followUps!.last.followUpDate),
                                  ),
                                  rowTextsCommon(
                                      "Reason for Change",
                                      visit.followUps!.last.followUpReason ??
                                          "Nil",
                                      padding: EdgeInsets.zero),
                                ]
                              ],
                            ),
                            gap2,
                            if (visit.status?.toLowerCase() == "follow up") ...[
                              CommonCurvedContentContainer(
                                backgroundColor: AppColors.primary,
                                children: [
                                  SizedBox(
                                    height: 5.h,
                                  ),
                                  rowTextsCommon(
                                    "New follow-up date",
                                    "${_controller.FollowupdateController.value.text.toString() ?? "Nil"}",
                                    rightTextStyle: GoogleFonts.poppins(
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w400,
                                      color: AppColors.secondaryThem,
                                    ),
                                  ),
                                  rowTextsCommon(
                                    "Reason For Change",
                                    _controller.ReasonforchangeController.value
                                            ?.text
                                            .toString() ??
                                        "Nil",
                                  ),
                                ],
                              ),
                              gap,
                            ],
                            if (_controller.leadstatus.value?.toLowerCase() ==
                                "won") ...[
                              CommonCurvedContentContainer(
                                backgroundColor: AppColors.primary,
                                children: [
                                  rowTextsCommon(
                                    "Dealer name",
                                   _controller.delearModel?.dealerName
                                            .toString() ??
                                        "Nil",
                                  ),
                                  rowTextsCommon(
                                    "Dealer Code",
                                    _controller.delearModel?.dealerCode
                                            .toString() ??
                                        "Nil",
                                  ),
                                  rowTextsCommon(
                                    "Payment terms",
                                    _controller.paymentterm.value?.paymentTermsName ?? "Nil",
                                    padding: visit.order?.paymentTerms?.name ==
                                            "Credit"
                                        ? null
                                        : EdgeInsets.zero,
                                  ),
                                  if (visit.order?.paymentTerms?.name !=
                                      "Credit") ...[
                                    Obx(() {
                                      return AttachmentViewWidget(
                                        imageList: _controller
                                                .Viewinfluencervisit
                                                .value
                                                .attachment ??
                                            [],
                                      );
                                    }),
                                  ],
                                  if (visit.order?.paymentTerms?.name ==
                                      "Credit") ...[
                                    gap2,
                                    rowTextsCommon(
                                      "Credit Days",
                                      visit.order?.creditdays.toString() ??
                                          "" ??
                                          "",
                                      padding: EdgeInsets.zero,
                                    ),
                                  ],
                                ],
                              ),
                              gap2,
                              if (_controller.OrderItemList.value != null &&
                                  _controller.OrderItemList.value.isNotEmpty ==
                                      true)
                                ..._controller.OrderItemList.value
                                    .map((orderItem) {
                                  return Column(
                                    children: [
                                      CommonCurvedContentContainer(
                                          backgroundColor: AppColors.primary,
                                          children: [
                                            rowTextsCommon("Product Name",
                                                orderItem.name ?? "N/A",
                                                padding: EdgeInsets.zero),
                                          ]),
                                      gap2,
                                      if (ProductUtils.isDurashineOrStructura(
                                          orderItem.productCode ?? "")) ...[
                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Column(
                                            children: [
                                              if (orderItem.productDetails !=
                                                      null &&
                                                  orderItem.productDetails!
                                                      .isNotEmpty)
                                                ...orderItem.productDetails!
                                                    .map((detail) {
                                                  return DurashineProductDetailCard(
                                                    productType:
                                                        detail.typeName ?? "",
                                                    productCode:
                                                        orderItem.productCode ??
                                                            "",
                                                    pieces: detail.pieces ?? 0,
                                                    tonnage:
                                                        detail.tonnage ?? 0,
                                                    price: detail.rate ?? 0,
                                                    rupee: rupee,
                                                  );
                                                  ;
                                                })
                                            ],
                                          ),
                                        )
                                      ] else
                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Column(
                                            children: [
                                              rowthreeline(
                                                  "Type", "Quantity", "Price"),
                                              if (orderItem.productDetails !=
                                                      null &&
                                                  orderItem.productDetails!
                                                      .isNotEmpty)
                                                ...orderItem.productDetails!
                                                    .map((detail) {
                                                  return rowthreeline(
                                                    "${detail.typeName}",
                                                    "${detail.quantity} Ton",
                                                    "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(detail.rate?.toString() ?? "")}",
                                                    leftTextStyle:
                                                        GoogleFonts.poppins(
                                                            fontSize: 14.sp,
                                                            fontWeight:
                                                                FontWeight.w400,
                                                            color: AppColors
                                                                .secondary),
                                                    centerTextStyle:
                                                        GoogleFonts.poppins(
                                                            fontSize: 14.sp,
                                                            fontWeight:
                                                                FontWeight.w400,
                                                            color: AppColors
                                                                .secondary),
                                                    rightTextStyle:
                                                        GoogleFonts.poppins(
                                                      fontSize: 14.sp,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      color: AppColors
                                                          .secondaryThem,
                                                    ),
                                                  );
                                                }),
                                            ],
                                          ),
                                        ),
                                      ProductUtils.isDurashineOrStructura(
                                              orderItem.productCode ?? "")
                                          ? ProductSummaryPreview(
                                              productName:
                                                  orderItem.productCode,
                                              totalPieces: orderItem
                                                      .totalQuantity
                                                      ?.toDouble() ??
                                                  0,
                                              totalTonnage: orderItem
                                                      .totalTonnage
                                                      ?.toDouble() ??
                                                  0,
                                              totalAmount: _controller.model
                                                      ?.orderDetails.totalAmount
                                                      ?.toDouble() ??
                                                  0,
                                            )
                                          : CommonCurvedContentContainer(
                                              backgroundColor:
                                                  AppColors.primary,
                                              children: [
                                                rowTextsCommon(
                                                  "Total Quantity",
                                                  "${AppFormatter.formatNumberFromStringtoDoblewithComas(orderItem.totalQuantity.toString() ?? "0.00")} Ton",
                                                  rightTextStyle:
                                                      GoogleFonts.poppins(
                                                          fontSize: 14.sp,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          color: AppColors
                                                              .secondary),
                                                ),
                                                rowTextsCommon("Total Amount",
                                                    "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(_controller.totalAmount.toString() ?? "")}",
                                                    rightTextStyle:
                                                        GoogleFonts.poppins(
                                                      fontSize: 16.sp,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      color: AppColors
                                                          .secondaryThem,
                                                    ),
                                                    padding: EdgeInsets.zero),
                                              ],
                                            ),
                                    ],
                                  );
                                }),
                              gap2,
                            ],
                            if (_controller.leadstatus.value?.toLowerCase() ==
                                "lost") ...[
                              CommonCurvedContentContainer(
                                backgroundColor: AppColors.primary,
                                children: [
                                  SizedBox(
                                    height: 5.h,
                                  ),
                                  rowTextsCommon(
                                    "Lost Deal Volume",
                                    "${_controller.lostvolume.text.toString() ?? "Nil"} Ton",
                                    rightTextStyle: GoogleFonts.poppins(
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w400,
                                      color: AppColors.secondaryThem,
                                    ),
                                  ),
                                  rowTextsCommon(
                                    "Lost To competitor",
                                    _controller.selectedCompetitor.value?.name
                                            .toString() ??
                                        "Nil",
                                  ),
                                  if (visit.otherCompetitor != null &&
                                      visit.otherCompetitor!.isNotEmpty)
                                    rowTextsCommon(
                                      "Other Competitor",
                                      _controller.othercompetitor.value.text
                                          .toString(),
                                    ),
                                  AppTexts.fw4fz4("Reason for lost",
                                      fontSize: 12.sp,
                                      color:
                                          AppColors.secondary.withOpacity(.7)),
                                  gap1,
                                  AppTexts.fw4fz4(
                                      _controller.lostreason.value.text
                                              .toString() ??
                                          "Nil",
                                      fontWeight: FontWeight.w400,
                                      fontSize: 12.sp),
                                ],
                              ),
                              gap,
                            ],
                            Obx(() {
                              return AppButton(
                                border: _controller.isBusy.value,
                                text: "Submit",
                                busy: _controller.isBusy.value,
                                backgroundColor: AppColors.secondaryThem,
                                onPressed: () {
                                  _controller.validateAndContinue();
                                  ;
                                },
                              );
                            }),
                            gap2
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

String formatDate(String? inputDate) {
  if (inputDate == null) return "Nil";
  try {
    final parsedDate = DateTime.parse(inputDate);
    return "${parsedDate.day.toString().padLeft(2, '0')}/${parsedDate.month.toString().padLeft(2, '0')}/${parsedDate.year}";
  } catch (e) {
    return inputDate;
  }
}

bool hasValue(num? value) {
  return value != null && value != 0;
}
