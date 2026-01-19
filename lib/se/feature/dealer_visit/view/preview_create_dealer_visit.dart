import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:prabhusteels/core/utils/common_function.dart';
import 'package:prabhusteels/core/utils/product_type_section.dart';
import 'package:prabhusteels/core/utils/total_sum_sec.dart';
import 'package:prabhusteels/core/widgets/app_texts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/Variables.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/utils/app_formatter.dart';
import 'package:prabhusteels/core/widgets/app_button.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/core/widgets/rowTexts_common.dart';
import 'package:prabhusteels/Core/widgets/curvedbox_greycolor.dart';
import 'package:prabhusteels/Se/feature/dealer_visit/widget/attachement_widget.dart';
import 'package:prabhusteels/Se/feature/dealer_visit/controller/preview_controller.dart';
import 'package:prabhusteels/Se/feature/influencer_visit/view/preview_influencervisit_list.dart';

class PreviewDealerCreateScreen extends StatelessWidget {
  PreviewDealerCreateScreen({super.key});
  static const routeName = "/previewDealerCreateScreen";
  late final _controller = Get.put(DealervisitPreviewController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            const CusttomCommonAppBAr(appBArName: "Previews"),
            Expanded(
                child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: AppSpacings.marginWidth,
                    vertical: AppSpacings.marginHeight),
                child: Obx(() {
                  if (_controller.selectedOption.value ==
                      "Gift/Marketing Activity") {
                    return giftScreen(context);
                  } else if (_controller.selectedOption.value ==
                      "Stock Taking") {
                    return stockTaking(context);
                  } else if (_controller.selectedOption.value ==
                          "Order Taking" ||
                      _controller.selectedOption.value == "Casual Visit") {
                    return orderTakingScreen(context);
                  } else {
                    return SizedBox();
                  }
                }),
              ),
            ))
          ],
        ),
      ),
    );
  }

  Widget giftScreen(BuildContext context) {
    return Obx(() {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(
                width: MediaQuery.of(context).size.width / 1.14,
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
              rowTextsCommon(
                "Dealer Name",
                _controller.giftModel.value.dealerName.toString(),
                rightTextStyle: GoogleFonts.poppins(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColors.secondary,
                ),
              ),
              rowTextsCommon(
                "Dealer Code",
                _controller.giftModel.value.dealerCode.toString(),
                rightTextStyle: GoogleFonts.poppins(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColors.secondary,
                ),
              ),
              rowTextsCommon(
                "District",
                _controller.giftModel.value.districtName.toString(),
                rightTextStyle: GoogleFonts.poppins(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColors.secondary,
                ),
              ),
              rowTextsCommon(
                "Area sales officer",
                _controller.giftModel.value.areaSalesOfficeName.toString() ??
                    "Nil",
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
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(
                width: MediaQuery.of(context).size.width / 1.14,
                child: greyContentText(
                  fontSize: 12.sp,
                  "Shows the reason for the visit.",
                ),
              ),
            ],
          ),
          gap2,
          CommonCurvedContentContainer(
            backgroundColor: AppColors.primary,
            children: [
              rowTextsCommon(
                "Purpose of visit",
                _controller.giftModel.value.purposeOfVisit.toString() ?? "Nil",
                rightTextStyle: GoogleFonts.poppins(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColors.secondary,
                ),
              ),
              rowTextsCommon(
                "Type of item ",
                _controller.giftModel.value.itemName ?? "Nil",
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
          SizedBox(
            width: MediaQuery.of(context).size.width / 1.14,
            child: greyContentText(
              fontSize: 12.sp,
              "Attachments, or notes submitted during the visit",
            ),
          ),
          gap2,
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CommonCurvedContentContainer(
                backgroundColor: AppColors.primary,
                children: [
                  if ((_controller.giftModel.value.attachments?.isNotEmpty ??
                      false)) ...[
                    AttachmentViewWidget(
                      imageList: _controller.giftModel.value.attachments!,
                      onTap: (index) {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => FullImageViewPage(
                              images: _controller.giftModel.value.attachments!,
                              initialIndex: index,
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                  rowTextsCommon(
                    "Remarks",
                    _controller.giftModel.value.remarks ?? "N/A",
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
              AppButton(
                text: "Submit",
                backgroundColor: AppColors.secondaryThem,
                busy: _controller.isBusy.value,
                onPressed: () {
                  _controller.createGif();
                },
              )
            ],
          )
        ],
      );
    });
  }

  Widget stockTaking(BuildContext context) {
    return Obx(() {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(
                width: MediaQuery.of(context).size.width / 1.14,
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
              rowTextsCommon(
                "Dealer Name",
                _controller.stockModel.value.dealerName.toString(),
                rightTextStyle: GoogleFonts.poppins(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColors.secondary,
                ),
              ),
              rowTextsCommon(
                "Dealer Code",
                _controller.stockModel.value.dealerCode.toString(),
                rightTextStyle: GoogleFonts.poppins(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColors.secondary,
                ),
              ),
              rowTextsCommon(
                "District",
                _controller.stockModel.value.districtName.toString(),
                rightTextStyle: GoogleFonts.poppins(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColors.secondary,
                ),
              ),
              rowTextsCommon(
                "Area sales officer",
                _controller.stockModel.value.areaSalesOfficeName.toString() ??
                    "Nil",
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
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(
                width: MediaQuery.of(context).size.width / 1.14,
                child: greyContentText(
                  fontSize: 12.sp,
                  "Shows the reason for the visit.",
                ),
              ),
            ],
          ),
          gap2,
          CommonCurvedContentContainer(
            backgroundColor: AppColors.primary,
            children: [
              rowTextsCommon(
                "Purpose of visit",
                _controller.stockModel.value.purposeOfVisit ?? "Nil",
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
          if (_controller.stockModel.value.stocks.isNotEmpty)
            ..._controller.stockModel.value.stocks
                .asMap()
                .entries
                .expand((entry) {
              final index = entry.key;
              final stock = entry.value;
              final isLast =
                  index == _controller.stockModel.value.stocks.length - 1;
              return [
                CommonCurvedContentContainer(
                  backgroundColor: AppColors.primary,
                  children: [
                    rowTextsCommon(
                      "Stock",
                      stock.type ?? "N/A",
                      rightTextStyle: GoogleFonts.poppins(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                        color: AppColors.secondary,
                      ),
                    ),
                    if (stock.type == "Other Brands")
                      rowTextsCommon(
                        "Other brands",
                        stock.brand?.isNotEmpty == true ? stock.brand! : "N/A",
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
                  ],
                ),
                gap1,
                if (!isLast) const Divider(thickness: 1, color: Colors.grey),
                gap1,
              ];
            }).toList(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CommonCurvedContentContainer(
                backgroundColor: AppColors.primary,
                children: [
                  if ((_controller.stockModel.value.attachments.isNotEmpty ??
                      false)) ...[
                    AttachmentViewWidget(
                      imageList: _controller.stockModel.value.attachments,
                      onTap: (index) {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => FullImageViewPage(
                              images: _controller.stockModel.value.attachments,
                              initialIndex: index,
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                  rowTextsCommon(
                    "Remarks",
                    (_controller.stockModel.value.remarks?.trim().isNotEmpty ??
                            false)
                        ? _controller.stockModel.value.remarks!
                        : "N/A",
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
              AppButton(
                text: "Submit",
                backgroundColor: AppColors.secondaryThem,
                busy: _controller.isBusy.value,
                onPressed: () {
                  _controller.stockTaking();
                },
              )
            ],
          )
        ],
      );
    });
  }

  Widget orderTakingScreen(BuildContext context) {
    return Obx(() {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(
                width: MediaQuery.of(context).size.width / 1.14,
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
              rowTextsCommon(
                "Dealer Name",
                _controller.delearModel.value.dealerName.toString(),
                rightTextStyle: GoogleFonts.poppins(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColors.secondary,
                ),
              ),
              rowTextsCommon(
                "Dealer Code",
                _controller.delearModel.value.dealerCode.toString(),
                rightTextStyle: GoogleFonts.poppins(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColors.secondary,
                ),
              ),
              rowTextsCommon(
                  "District", _controller.delearModel.value.district.toString(),
                  rightTextStyle: GoogleFonts.poppins(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.secondary,
                  )),
              rowTextsCommon(
                "Area sales officer",
                _controller.createOrderModel.value.areaSalesOfficeName
                        .toString() ??
                    "Nil",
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
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(
                width: MediaQuery.of(context).size.width / 1.14,
                child: greyContentText(
                  fontSize: 12.sp,
                  "Shows the reason for the visit.",
                ),
              ),
            ],
          ),
          gap2,
          CommonCurvedContentContainer(
            backgroundColor: AppColors.primary,
            children: [
              rowTextsCommon(
                "Purpose of visit",
                _controller.createOrderModel.value.purposeOfVisit.toString() ??
                    "Nil",
                rightTextStyle: GoogleFonts.poppins(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColors.secondary,
                ),
              ),
              if (_controller.selectedOption.value == "Casual Visit")
                rowTextsCommon(
                  "New Order",
                  _controller.createOrderModel.value.newOrder.toString() ??
                      "YES",
                  rightTextStyle: GoogleFonts.poppins(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.secondary,
                  ),
                ),
            ],
          ),
          if (_controller.createOrderModel.value.newOrder?.toUpperCase() ==
                  "YES" ||
              _controller.createOrderModel.value.purposeOfVisit ==
                  "Order Taking") ...[
            gap2,
            SizedBox(
              width: MediaQuery.of(context).size.width / 1.14,
              child: greyContentText(
                fontSize: 12.sp,
                "Order Information",
              ),
            ),
            gap2,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CommonCurvedContentContainer(
                  backgroundColor: AppColors.primary,
                  children: [
                    rowTextsCommon(
                      "Order Type",
                      _controller.orderType.value.toString() ?? "",
                      rightTextStyle: GoogleFonts.poppins(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                        color: AppColors.secondary,
                      ),
                    ),
                    rowTextsCommon(
                      "Customer Type",
                      _controller.customTypeName.value.toString() ?? "",
                      rightTextStyle: GoogleFonts.poppins(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                        color: AppColors.secondary,
                      ),
                    ),
                    rowTextsCommon(
                      "Customer Name",
                      _controller.leadModel.value.customerName ?? "",
                      rightTextStyle: GoogleFonts.poppins(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                        color: AppColors.secondary,
                      ),
                    ),
                    rowTextsCommon(
                      "Phone",
                      _controller.leadModel.value.phone ??
                          ""
                              "",
                      rightTextStyle: GoogleFonts.poppins(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                        color: AppColors.secondary,
                      ),
                    ),
                    AppTexts.fw4fz4("Address",
                        fontSize: 12.sp,
                        color: AppColors.secondary.withOpacity(.7)),
                    SizedBox(
                      height: 10.h,
                    ),
                    AppTexts.fw4fz4(
                      _controller.leadModel.value.address ??
                          ""
                              "",
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.secondary,
                    ),
                  ],
                ),
                gap2,
                CommonCurvedContentContainer(
                  backgroundColor: AppColors.primary,
                  children: [
                    // Payment Type
                    rowTextsCommon(
                      "Payment Type",
                      _controller.paymentType.value ?? "",
                      rightTextStyle: GoogleFonts.poppins(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                        color: AppColors.secondary,
                      ),
                    ),
                    if (_controller.paymentType.value != "Credit") ...[
                      gap2,
                      AttachmentViewWidget(
                          imageList:
                              _controller.createOrderModel.value.attachment ??
                                  []),
                    ],
                    gap2,
                    if (_controller.paymentType.value == "Credit")
                      rowTextsCommon(
                        "Credit Days",
                        (_controller.createOrderModel.value.creditDays ?? "")
                            .toString(),
                        rightTextStyle: GoogleFonts.poppins(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w500,
                          color: AppColors.secondary,
                        ),
                      ),
                    if (Variables.chooseType != "SE")
                      rowTextsCommon(
                        "Delivery Date",
                        formatDate(
                          _controller.createOrderModel.value.deliveryDate ?? "",
                        ),
                        rightTextStyle: GoogleFonts.poppins(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w500,
                          color: AppColors.secondary,
                        ),
                      ),
                    rowTextsCommon(
                      "Billing Date",
                      formatDate(
                        _controller.createOrderModel.value.billingDate ?? "",
                      ),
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
                AppTexts.heading("Product Type and Quantity", fontSize: 16.sp),
                gap2,
                if (_controller.createOrderModel.value.orderItems != null &&
                    _controller.createOrderModel.value.orderItems!.isNotEmpty)
                  ..._controller.createOrderModel.value.orderItems!.take(1)
                      .map((orderItem) {
                    return Column(
                      children: [
                        CommonCurvedContentContainer(
                            backgroundColor: AppColors.primary,
                            children: [
                              rowTextsCommon(
                                  "Product Name", orderItem.name ?? "N/A",
                                  padding: EdgeInsets.zero),
                            ]),
                        gap2,
                        ProductUtils.isDurashineOrStructura(
                                orderItem.productCode ?? "")
                            ? Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  children: [
                                    if (orderItem.productDetails != null &&
                                        orderItem.productDetails!.isNotEmpty)
                                      ...orderItem.productDetails!
                                          .map((detail) {
                                        return 
                                        DurashineProductDetailCard(
                                              productType:
                                                  detail.typeName ?? "",
                                                  productCode: orderItem.productCode ?? "" ,
                                              pieces: detail.pieces ??  detail.quantity??0,
                                              tonnage: detail.tonnage ?? 0,
                                              price: detail.rate ?? 0,
                                              rupee: rupee,
                                            );
                                       
                                      }),
                                  ],
                                ),
                              )
                            : Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  children: [
                                    rowthreeline("Type", "Quantity", "Price"),
                                    if (orderItem.productDetails != null &&
                                        orderItem.productDetails!.isNotEmpty)
                                      ...orderItem.productDetails!
                                          .map((detail) {
                                        return rowthreeline(
                                          "${detail.typeName}",
                                          "${detail.quantity} Ton",
                                          "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(detail.rate?.toString() ?? "")}",
                                          rightTextStyle: GoogleFonts.poppins(
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w400,
                                            color: AppColors.secondaryThem,
                                          ),
                                        );
                                        ;
                                      }),
                                  ],
                                ),
                              ),
                        ProductUtils.isDurashineOrStructura(
                                orderItem.productCode ?? "")
                            ? ProductSummaryPreview(
                                productName: orderItem.productCode,
                                totalQuantity: double.tryParse(
                                        _controller.quantity.value ?? "0") ??
                                    0.0,
                                totalPieces: double.tryParse(
                                        _controller.quantity.value ?? "0") ??
                                    0.0,
                                totalTonnage:
                                    orderItem.totalTonnage?.toDouble() ?? 0,
                                totalAmount: _controller
                                        .createOrderModel.value.totalAmount
                                        ?.toDouble() ??
                                    0,
                              )
                            : CommonCurvedContentContainer(
                                backgroundColor: AppColors.primary,
                                children: [
                                  rowTextsCommon(
                                    "Total Quantity",
                                    "${AppFormatter.formatNumberFromStringtoDoblewithComas(_controller.quantity.value ?? "0.00")} Ton",
                                  ),
                                  rowTextsCommon("Total Amount",
                                      "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(_controller.createOrderModel.value.totalAmount?.toString() ?? "")}",
                                      rightTextStyle: GoogleFonts.poppins(
                                        fontSize: 16.sp,
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.secondaryThem,
                                      ),
                                      padding: EdgeInsets.zero),
                                ],
                              ),
                      ],
                    );
                  }),
                if (Variables.chooseType != "SE") ...[
                  gap2,
                  AppTexts.fw4fz4(
                      "Here are the details of your selected vehicle.",
                      fontSize: 12.sp),
                  gap2,
                  CommonCurvedContentContainer(
                    backgroundColor: AppColors.primary,
                    children: [
                      rowTextsCommon(
                        "Vehicle Category",
                        _controller.createOrderModel.value.vehicleType
                                .toString() ??
                            "",
                      ),
                      if (_controller.createOrderModel.value.vehicleNumber
                              ?.isNotEmpty ==
                          true)
                        rowTextsCommon(
                          "Vehicle Number",
                          _controller.createOrderModel.value.vehicleNumber ??
                              "",
                        ),
                      if (_controller
                              .createOrderModel.value.driverName?.isNotEmpty ==
                          true)
                        rowTextsCommon(
                          "Driver Name",
                          _controller.createOrderModel.value.driverName
                                  .toString() ??
                              "",
                        ),
                      if (_controller
                              .createOrderModel.value.driverPhone?.isNotEmpty ==
                          true)
                        rowTextsCommon(
                          "Phone",
                          _controller.createOrderModel.value.driverPhone
                                  .toString() ??
                              "",
                        ),
                    ],
                  ),
                ],
                gap2,
                AppTexts.heading("Additional Information", fontSize: 16.sp),
                gap2,
                SizedBox(
                  height: 5.sp,
                ),
                AppTexts.fw4fz4("Instructions", fontSize: 12.sp),
                gap2,
                AppTexts.fw4fz4(
                    _controller.createOrderModel.value.additionalInformation
                            .toString() ??
                        "",
                    fontSize: 12.sp),
              ],
            ),
          ],
          gap2,
          AppButton(
            text: "Submit",
            backgroundColor: AppColors.secondaryThem,
            busy: _controller.isBusy.value,
            onPressed: () {
              _controller.orderCasual();
            },
          )
        ],
      );
    });
  }
}
