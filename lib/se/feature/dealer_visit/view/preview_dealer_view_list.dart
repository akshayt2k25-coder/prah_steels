import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:prabhusteels/core/utils/common_function.dart';
import 'package:prabhusteels/core/utils/total_sum_sec.dart';
import 'package:prabhusteels/core/widgets/app_texts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/Variables.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/utils/app_formatter.dart';
import 'package:prabhusteels/core/widgets/rowTexts_common.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/Core/widgets/curvedbox_greycolor.dart';
import 'package:prabhusteels/Se/feature/dealer_visit/widget/attachement_widget.dart';
import 'package:prabhusteels/Se/feature/dealer_visit/model/model_previewdealervisit.dart';
import 'package:prabhusteels/Se/feature/influencer_visit/view/preview_influencervisit.dart';
import 'package:prabhusteels/Se/feature/dealer_visit/controller/preview_dealervisit_list_controller.dart';

class PreviewDealerVisitListScreen extends StatelessWidget {
  PreviewDealerVisitListScreen({super.key});
  static const routeName = "/previewDealerVisitListScreen";
  late final _controller = Get.put(PreviewDealerVisitController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            const CusttomCommonAppBAr(appBArName: " Preview "),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSpacings.marginWidth,
                  vertical: AppSpacings.marginHeight,
                ),
                child: Obx(() {
                  final data = _controller.Viewdealervisit.value;
                  final purpose = data.purposeOfVisit?.toLowerCase();
                  debugPrint(" purpose of visit :$purpose");
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _sectionDescription("Overview of the dealer’s profile."),
                      gap2,
                      CommonCurvedContentContainer(
                        backgroundColor: AppColors.primary,
                        children: [
                          rowTextsCommon(
                            "Dealer Name",
                            data.dealerName ?? "",
                            rightTextStyle: GoogleFonts.poppins(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w500,
                              color: AppColors.secondary,
                            ),
                          ),
                          rowTextsCommon(
                            "Dealer Code",
                            data.dealerCode ?? "",
                            rightTextStyle: GoogleFonts.poppins(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w500,
                              color: AppColors.secondary,
                            ),
                          ),
                          rowTextsCommon(
                            "District",
                            data.district ?? "",
                            rightTextStyle: GoogleFonts.poppins(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w500,
                              color: AppColors.secondary,
                            ),
                          ),
                          rowTextsCommon("Area sales officer", data.aso ?? "",
                              rightTextStyle: GoogleFonts.poppins(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w500,
                                color: AppColors.secondary,
                              ),
                              padding: EdgeInsets.zero),
                        ],
                      ),
                      gap2,
                      _sectionDescription("Shows the reason for the visit."),
                      gap2,

                      /// ========== GIFT / MARKETING ==========
                      if (purpose?.toLowerCase() ==
                          "gift/marketing activity") ...[
                        CommonCurvedContentContainer(
                          backgroundColor: AppColors.primary,
                          children: [
                            rowTextsCommon(
                              "Purpose of visit",
                              data.purposeOfVisit ?? "Nil",
                              rightTextStyle: GoogleFonts.poppins(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w500,
                                color: AppColors.secondary,
                              ),
                            ),
                            rowTextsCommon(
                                "Type of item", data.itemType ?? "Nil",
                                rightTextStyle: GoogleFonts.poppins(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.secondary,
                                ),
                                padding: EdgeInsets.zero),
                          ],
                        ),
                        gap2,
                        _sectionDescription(
                            "Attachments, or notes submitted during the visit."),
                        gap2,
                        _attachmentsAndRemarks(
                            context, data.attachments, data.remarks),
                      ],

                      /// ========== STOCK TAKING ==========
                      if (purpose == "stock taking") ...[
                        CommonCurvedContentContainer(
                          backgroundColor: AppColors.primary,
                          children: [
                            rowTextsCommon(
                              "Purpose of visit",
                              data.purposeOfVisit ?? "Nil",
                              rightTextStyle: GoogleFonts.poppins(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w500,
                                color: AppColors.secondary,
                              ),
                              padding: EdgeInsets.zero,
                            ),
                          ],
                        ),
                        gap2,
                        CommonCurvedContentContainer(
                          backgroundColor: AppColors.primary,
                          children: [
                            ...List.generate(data.stockDetails.length, (index) {
                              final stock = data.stockDetails[index];
                              final isLast =
                                  index == data.stockDetails.length - 1;
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  rowTextsCommon(
                                    "Stock",
                                    stock.type ?? "Nil",
                                    rightTextStyle: GoogleFonts.poppins(
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.secondary,
                                    ),
                                  ),
                                  if (stock.brand != null)
                                    rowTextsCommon(
                                      "Other Brand",
                                      stock.brand!,
                                      rightTextStyle: GoogleFonts.poppins(
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.secondary,
                                      ),
                                    ),
                                  rowTextsCommon(
                                    "Quantity",
                                    "${stock.quantity ?? 0} Ton",
                                    rightTextStyle: GoogleFonts.poppins(
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.secondary,
                                    ),
                                    padding: EdgeInsets.zero,
                                  ),
                                  if (!isLast)
                                    Column(
                                      children: [
                                        gap1,
                                        const Divider(
                                          color: AppColors.black,
                                          thickness: 1,
                                          height: 30,
                                        ),
                                      ],
                                    ),
                                ],
                              );
                            }),
                          ],
                        ),
                        gap2,
                        _sectionDescription(
                            "Attachments, or notes submitted during the visit."),
                        gap2,
                        _attachmentsAndRemarks(
                            context, data.attachments, data.remarks),
                      ]

                      /// ========== CASUAL VISIT / ORDER TAKING ==========
                      else if (purpose?.toLowerCase() == "casual visit" ||
                          purpose?.toLowerCase() == "order taking") ...[
                        CommonCurvedContentContainer(
                          backgroundColor: AppColors.primary,
                          children: [
                            rowTextsCommon(
                              "Purpose of visit",
                              data.purposeOfVisit ?? "Nil",
                              rightTextStyle: GoogleFonts.poppins(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w500,
                                color: AppColors.secondary,
                              ),
                            ),
                            if (purpose == "casual visit")
                              rowTextsCommon(
                                "New Order",
                                data.newOrder ?? "Nil",
                                rightTextStyle: GoogleFonts.poppins(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.secondary,
                                ),
                                padding: data.newOrder?.toUpperCase() == "NO"
                                    ? EdgeInsets.zero
                                    : null,
                              ),
                          ],
                        ),
                        if (data.newOrder?.toUpperCase() == "YES" ||
                            purpose?.toLowerCase() == "order taking") ...[
                          _orderDetailsSection(data),
                        ],
                      ]
                    ],
                  );
                }),
              ),
            )
          ],
        ),
      ),
    );
  }

  /// Helper widget for section subtitles
  Widget _sectionDescription(String text) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        SizedBox(
          width: 1.sw / 1.14,
          child: greyContentText(fontSize: 12.sp, text),
        ),
      ],
    );
  }

  Widget _attachmentsAndRemarks(
      BuildContext context, List<String>? attachments, String? remarks) {
    final hasAttachments = attachments != null && attachments.isNotEmpty;
    return CommonCurvedContentContainer(
      backgroundColor: AppColors.primary,
      children: [
        if (hasAttachments) ...[
          AttachmentViewWidget(
            imageList: attachments,
            onTap: (index) {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => FullImageViewPage(
                    images: attachments,
                    initialIndex: index,
                  ),
                ),
              );
            },
          ),
        ],
        rowTextsCommon(
            "Remarks", remarks?.isNotEmpty == true ? remarks! : "Nil",
            rightTextStyle: GoogleFonts.poppins(
              fontSize: 12.sp,
              fontWeight: FontWeight.w500,
              color: AppColors.secondary,
            ),
            padding: EdgeInsets.zero),
      ],
    );
  }

  Widget _orderDetailsSection(var data) {
    final Order? order = data.order;
    if (order == null) {
      return Padding(
        padding: const EdgeInsets.all(8.0),
        child: Text(
          "No order details available.",
          style: TextStyle(fontSize: 14, color: Colors.grey),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        gap2,
        _sectionDescription("Order Information"),
        gap2,

        /// ====================== ORDER BASIC INFO ======================
        CommonCurvedContentContainer(
          backgroundColor: AppColors.primary,
          children: [
            rowTextsCommon("Order Type", order.orderType ?? ""),
            rowTextsCommon("Customer Type", order.customerType ?? ""),
            rowTextsCommon("Customer Name", order.customerName ?? ""),
            rowTextsCommon("Phone", order.customerPhone ?? ""),
            AppTexts.fw4fz4("Address",
                fontSize: 12.sp, color: AppColors.secondary.withOpacity(.7)),
            gap1,
            AppTexts.fw4fz4(order.address ?? "", fontSize: 12.sp),
          ],
        ),
        gap2,

        /// ====================== PAYMENT SECTION ======================
        CommonCurvedContentContainer(
          backgroundColor: AppColors.primary,
          children: [
            rowTextsCommon("Payment Type", order.paymentType ?? ""),
            if (order.paymentType != "Credit")
              AttachmentViewWidget(
                imageList: order.attachment ?? [],
              ),
            gap2,
            if (order.paymentType == "Credit")
              rowTextsCommon(
                "Credit Days",
                order.creditDays?.toString() ?? "",
              ),
            if (Variables.chooseType != "SE")
              rowTextsCommon(
                "Delivery Date",
                formatDate(order.deliveryDate ?? ""),
              ),
            rowTextsCommon(
              "Billing Date",
              formatDate(order.billingDate ?? ""),
              padding: EdgeInsets.zero,
            ),
          ],
        ),
        gap2,
        AppTexts.heading("Product Type and Quantity", fontSize: 16.sp),
        gap2,

        /// ====================== PRODUCT LIST ======================
        if (order.productDetails != null && order.productDetails!.isNotEmpty)
          ...order.productDetails!.map((item) {
            return Column(
              children: [
                CommonCurvedContentContainer(
                  backgroundColor: AppColors.primary,
                  children: [
                    rowTextsCommon("Product Name", item.productName ?? "N/A",
                        padding: EdgeInsets.zero),
                  ],
                ),
                gap2,

                /// ----- DURASHINE SPECIAL FORMAT -----
                ProductUtils.isDurashineOrStructura(item.productCode ?? "")
                    ? Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            if (item.productDetails != null &&
                                item.productDetails!.isNotEmpty)
                              ...item.productDetails!.map((detail) {
                                return CommonCurvedContentContainer(
                                  backgroundColor: AppColors.primary,
                                  children: [
                                    rowTextsCommon(
                                      "Product Type",
                                      detail.typeName ?? "",
                                    ),
                                    rowTextsCommon(
                                      "Pieces",
                                      "${detail.pieces}",
                                    ),
                                    rowTextsCommon(
                                      "Tonnage",
                                      "${detail.tonnage}",
                                    ),
                                    rowTextsCommon(
                                      "Price",
                                      "${detail.rate}",
                                      padding: EdgeInsets.zero,
                                    ),
                                  ],
                                );
                              }),
                          ],
                        ),
                      )

                    /// ----- NORMAL PRODUCT FORMAT -----
                    : Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            rowthreeline("Type", "Quantity", "Price"),
                            ...item.productDetails!
                                .map((detail) => rowthreeline(
                                      detail.typeName ?? "",
                                      "${detail.quantity} Ton",
                                      "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(detail.rate?.toString() ?? "")}",
                                      rightTextStyle: GoogleFonts.poppins(
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w400,
                                        color: AppColors.secondaryThem,
                                      ),
                                    )),
                          ],
                        ),
                      ),

                ProductUtils.isDurashineOrStructura(item.productCode ?? "")
                    ? ProductSummaryPreview(
                        productName: item.productName,
                        totalQuantity: item.totalPieces?.toDouble() ?? 0,
                        totalTonnage: item.totalTonage?.toDouble() ?? 0,
                        totalAmount: order.totalAmount?.toDouble() ?? 0,
                      )
                    : CommonCurvedContentContainer(
                        backgroundColor: AppColors.primary,
                        children: [
                          rowTextsCommon(
                            "Total Quantity",
                            "${AppFormatter.formatNumberFromStringtoDoblewithComas(item.totalQuantity.toString())} Ton",
                          ),
                          rowTextsCommon(
                            "Total Amount",
                            "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(order.totalAmount.toString())}",
                            rightTextStyle: GoogleFonts.poppins(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w500,
                              color: AppColors.secondaryThem,
                            ),
                            padding: EdgeInsets.zero,
                          ),
                        ],
                      ),
              ],
            );
          }),

        gap2,
        AppTexts.fw4fz4("Here are the details of your selected vehicle.",
            fontSize: 12.sp),
        gap2,

        /// ====================== VEHICLE SECTION ======================
        if (order.vehicleCategory?.isNotEmpty == true)
          CommonCurvedContentContainer(
            backgroundColor: AppColors.primary,
            children: [
              rowTextsCommon("Vehicle Category", order.vehicleCategory ?? ""),
              if (order.vehicleNumber?.isNotEmpty == true)
                rowTextsCommon("Vehicle Number", order.vehicleNumber ?? ""),
              if (order.driverName?.isNotEmpty == true)
                rowTextsCommon("Driver Name", order.driverName ?? ""),
              if (order.driverPhone?.isNotEmpty == true)
                rowTextsCommon("Phone", order.driverPhone ?? ""),
            ],
          ),

        gap2,
        AppTexts.heading("Additional Information", fontSize: 16.sp),
        gap2,
        AppTexts.fw4fz4("Instructions", fontSize: 12.sp),
        gap2,
        AppTexts.fw4fz4(order.additionalInfo ?? "", fontSize: 12.sp),
        gap2,
      ],
    );
  }
}
