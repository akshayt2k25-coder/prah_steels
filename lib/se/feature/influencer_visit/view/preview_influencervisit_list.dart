import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:prabhusteels/core/utils/common_function.dart';
import 'package:prabhusteels/core/utils/product_type_section.dart';
import 'package:prabhusteels/core/utils/total_sum_sec.dart';
import 'package:prabhusteels/core/widgets/app_texts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/utils/app_formatter.dart';
import 'package:prabhusteels/core/widgets/app_button.dart';
import 'package:prabhusteels/core/widgets/rowTexts_common.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/Core/widgets/curvedbox_greycolor.dart';
import 'package:prabhusteels/Se/feature/activity/widget/attachment_view_widget.dart';
import 'package:prabhusteels/Se/feature/influencer_visit/controller/preview_influencer_visit_controller.dart';

class PreviewCreateInfluencerVisitScreen extends StatelessWidget {
  PreviewCreateInfluencerVisitScreen({super.key});
  static const routeName = "/previewCreateInfluencerVisitScreen";
  late final _controller = Get.put(PreviewCreateInfluencerController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            const CusttomCommonAppBAr(appBArName: "Preview "),
            Expanded(
                child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: AppSpacings.marginWidth,
                    vertical: AppSpacings.marginHeight),
                child: Obx(() {
                  if (_controller.selectedType.value == "Open") {
                    return OpenSection(context);
                  } else if (_controller.selectedType.value == "Follow") {
                    return FollowSection(context);
                  } else if (_controller.selectedType.value == "Lost") {
                    return LostSection(context);
                  } else {
                    return WonSection(context);
                  }
                }),
              ),
            ))
          ],
        ),
      ),
    );
  }

  Widget OpenSection(context) {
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
            rowTextsCommon("Influence Name",
                _controller.openModel.value.influencerName.toString() ?? ""),
            rowTextsCommon(
              "Phone",
              _controller.openModel.value.phone.toString() ?? "",
            ),
            rowTextsCommon(
                "Place", _controller.openModel.value.place.toString() ?? ""),
            rowTextsCommon(
              "Type of Influencer",
              _controller.openModel.value.influencerType ?? "Nil",
            ),
            rowTextsCommon(
              "Purpose of Visit",
              _controller.openModel.value.purpose ?? "Nil",
            ),
            //only for stock taking
            rowTextsCommon(
              "District",
              _controller.openModel.value.districtName.toString() ?? "Nil",
            ),
            rowTextsCommon(
              "Lead Type",
              _controller.openModel.value.leadType.toString() ?? "Nil",
            ),

            rowTextsCommon(
              "Current Running Project",
              _controller.openModel.value.currentProject.toString() ?? "Nil",
            ),
            rowTextsCommon(
              "Upcoming Project",
              _controller.openModel.value.upcomingProject.toString() ?? "Nil",
              padding: EdgeInsets.zero,
            ),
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
                  color: AppColors.secondary.withOpacity(.7),
                  fontWeight: FontWeight.w400),
            ),
            gap,
            Text(
              _controller.openModel.value.steelUsed?.join(" ,") ?? "",
              style: TextStyle(
                  color: AppColors.secondary, fontWeight: FontWeight.w500),
            ),
            if (_controller.openModel.value.otherSteels != null &&
                _controller.openModel.value.otherSteels!.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 4.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    gap1,
                    Text(
                      "Other Steel Used",
                      style: TextStyle(
                          fontSize: 12.sp,
                          color: AppColors.secondary.withOpacity(.7),
                          fontWeight: FontWeight.w400),
                    ),
                    gap,
                    Text(
                      "${_controller.openModel.value.otherSteels}",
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
              "Total Deal Volume",
              _controller.openModel.value.totalDealVolume != null
                  ? "${_controller.openModel.value.totalDealVolume} Ton"
                  : "Nil",
            ),
            rowTextsCommon(
              "Lead Status",
              "Open",
              padding: EdgeInsets.zero,
            ),
          ],
        ),
        gap2,
        Obx(() {
          return AppButton(
            border: _controller.isBusy.value,
            text: "Submit",
            backgroundColor: AppColors.secondaryThem,
            onPressed: () {
              _controller.createPreviewIfluecer(_controller.openModel.value);
            },
          );
        }),
      ],
    );
  }

  Widget FollowSection(context) {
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
                "Influence Name",
                _controller.followUpModel.value.influencerName.toString() ??
                    ""),
            rowTextsCommon(
              "Phone",
              _controller.followUpModel.value.phone.toString() ?? "",
            ),
            rowTextsCommon("Place",
                _controller.followUpModel.value.place.toString() ?? ""),
            rowTextsCommon(
              "Type of Influencer",
              _controller.followUpModel.value.influencerType ?? "Nil",
            ),
            rowTextsCommon(
              "Purpose of Visit",
              _controller.followUpModel.value.purpose ?? "Nil",
            ),
            rowTextsCommon(
              "District",
              _controller.followUpModel.value.districtName.toString() ?? "Nil",
            ),
            rowTextsCommon(
              "Lead Type",
              _controller.followUpModel.value.leadType.toString() ?? "Nil",
            ),
            rowTextsCommon(
              "Current Running Project",
              _controller.followUpModel.value.currentProject.toString() ??
                  "Nil",
            ),
            rowTextsCommon(
              "Upcoming Project",
              _controller.followUpModel.value.upcomingProject.toString() ??
                  "Nil",
              padding: EdgeInsets.zero,
            ),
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
                  color: AppColors.secondary.withOpacity(.7),
                  fontWeight: FontWeight.w400),
            ),
            gap,
            Text(
              _controller.followUpModel.value.steelUsed?.join(" ,") ?? "",
              style: TextStyle(
                  color: AppColors.secondary, fontWeight: FontWeight.w500),
            ),
            if (_controller.followUpModel.value.otherSteels != null &&
                _controller.followUpModel.value.otherSteels!.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 4.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    gap1,
                    Text(
                      "Other Brand Name ",
                      style: TextStyle(
                          fontSize: 12.sp,
                          color: AppColors.secondary.withOpacity(.7),
                          fontWeight: FontWeight.w400),
                    ),
                    gap,
                    Text(
                      "${_controller.followUpModel.value.otherSteels}",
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
              "Total Deal Volume",
              _controller.followUpModel.value.totalDealVolume != null
                  ? "${_controller.followUpModel.value.totalDealVolume} Ton"
                  : "Nil",
            ),
            rowTextsCommon(
              "Lead Status",
              "Follow Up",
            ),
            rowTextsCommon(
              "New Follow Up Date",
              _controller.followUpModel.value.followUpDate != null
                  ? DateFormat('dd/MM/yyyy')
                      .format(_controller.followUpModel.value.followUpDate!)
                  : "Nil",
            ),
            rowTextsCommon(
              "Reason for Change",
              _controller.followUpModel.value.followUpReason.toString() ??
                  "Nil",
              padding: EdgeInsets.zero,
            ),
          ],
        ),
        gap2,
        Obx(() {
          return AppButton(
            border: _controller.isBusy.value,
            text: "Submit",
            backgroundColor: AppColors.secondaryThem,
            onPressed: () {
              _controller
                  .createPreviewIfluecer(_controller.followUpModel.value);
            },
          );
        }),
        gap2
      ],
    );
  }

  Widget WonSection(context) {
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
            rowTextsCommon("Influence Name",
                _controller.wonModel.value.influencerName.toString() ?? ""),
            rowTextsCommon(
              "Phone",
              _controller.wonModel.value.phone.toString() ?? "",
            ),
            rowTextsCommon(
                "Place", _controller.wonModel.value.place.toString() ?? ""),
            rowTextsCommon(
              "Type of Influencer",
              _controller.wonModel.value.influencerType ?? "Nil",
            ),
            rowTextsCommon(
              "Purpose of Visit",
              _controller.wonModel.value.purpose ?? "Nil",
            ),
            rowTextsCommon(
              "District",
              _controller.wonModel.value.districtName.toString() ?? "Nil",
            ),
            rowTextsCommon(
              "Lead Type",
              _controller.wonModel.value.leadType.toString() ?? "Nil",
            ),
            rowTextsCommon(
              "Current Running Project",
              _controller.wonModel.value.currentProject ?? "Nil",
            ),
            rowTextsCommon(
              "Upcoming Project",
              _controller.wonModel.value.upcomingProject ?? "Nil",
              padding: EdgeInsets.zero,
            ),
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
                  color: AppColors.secondary.withOpacity(.7),
                  fontWeight: FontWeight.w400),
            ),
            gap,
            Text(
              _controller.wonModel.value.steelUsed?.join(" ,") ?? "",
              style: TextStyle(
                  color: AppColors.secondary, fontWeight: FontWeight.w500),
            ),
            if (_controller.wonModel.value.otherSteels != null &&
                _controller.wonModel.value.otherSteels!.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 4.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    gap1,
                    Text(
                      "Others",
                      style: TextStyle(
                          fontSize: 12.sp,
                          color: AppColors.secondary.withOpacity(.7),
                          fontWeight: FontWeight.w400),
                    ),
                    gap,
                    Text(
                      "${_controller.wonModel.value.otherSteels}",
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
              "Total Deal Volume",
              _controller.wonModel.value.totalDealVolume != null
                  ? "${_controller.wonModel.value.totalDealVolume} Ton"
                  : "Nil",
            ),
            rowTextsCommon(
              "Lead Status",
              "Won",
              padding: EdgeInsets.zero,
            ),
          ],
        ),
        gap2,
        CommonCurvedContentContainer(
          backgroundColor: AppColors.primary,
          children: [
            rowTextsCommon(
              "Dealer name",
              _controller.delearModel.value.dealerName.toString() ?? "Nil",
            ),
            rowTextsCommon(
              "Dealer Code",
              _controller.delearModel.value.dealerCode.toString() ?? "Nil",
            ),
            rowTextsCommon(
              "Payment terms",
              _controller.paymentType.value.toString() ?? "Nil",
            ),
            if (_controller.paymentType?.value != "Credit") ...[
              AttachmentViewWidget(
                imageList: _controller.wonModel.value.attachment ?? [],
              ),
            ],
            if (_controller.paymentType.value == "Credit") ...[
              gap2,
              rowTextsCommon(
                "Credit Days",
                _controller.wonModel.value.orderDetails?.creditDays
                        .toString() ??
                    "" ??
                    "",
                padding: EdgeInsets.zero,
              ),
            ],
          ],
        ),
        gap2,
        AppTexts.heading("Product Type and Quantity", fontSize: 16.sp),
        gap2,
        if (_controller.wonModel.value.orderDetails != null &&
            _controller.wonModel.value.orderDetails!.orderItems?.isNotEmpty ==
                true)
          ..._controller.wonModel.value.orderDetails!.orderItems.take(1)!
              .map((orderItem) {
            return Column(
              children: [
                CommonCurvedContentContainer(
                    backgroundColor: AppColors.primary,
                    children: [
                      rowTextsCommon("Product Name", orderItem.name ?? "N/A",
                          padding: EdgeInsets.zero),
                    ]),
                gap2,
                ProductUtils.isDurashineOrStructura(orderItem.productCode ?? "")
                    ? Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            if (orderItem.productDetails != null &&
                                orderItem.productDetails!.isNotEmpty)
                              ...orderItem.productDetails!.map((detail) {
                                return  DurashineProductDetailCard(
                                              productType:
                                                  detail.typeName ?? "",
                                                  productCode: orderItem?.productCode ?? "" ,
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
                              ...orderItem.productDetails!.map((detail) {
                                return rowthreeline(
                                  "${detail.typeName}",
                                  "${detail.quantity} Ton",
                                  "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(detail.rate?.toString() ?? "")}",
                                  // padding: EdgeInsets.only(bottom: 20.h),
                                  rightTextStyle: GoogleFonts.poppins(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.secondaryThem,
                                  ),
                                );
                              }),
                          ],
                        ),
                      ),
                ProductUtils.isDurashineOrStructura(orderItem.name ?? "")
                    ? ProductSummaryPreview(
                        productName: orderItem.productCode,
                        totalPieces: double.tryParse(
                                _controller.quantity.value ?? "0") ??
                            0.0,
                        totalTonnage: orderItem.totalTonnage?.toDouble() ?? 0,
                        totalAmount: _controller
                                .wonModel.value.orderDetails?.totalAmount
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
                          if ((double.tryParse(_controller
                                      .balanceDealVolume.value
                                      .toString()) ??
                                  0) >=
                              0)
                            rowTextsCommon(
                              "Balance Deal Volume",
                              "${AppFormatter.formatNumberFromStringtoDoblewithComas(_controller.balanceDealVolume.value.toString())} Ton",
                            ),
                          rowTextsCommon("Total Amount",
                              "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(_controller.wonModel.value.orderDetails?.totalAmount?.toString() ?? "")}",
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
        //     if (_controller.wonModel.value.orderDetails != null)
        // ..._controller.wonModel.value.orderDetails!.orderItems.map((orderItem) {
        //   final detail = orderItem.productDetails;
        //   return Column(
        //     crossAxisAlignment: CrossAxisAlignment.start,
        //     children: [
        //       CommonCurvedContentContainer(
        //         backgroundColor: AppColors.primary,
        //         children: [
        //           rowTextsCommon("Product Name", orderItem.productId?.toString() ?? "N/A"),
        //         ],
        //       ),
        //       gap2,
        //       if (detail != null)
        //         Padding(
        //           padding: const EdgeInsets.all(8.0),
        //           child: Column(
        //             children: [
        //               rowthreeline("Type", "Quantity", "Quantity"),
        //               rowthreeline(
        //                 orderItem.productDetails ?? "N/A",
        //                 detail.size ?? "N/A",
        //                 "${orderItem.totalQuantity ?? 0} Ton",
        //                 rightTextStyle: GoogleFonts.poppins(
        //                   fontSize: 14.sp,
        //                   fontWeight: FontWeight.w400,
        //                   color: AppColors.secondaryThem,
        //                 ),
        //               ),
        //             ],
        //           ),
        //         ),
        //     ],
        //   );
        // }).toList(),
        gap2,
        Obx(() {
          return AppButton(
            border: _controller.isBusy.value,
            text: "Submit",
            backgroundColor: AppColors.secondaryThem,
            onPressed: () {
              _controller.createPreviewIfluecer(_controller.wonModel.value);
            },
          );
        }),
        gap2
      ],
    );
  }

  Widget LostSection(context) {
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
            rowTextsCommon("Influence Name",
                _controller.lost.value.influencerName.toString() ?? ""),
            rowTextsCommon(
              "Phone",
              _controller.lost.value.phone.toString() ?? "",
            ),
            rowTextsCommon(
                "Place", _controller.lost.value.place.toString() ?? ""),
            rowTextsCommon(
              "Type of Influencer",
              _controller.lost.value.influencerType ?? "Nil",
            ),
            rowTextsCommon(
              "Purpose of Visit",
              _controller.lost.value.purpose ?? "Nil",
            ),
            rowTextsCommon(
              "District",
              _controller.lost.value.districtName ?? "Nil",
            ),
            rowTextsCommon(
              "Lead Type",
              _controller.lost.value.leadType.toString() ?? "Nil",
            ),
            rowTextsCommon(
              "Current Running Project",
              _controller.lost.value.currentProject ?? "Nil",
            ),
            rowTextsCommon(
              "Upcoming Project",
              _controller.lost.value.upcomingProject ?? "Nil",
              padding: EdgeInsets.zero,
            ),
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
                  color: AppColors.secondary.withOpacity(.7),
                  fontWeight: FontWeight.w400),
            ),
            gap1,
            Text(
              _controller.lost.value.steelUsed?.join(" ,") ?? "",
              style: TextStyle(
                  color: AppColors.secondary, fontWeight: FontWeight.w500),
            ),
            if (_controller.lost.value.otherSteels != null &&
                _controller.lost.value.otherSteels!.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 4.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    gap1,
                    Text(
                      "Other",
                      style: TextStyle(
                          fontSize: 12.sp,
                          color: AppColors.secondary.withOpacity(.7),
                          fontWeight: FontWeight.w400),
                    ),
                    gap1,
                    Text(
                      "${_controller.lost.value.otherSteels}",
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
              "Total Deal Volume",
              "${_controller.lost.value.totalDealVolume.toString() ?? "Nil"} Ton",
            ),
            rowTextsCommon(
              "Lead Status",
              "Lost",
              padding: EdgeInsets.zero,
            ),
          ],
        ),
        gap2,
        CommonCurvedContentContainer(
          backgroundColor: AppColors.primary,
          children: [
            rowTextsCommon(
              "Lost Deal Volume",
              "${_controller.lost.value.lostDetails?.lostVolume.toString() ?? "Nil"} Ton",
              rightTextStyle: GoogleFonts.poppins(
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
                color: AppColors.secondaryThem,
              ),
            ),
            rowTextsCommon(
              "Lost To competitor",
              _controller.lost.value.lostDetails?.lostToCompetitor.toString() ??
                  "Nil",
            ),
            rowTextsCommon(
              "Other competitor",
              _controller.lost.value.lostDetails?.otherCompetitor.toString() ??
                  "Nil",
            ),
            AppTexts.fw4fz4("Reason for lost",
                fontSize: 12.sp, color: AppColors.secondary.withOpacity(.7)),
            gap1,
            AppTexts.fw4fz4(
                _controller.lost.value.lostDetails?.reasonForLost.toString() ??
                    "Nil",
                fontWeight: FontWeight.w400,
                fontSize: 12.sp),
          ],
        ),
        gap2,
        Obx(() {
          return AppButton(
            border: _controller.isBusy.value,
            text: "Submit",
            backgroundColor: AppColors.secondaryThem,
            onPressed: () {
              _controller.createPreviewIfluecer(_controller.lost.value);
            },
          );
        }),
        gap2
      ],
    );
  }
}
