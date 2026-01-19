import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/utils/app_formatter.dart';
import 'package:prabhusteels/core/utils/common_function.dart';
import 'package:prabhusteels/core/utils/product_type_section.dart';
import 'package:prabhusteels/core/utils/total_sum_sec.dart';
import 'package:prabhusteels/core/widgets/app_button.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/core/widgets/rowTexts_common.dart';
import 'package:prabhusteels/core/widgets/custom_borderArrowText.dart';
import 'package:prabhusteels/core/widgets/curvedbox_greycolor.dart';
import 'package:prabhusteels/Se/feature/all_lead/view/basic_infomation.dart';
import 'package:prabhusteels/Se/feature/activity/widget/attachment_view_widget.dart';
import 'package:prabhusteels/Se/feature/all_lead/controller/won_lead_detailed_preview_controller.dart';

class WonleaddetailedpreviewScreen extends StatefulWidget {
  const WonleaddetailedpreviewScreen({super.key});
  static const routeName = "/wonDetailedPreviewScreen";

  @override
  State<WonleaddetailedpreviewScreen> createState() =>
      _WonleaddetailedpreviewScreenState();
}

class _WonleaddetailedpreviewScreenState
    extends State<WonleaddetailedpreviewScreen> {
  final _controller = Get.find<WonLeadDetailedPreviewController>();
  Widget showIfValid(String? value, Widget child) {
    if (value == null ||
        value.isEmpty ||
        value == "No Data" ||
        value == "Nill") {
      return SizedBox.shrink();
    }
    return child;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Obx(
          () => Column(
            children: [
              CusttomCommonAppBAr(
                appBArName: "Preview",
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
                          (DateTime.now()).toString() ?? '',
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
                      gap2,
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
                                    "data": _controller.leadUpdate.value,
                                  },
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                      gap2,
                      const Divider(),
                      10.verticalSpace,
                      AppTexts.Subheading("Follow-Up Information"),
                      gap2,
                      CommonCurvedContentContainer(
                        backgroundColor: AppColors.primary,
                        children: [
                          rowTextsCommon(
                            "Type of visit",
                            _controller.leadUpdate.value.typeOfVisit ??
                                "No Data",
                          ),
                          rowTextsCommon(
                            "Construction Type",
                            _controller.leadUpdate.value.constructionType ??
                                "No Data",
                          ),
                          if ((_controller
                                      .leadUpdate.value.constructiontypename ??
                                  "")
                              .isNotEmpty)
                            rowTextsCommon(
                              "Other Construction Type",
                              _controller
                                  .leadUpdate.value.constructiontypename!,
                            ),
                          rowTextsCommon(
                            "Stage of construction",
                            _controller.leadUpdate.value.stageOfConstruction ??
                                "No Data",
                          ),
                          rowTextsCommon(
                            "Lead score",
                            _controller.leadUpdate.value.leadScore ?? "No Data",
                          ),
                          rowTextsCommon(
                            "Source",
                            _controller.leadUpdate.value.leadSource ??
                                "No Data",
                          ),
                          if ((_controller.leadUpdate.value.leadSource ?? "") !=
                                  "Own" &&
                              (_controller.leadUpdate.value.leadSource ?? "") !=
                                  "Dealer")
                            rowTextsCommon(
                              "Source Name",
                              _controller.leadUpdate.value.sourceName ??
                                  "No Data",
                            ),
                          if (_controller.leadUpdate.value.leadSource ==
                              "Dealer")
                            rowTextsCommon(
                              "Dealer Name ",
                              _controller.leadUpdate.value.dealerName ??
                                  "No Data",
                            ),
                          rowTextsCommon(
                            "Balance Deal Volume",
                            "${AppFormatter.formatNumberFromStringtoDoblewithComas((_controller.leadUpdate.value.totalQuantity ?? 0).toString())} Ton",
                            rightTextStyle: GoogleFonts.poppins(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w600,
                              color: AppColors.secondary,
                            ),
                          ),
                          //  Column(
                          //   children: [
                          //     ...[
                          //       _controller.viewlead.value.wonVolume !=
                          //                   null &&
                          //               _controller
                          //                       .viewlead.value.wonVolume! >
                          //                   0
                          //           ? rowTextsCommon(
                          //               "Won Volume",
                          //               "${AppFormatter.formatNumberFromStringtoDoblewithComas(
                          //                 _controller.viewlead.value.wonVolume
                          //                     .toString(),
                          //               )} Ton",
                          //               rightTextStyle: GoogleFonts.poppins(
                          //                 fontSize: 12.sp,
                          //                 fontWeight: FontWeight.w600,
                          //                 color: AppColors.secondary,
                          //               ),
                          //             )
                          //           : const SizedBox.shrink(),
                          //       _controller.leadUpdate.value.lostV != null &&
                          //               _controller.leadUpdate.value.lostV! > 0
                          //           ? rowTextsCommon(
                          //               "Lost Volume",
                          //               "${AppFormatter.formatNumberFromStringtoDoblewithComas(
                          //                 _controller.leadUpdate.value.lostV
                          //                     .toString(),
                          //               )} Ton",
                          //               rightTextStyle: GoogleFonts.poppins(
                          //                 fontSize: 12.sp,
                          //                 fontWeight: FontWeight.w600,
                          //                 color: AppColors.secondary,
                          //               ),
                          //             )
                          //           : const SizedBox.shrink(),
                          //       if (_controller.leadUpdate != 0) ...[
                          //         rowTextsCommon(
                          //           "Balance Deal volume",
                          //           "${AppFormatter.formatNumberFromStringtoDoblewithComas("${_controller.BalanceVolume.value.toString()}")} Ton",
                          //           rightTextStyle: GoogleFonts.poppins(
                          //             fontSize: 12.sp,
                          //             fontWeight: FontWeight.w600,
                          //             color: AppColors.secondary,
                          //           ),
                          //           padding: EdgeInsets.zero,
                          //         ),
                          //       ],
                          //     ],
                          //   ],
                          // )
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
                            _controller.leadUpdate.value.dealerName != null
                                ? "D00${_controller.leadUpdate.value.dealerid}"
                                : "No Data",
                          ),
                          rowTextsCommon(
                            "Dealer Name",
                            _controller.leadUpdate.value.dealerName ??
                                "No Data",
                          ),
                          rowTextsCommon(
                            "Payment Type",
                            _controller.leadUpdate.value.paymentType ??
                                "No Data",
                          ),
                          if ((_controller.leadUpdate.value.paymentType
                                      ?.toLowerCase() ??
                                  "") ==
                              "credit")
                            rowTextsCommon(
                              "Credit Days",
                              _controller.leadUpdate.value.paymentDays ??
                                  "No Data",
                              padding: EdgeInsets.zero,
                            ),
                          if (_controller.leadUpdate.value.paymentType !=
                              "Credit") ...[
                            AttachmentViewWidget(
                                imageList:
                                    _controller.leadUpdate.value.attachment ??
                                        []),
                          ],
                        ],
                      ),
                      gap2,

                      /// ------------------ ORDER DETAILS ------------------
                      Builder(
                        builder: (context) {
                          final orderDetails =
                              _controller.leadUpdate.value.orderDetails;
                          if (orderDetails == null) {
                            return Text(
                              "No order details available",
                              style: GoogleFonts.poppins(
                                fontSize: 14.sp,
                                color: AppColors.secondary.withOpacity(.7),
                              ),
                            );
                          }
                          final orderItems = orderDetails.orderItems ?? [];
                          if (orderItems.isEmpty) {
                            return Text(
                              "No products added in this order",
                              style: GoogleFonts.poppins(
                                fontSize: 14.sp,
                                color: AppColors.secondary.withOpacity(.7),
                              ),
                            );
                          }
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ...orderItems.map((item) {
                                // Decide layout based on productCode
                                final isDurashineOrStructura =
                                    ProductUtils.isDurashineOrStructura(
                                  item.productCode ?? "",
                                );
                                if (isDurashineOrStructura) {
                                  /// 🟦 DURASHINE / STRUCTURA LAYOUT
                                  return Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      CommonCurvedContentContainer(
                                        backgroundColor: AppColors.primary,
                                        children: [
                                          rowTextsCommon(
                                            "Product name",
                                            item.name ?? "",
                                            padding: EdgeInsets.zero,
                                          ),
                                        ],
                                      ),
                                      gap1,
                                      if (item.productDetails != null &&
                                          item.productDetails!.isNotEmpty)
                                        ...item.productDetails!.map((detail) {
                                          return Column(
                                            children: [
                                              DurashineProductDetailCard(
                                                productType:
                                                    detail.typeName ?? "",
                                                productCode:
                                                    item.productCode ?? "",
                                                pieces: detail.pieces ?? 0,
                                                tonnage: detail.tonnage ?? 0,
                                                price: detail.rate ?? 0,
                                                rupee: rupee,
                                              ),
                                              gap2,
                                            ],
                                          );
                                        }).toList(),

                                      /// If you still want summary widget:
                                      ProductSummaryPreview(
                                        productName: item.productCode,
                                        totalPieces: (item.totalQuantity ?? 0)
                                            .toDouble(),
                                        totalTonnage:
                                            (item.productDetails?.fold<num>(
                                                      0,
                                                      (p, e) =>
                                                          p + (e.tonnage ?? 0),
                                                    ) ??
                                                    0)
                                                .toDouble(),
                                        totalAmount: orderDetails.totalAmount
                                                ?.toDouble() ??
                                            0,
                                      )
                                    ],
                                  );
                                } else {
                                  return Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      CommonCurvedContentContainer(
                                        backgroundColor: AppColors.primary,
                                        children: [
                                          rowTextsCommon(
                                            "Product Name",
                                            item.name ?? "",
                                            padding: EdgeInsets.zero,
                                          ),
                                        ],
                                      ),
                                      gap2,
                                      rowthreeline(
                                        "Type",
                                        "Quantity",
                                        "Price",
                                      ),
                                      if (item.productDetails != null &&
                                          item.productDetails!.isNotEmpty)
                                        ...item.productDetails!.map((detail) {
                                          return rowthreeline(
                                            detail.typeName ?? "No type",
                                            "${detail.quantity ?? 0} Ton",
                                            "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(detail.rate?.toString() ?? "0.00")}",
                                            leftTextStyle: GoogleFonts.poppins(
                                              fontSize: 14.sp,
                                              fontWeight: FontWeight.w400,
                                              color: AppColors.secondary,
                                            ),
                                            centerTextStyle:
                                                GoogleFonts.poppins(
                                              fontSize: 14.sp,
                                              fontWeight: FontWeight.w400,
                                              color: AppColors.secondary,
                                            ),
                                            rightTextStyle: GoogleFonts.poppins(
                                              fontSize: 14.sp,
                                              fontWeight: FontWeight.w400,
                                              color: AppColors.secondaryThem,
                                            ),
                                            padding: EdgeInsets.only(
                                              bottom: 20.h,
                                            ),
                                          );
                                        }).toList(),
                                      CommonCurvedContentContainer(
                                        backgroundColor: AppColors.primary,
                                        children: [
                                          rowTextsCommon(
                                            "Total Quantity",
                                            "${AppFormatter.formatNumberFromStringtoDoblewithComas(item.totalQuantity?.toString() ?? "0.00")} Ton",
                                          ),
                                          rowTextsCommon(
                                            "Total Amount",
                                            "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(orderDetails.totalAmount?.toString() ?? "0.00")}",
                                            padding: EdgeInsets.zero,
                                          ),
                                        ],
                                      ),
                                      gap2,
                                    ],
                                  );
                                }
                              }).toList(),
                            ],
                          );
                        },
                      ),
                      gap1,
                      AppButton(
                        busy: _controller.isBusy.value,
                        text: "Submit",
                        backgroundColor: AppColors.secondaryThem,
                        onPressed: () {
                          _controller.submit();
                        },
                      ),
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
