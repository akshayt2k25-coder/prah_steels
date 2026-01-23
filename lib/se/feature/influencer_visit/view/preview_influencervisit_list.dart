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

class PreviewInfluencerVisitListScreen extends StatefulWidget {
  PreviewInfluencerVisitListScreen({super.key});
  static const routeName = "/previewInfluencerVisitListScreen";

  @override
  State<PreviewInfluencerVisitListScreen> createState() =>
      _PreviewInfluencerVisitListScreenState();
}

class _PreviewInfluencerVisitListScreenState
    extends State<PreviewInfluencerVisitListScreen> {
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
            const CusttomCommonAppBAr(appBArName: "Preview "),
            Expanded(
                child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: AppSpacings.marginWidth,
                    vertical: AppSpacings.marginHeight),
                child: Obx(() {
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
                                rowTextsCommon(
                                    "Influence Name",
                                    _controller.Viewinfluencervisit.value
                                            .influencerName
                                            .toString() ??
                                        ""),
                                rowTextsCommon(
                                  "Phone",
                                  _controller.Viewinfluencervisit.value.phone
                                          .toString() ??
                                      "",
                                ),
                                rowTextsCommon(
                                    "Place",
                                    _controller.Viewinfluencervisit.value.place
                                            .toString() ??
                                        ""),
                                rowTextsCommon(
                                  "Type of Influencer",
                                  _controller.Viewinfluencervisit.value
                                          .influencerType ??
                                      "Nil",
                                ),
                                rowTextsCommon(
                                  "Purpose of Visit",
                                  _controller
                                          .Viewinfluencervisit.value.purpose ??
                                      "Nil",
                                ),
                                rowTextsCommon(
                                  "District",
                                  _controller.Viewinfluencervisit.value.district
                                          ?.name
                                          .toString() ??
                                      "Nil",
                                ),
                                rowTextsCommon(
                                  "Lead Type",
                                  _controller.Viewinfluencervisit.value.leadType
                                          .toString() ??
                                      "Nil",
                                ),
                                rowTextsCommon(
                                  "Current Running Project",
                                  _controller.Viewinfluencervisit.value
                                          .currentProject
                                          .toString() ??
                                      "Nil",
                                ),
                                rowTextsCommon(
                                    "Upcoming Project",
                                    _controller.Viewinfluencervisit.value
                                            .upcomingProject
                                            .toString() ??
                                        "Nil",
                                    padding: EdgeInsets.zero),
                              ],
                            ),
                            gap2,
                            Obx(() => CommonCurvedContentContainer(
                                  backgroundColor: AppColors.primary,
                                  children: [
                                    Text(
                                      "Steel Used",
                                      style: TextStyle(
                                          fontSize: 12.sp,
                                          color: AppColors.secondary
                                              .withOpacity(.7),
                                          fontWeight: FontWeight.w400),
                                    ),
                                    gap1,
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          _controller.Viewinfluencervisit.value
                                                  .steelUsed
                                                  .join(", ") ??
                                              "Nil",
                                          style: TextStyle(
                                              color: AppColors.secondary,
                                              fontWeight: FontWeight.w500),
                                        ),
                                      ],
                                    ),
                                    if (_controller.Viewinfluencervisit.value
                                                .otherSteels !=
                                            null &&
                                        _controller.Viewinfluencervisit.value
                                            .otherSteels!.isNotEmpty)
                                      Padding(
                                        padding:
                                            const EdgeInsets.only(top: 4.0),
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
                                              "${_controller.Viewinfluencervisit.value.otherSteels}",
                                              style: TextStyle(
                                                  color: AppColors.secondary,
                                                  fontWeight: FontWeight.w500),
                                            ),
                                          ],
                                        ),
                                      ),
                                  ],
                                )),
                            gap2,
                            CommonCurvedContentContainer(
                              backgroundColor: AppColors.primary,
                              children: [
                                rowTextsCommon(
                                  "Lead Status",
                                  _controller.Viewinfluencervisit.value.status
                                          .toString() ??
                                      "Nil",
                                ),
                                rowTextsCommon(
                                  "Total Deal Volume",
                                  "$rupee ${_controller.Viewinfluencervisit.value.totalDealVolume.toString() ?? "Nil"} ",
                                  rightTextStyle: GoogleFonts.poppins(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.secondary,
                                  ),
                                  padding:
                                      hasAnyBelowData ? null : EdgeInsets.zero,
                                ),
                                if (hasValue(_controller
                                    .Viewinfluencervisit.value.wonVolume))
                                  Column(
                                    children: [
                                      gap,
                                      rowTextsCommon(
                                        "Won Volume",
                                        "${_controller.Viewinfluencervisit.value.wonVolume} Ton",
                                        rightTextStyle: GoogleFonts.poppins(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w500,
                                          color: AppColors.secondary,
                                          
                                        ),
                                       padding: EdgeInsets.zero,
                                      ),
                                    ],
                                  ),
                                if (hasValue(_controller
                                    .Viewinfluencervisit.value.lostVolume))
                                  Column(
                                    children: [
                                      gap,
                                      rowTextsCommon(
                                        "Lost Volume",
                                        "${_controller.Viewinfluencervisit.value.lostVolume} Ton",
                                        rightTextStyle: GoogleFonts.poppins(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w500,
                                          color: AppColors.secondary,
                                        ),
                                        padding: EdgeInsets.zero,
                                      ),
                                    ],
                                  ),
                                if (_controller
                                            .Viewinfluencervisit.value.status ==
                                        "Follow Up" &&
                                    _controller.Viewinfluencervisit.value
                                            .followUps !=
                                        null &&
                                    _controller.Viewinfluencervisit.value
                                        .followUps!.isNotEmpty) ...[
                                  gap2,
                                  rowTextsCommon(
                                    "New Follow Up Date",
                                    formatDate(_controller.Viewinfluencervisit
                                        .value.followUps!.last.followUpDate),
                                  ),
                                  rowTextsCommon(
                                      "Reason for Change",
                                      _controller.Viewinfluencervisit.value
                                              .followUps!.last.followUpReason ??
                                          "Nil",
                                      padding: EdgeInsets.zero),
                                ]
                              ],
                            ),
                            gap2,
                            if (_controller.Viewinfluencervisit.value.status
                                        ?.toLowerCase() ==
                                    "follow up" ||
                                _controller.Viewinfluencervisit.value.status
                                        ?.toLowerCase() ==
                                    "opened") ...[
                              Obx(() {
                                return Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    greyContentText(
                                      fontSize: 12.sp,
                                      "You can update the lead status from here.",
                                    ),
                                    gap2,
                                    CustomDropDownWidget<String>(
                                      title: "Lead Status ",
                                      isValidator: true,
                                      suffixIconData: Icons.keyboard_arrow_down,
                                      getItemTAble: (ak) => ak ?? "",
                                      hintText:
                                          _controller.selectedHintText.value,
                                      onSuffixIcon: () {},
                                      onChanged: (va) {
                                        _controller.LeadStatuselection(va!);
                                      },
                                      itemList:
                                          _controller.leadstatusList.value,
                                      selectedItem:
                                          _controller.leadstatus.value,
                                    ),
                                  ],
                                );
                              }),
                              gap2,
                              Obx(() {
                                final status =
                                    _controller.leadstatus.value.toLowerCase();
                                return Column(
                                  children: [
                                    if (status == "follow up") ...[
                                      // Widgets for "Open" or "Follow Up"
                                      createFollowupSection(),
                                    ] else if (status == "won") ...[
                                      createWonSection()
                                    ] else if (status == "lost") ...[
                                      createLostSection()
                                    ]
                                  ],
                                );
                              }),
                              gap2,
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
                            if (_controller.Viewinfluencervisit.value.status ==
                                "Won") ...[
                              CommonCurvedContentContainer(
                                backgroundColor: AppColors.primary,
                                children: [
                                  rowTextsCommon(
                                    "Dealer name",
                                    _controller.Viewinfluencervisit.value.order
                                            ?.dealer?.name
                                            .toString() ??
                                        "Nil",
                                  ),
                                  rowTextsCommon(
                                    "Dealer Code",
                                    _controller.Viewinfluencervisit.value.order
                                            ?.dealer?.code
                                            .toString() ??
                                        "Nil",
                                  ),
                                  rowTextsCommon(
                                    "Payment terms",
                                    _controller.Viewinfluencervisit.value.order
                                            ?.paymentTerms?.name
                                            ?.toString() ??
                                        "Nil",
                                        padding: _controller.Viewinfluencervisit.value
                                          .order?.paymentTerms?.name !=
                                      "Credit"? null:null,
                                  ),
                                  if (_controller.Viewinfluencervisit.value
                                          .order?.paymentTerms?.name !=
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
                                  if (_controller.Viewinfluencervisit.value
                                          .order?.paymentTerms?.name ==
                                      "Credit") ...[
                                    gap2,
                                    rowTextsCommon(
                                      "Credit Days",
                                      _controller.Viewinfluencervisit.value
                                              .order?.creditdays
                                              .toString() ??
                                          "" ??
                                          "",
                                      padding: EdgeInsets.zero,
                                    ),
                                  ],
                                ],
                              ),
                              gap2,
                              if (_controller.Viewinfluencervisit.value.order !=
                                      null &&
                                  _controller.Viewinfluencervisit.value.order!
                                          .orderItems.isNotEmpty ==
                                      true)
                                ..._controller
                                    .Viewinfluencervisit.value.order!.orderItems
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
                                              totalAmount: _controller
                                                      .Viewinfluencervisit
                                                      .value
                                                      .order
                                                      ?.totalAmount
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
                                                    "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(_controller.Viewinfluencervisit.value.order?.totalAmount.toString() ?? "")}",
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
                            if (_controller.Viewinfluencervisit.value.status ==
                                "Lost") ...[
                              CommonCurvedContentContainer(
                                backgroundColor: AppColors.primary,
                                children: [
                                  SizedBox(
                                    height: 5.h,
                                  ),
                                  rowTextsCommon(
                                    "Lost Deal Volume",
                                    "${_controller.Viewinfluencervisit.value.lostVolume.toString() ?? "Nil"} Ton",
                                    rightTextStyle: GoogleFonts.poppins(
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w400,
                                      color: AppColors.secondaryThem,
                                    ),
                                  ),
                                  rowTextsCommon(
                                    "Lost To competitor",
                                    _controller.Viewinfluencervisit.value
                                            .lostToCompetitor
                                            .toString() ??
                                        "Nil",
                                  ),
                                  if (_controller.Viewinfluencervisit.value
                                              .otherCompetitor !=
                                          null &&
                                      _controller.Viewinfluencervisit.value
                                          .otherCompetitor!.isNotEmpty)
                                    rowTextsCommon(
                                      "Other Competitor",
                                      _controller.Viewinfluencervisit.value
                                          .otherCompetitor
                                          .toString(),
                                    ),
                                  AppTexts.fw4fz4("Reason for lost",
                                      fontSize: 12.sp,
                                      color:
                                          AppColors.secondary.withOpacity(.7)),
                                  gap1,
                                  AppTexts.fw4fz4(
                                      _controller.Viewinfluencervisit.value
                                              .reasonForLost
                                              .toString() ??
                                          "Nil",
                                      fontWeight: FontWeight.w400,
                                      fontSize: 12.sp),
                                ],
                              ),
                            ],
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

  Widget createFollowupSection() {
    return Form(
      key: _controller.formKeyFollowUp,
      child: Column(
        children: [
          PopUpDateFormField(
            format: DateFormat('dd/MM/yyyy'),
            controller: _controller.FollowupdateController.value,
            label: "New follow-up date",
            onSaved: (newValue) {},
            enable: true,
          ),
          gap2,
          NewInputCard(
            label: "Enter your reason here",
            validatorMessage: "Please enter reason",
            controller: _controller.ReasonforchangeController.value,
            title: "Reason for change",
            height: 90,
            maxLines: 3,
          ),
          gap2,
        ],
      ),
    );
  }

  Widget createWonSection() {
    return Form(
        key: _controller.formKeyWon,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DealersSector(
              title: "Assign to Dealer",
              maxSelection: 1,
              controller: _controller.dealerNameController.value,
              onChanged: (list) {
                _controller.dealerSelection(list[0]);
              },
              items: [],
            ),
            gap2,
            Obx(() {
              return CustomDropDownWidget<ModelPaymentterms>(
                title: "Payment Terms",
                isValidator: true,
                suffixIconData: Icons.keyboard_arrow_down,
                getItemTAble: (ak) => ak.paymentTermsName ?? "",
                hintText: "Select payment terms",
                onSuffixIcon: () {},
                onChanged: (va) {
                  debugPrint("value$va");
                  _controller.PaymenttermSelection(va!);
                },
                itemList: _controller.paymenttermlist.value,
                selectedItem: _controller.paymentterm.value,
              );
            }),
            Obx(() {
              if (_controller.paymentterm.value?.paymentTermsId == 2) {
                return Column(
                  children: [
                    gap2,
                    CustomDropDownWidget<ModelCreditdays>(
                      title: "Credit days",
                      isValidator: true,
                      suffixIconData: Icons.keyboard_arrow_down,
                      getItemTAble: (ak) => ak.creditDay ?? "",
                      hintText: "Select credit days",
                      onSuffixIcon: () {},
                      onChanged: (va) {
                        debugPrint("value : $va");
                        _controller.CreditdaysSelection(va!);
                      },
                      itemList: _controller.creditdayslist.value,
                      selectedItem: _controller.creditdays.value,
                    ),
                    gap2,
                  ],
                );
              } else {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 10),
                    Obx(() {
                      return ImageWrap(
                        images: _controller.selectedImage.value,
                        onDelete: (index) {
                          _controller.deleteSelectedImage(index);
                          setState(() {});
                        },
                      );
                    }),
                    CustomAttachmentWidget(
                      onSelect: (va) {
                        debugPrint("the image value$va");
                        _controller.addImages(va);
                        setState(() {});
                      },
                    ),
                    const SizedBox(height: 20),
                  ],
                );
              }
            }),
            Obx(() {
              final selectedProduct = _controller.products.value;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomDropDownWidget<ProductModel>(
                    isValidator: true,
                    title: "Product Category",
                    suffixIconData: Icons.keyboard_arrow_down,
                    getItemTAble: (ak) => ak.productName ?? "",
                    hintText: "Select product category",
                    onSuffixIcon: () {},
                    onChanged: (va) {
                      if (va != null) {
                        _controller.ProductSelection(va);
                        debugPrint(
                            "Product Name : ${selectedProduct?.productName}");
                      }
                    },
                    itemList: _controller.productList,
                    selectedItem: selectedProduct,
                  ),
                  gap2,
                  if (ProductUtils.isTataTisconOrWiron(
                      selectedProduct?.productCode ?? ""))
                    TataTisconSection(
                        currentDetails: _controller.currentDetails,
                        productTypeList: _controller.productTypeList.value,
                        selectedType: _controller.productypes.value,
                        quantityController: _controller.quantityController,
                        rateController: _controller.singleRate.value,
                        onRemoveItem: (i) => _controller.removeMoreitem(i),
                        onAddItem: () => _controller.addMoreitem(),
                        onSelectType: (index, value) {
                          _controller.singleTypeSelection(value, index);
                        },
                        quantityChange: (index, va) {
                          print("vaaaaaaaaa$va");
                          _controller.currentDetails[index] =
                              _controller.currentDetails[index].copyWith(
                            quantity: va.isEmpty ? 0 : num.tryParse(va ?? "0"),
                          );
                          _controller
                              .totalRateAndAmount(_controller.OrderItemList);
                        },
                        priceChange: (index, va) {
                          _controller.currentDetails[index] =
                              _controller.currentDetails[index].copyWith(
                            rate: num.tryParse(va),
                          );
                          _controller
                              .totalRateAndAmount(_controller.OrderItemList);
                        })

                  // _buildTataTisconSection()
                  else
                    DurashineStructuaraProductSection(
                      //_controller: _controller,
                      //productList: selectedProduct,
                      // productTypeState: _controller.productTypeState,
                      valueClear: (int index) {
                        _controller.clearType(index);
                        _controller.totalRateAndAmountDurashine(
                            _controller.OrderItemList);
                      },
                      isPriceAssign: false,
                      readonly: false,
                      productCode: selectedProduct?.productCode ?? "",
                      formKey: _controller.formKey2,
                      OnRemovedPressed: (index) {
                        _controller.removeMoreitemDurashine(index);
                      },
                      onAddPressed: () {
                        _controller.addMoreQuantityitem();
                      },
                      // OnRemovedPressed: () {
                      //   _controller.removeMoreitem(
                      //       _controller.currentDetails.length - 1);
                      // },
                      itemList: _controller.currentDetails.value,
                      id: selectedProduct?.productId.toString(),
                      selectedProduct: _controller.productypes.value,
                      productType: _controller.productType,

                      productChanged: (va, i) {
                        print("vassss$va$i");
                        _controller.singleTypeSelection(va, i);
                        _controller.totalRateAndAmountDurashine(
                            _controller.OrderItemList);
                      },
                      piecesController: _controller.quantityController.value,
                      pieceChanged: (va, index) {
                        _controller.tonnageCalculation(va, index);

                        _controller.totalRateAndAmountDurashine(
                            _controller.OrderItemList);
                      },

                      priceController: _controller.singleRate.value,
                      priceChange: (va, index) {
                        _controller.currentDetails[index] =
                            _controller.currentDetails[index].copyWith(
                          rate: num.tryParse(va),
                        );
                        _controller.totalRateAndAmountDurashine(
                            _controller.OrderItemList);
                      },

                      tonnageController: _controller.tonageController.value,
                      tonnageChange: (va, index) {
                        _controller.currentDetails[index] =
                            _controller.currentDetails[index].copyWith(
                          tonnage: num.tryParse(va),
                        );
                        _controller.totalRateAndAmountDurashine(
                            _controller.OrderItemList);
                      },
                    )
                ],
              );
            }),
            Obx(() {
              return ProductUtils.isTataTisconOrWiron(
                      _controller.products.value?.productCode ?? "")
                  ? CommonCurvedContentContainer(
                      backgroundColor: AppColors.primary,
                      children: [
                        rowTextsCommon(
                          "Total Quantity",
                          "${AppFormatter.formatNumberFromStringtoDoblewithComas(_controller.totalQuantity.value.toString())} Ton",
                          rightTextStyle: GoogleFonts.poppins(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600,
                              color: AppColors.secondary),
                        ),
                        if (_controller.balanceDealVolume.value >= 0)
                          rowTextsCommon(
                            "Balance Deal Volume",
                            "${AppFormatter.formatNumberFromStringtoDoblewithComas(_controller.balanceDealVolume.value.toString())} Ton",
                            rightTextStyle: GoogleFonts.poppins(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w600,
                                color: AppColors.secondary),
                          ),
                        rowTextsCommon(
                          "Total Amount",
                          "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(_controller.totalAmount.value.toString())}",
                          rightTextStyle: GoogleFonts.poppins(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w500,
                            color: AppColors.secondaryThem,
                          ),
                          padding: EdgeInsets.zero,
                        ),
                      ],
                    )
                  : CommonCurvedContentContainer(
                      backgroundColor: AppColors.primary,
                      children: [
                        rowTextsCommon(
                          "Total Pieces",
                          "${_controller.totalQuantity.value.toString()} Pieces",
                          rightTextStyle: GoogleFonts.poppins(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600,
                              color: AppColors.secondary),
                        ),
                        if (_controller.balanceDealVolume.value >= 0)
                          rowTextsCommon(
                            "Balance Deal Volume",
                            "${AppFormatter.formatNumberFromStringtoDoblewithComas(_controller.balanceDealVolume.value.toString())} Ton",
                          ),
                        rowTextsCommon(
                          "Total Amount",
                          "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(_controller.totalAmount.value.toString())}",
                          rightTextStyle: GoogleFonts.poppins(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600,
                              color: AppColors.secondary),
                          padding: EdgeInsets.zero,
                        ),
                      ],
                    );
            }),
          ],
        ));
  }

  Widget createLostSection() {
    return Form(
      key: _controller.formKeyLost,
      child: Obx(() {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            NewInputCard(
              label: "Lost Volume",
              showValidator: true,
              formatter: true,
              validatorMessage: "Please enter Lost Volume",
              controller: _controller.lostvolume,
              title: "Lost Volume In TON",
              height: 80,
            ),
            gap2,
            CustomDropDownWidget<CompetitorModel>(
              title: "Lost to Competitor ",
              suffixIconData: Icons.keyboard_arrow_down,
              getItemTAble: (ak) => ak.name ?? "",
              hintText: "Select Lost to Competitor ",
              isValidator: true,
              onSuffixIcon: () {},
              onChanged: (va) {
                _controller.competitorSelection(va!);
              },
              itemList: _controller.CompetitorList.value ?? [],
              selectedItem: _controller.selectedCompetitor.value,
            ),
            gap2,
            Obx(() {
              final selectedCompetitor = _controller.selectedCompetitor.value;
              final isOther =
                  selectedCompetitor?.name?.toLowerCase() == "others";
              return isOther
                  ? Column(
                      children: [
                        NewInputCard(
                          label: "Enter other brand name",
                          validatorMessage: "Enter other brand here",
                          controller: _controller.othercompetitor.value,
                          title: "Others",
                          height: 80,
                        ),
                        gap2,
                      ],
                    )
                  : const SizedBox.shrink(); // Don't show anything
            }),
            NewInputCard(
              label: "Enter reason",
              showValidator: true,
              validatorMessage: "Enter reason here",
              controller: _controller.lostreason,
              title: "Reason for Lost",
              height: 80,
            ),
            gap2,
          ],
        );
      }),
    );
  }

  // List<Widget> _buildTataTisconSection() {
  //   return [
  //     for (int i = 0; i < _controller.currentDetails.length; i++) ...[
  //       Row(
  //         children: [
  //           Expanded(
  //             flex: 2,
  //             child: Obx(() {
  //               return CustomDropDownWidget<ProductDetail>(
  //                 title: "Types",
  //                 isReadOnly: true,
  //                 suffixIconData: Icons.keyboard_arrow_down,
  //                 getItemTAble: (ak) => ak.typeName ?? "",
  //                 hintText: _controller.currentDetails[i].typeName,
  //                 onSuffixIcon: () {},
  //                 onChanged: (va) {},
  //                 itemList: const [],
  //                 selectedItem: _controller.currentDetails[i],
  //               );
  //             }),
  //           ),
  //           SizedBox(width: AppSpacings.marginWidth),
  //           Expanded(
  //             flex: 2,
  //             child: NewInputCard(
  //               label: "0 Ton",
  //               showValidator: true,
  //               formatter: true,
  //               readOnly: true,
  //               textInputFormatter: [
  //                 FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*$')),
  //               ],
  //               validatorMessage: "Please enter quantity",
  //               controller: TextEditingController(
  //                 text: _controller.currentDetails[i].quantity.toString(),
  //               ),
  //               title: "Quantity in Ton",
  //               height: 80,
  //               validator: (value) => null,
  //             ),
  //           ),
  //           SizedBox(width: AppSpacings.marginWidth),
  //           Padding(
  //             padding: EdgeInsets.only(top: 25.h),
  //             child: AppcustomRoundIconWidegt(
  //               size: 42,
  //               backgroundColor: AppColors.secondary,
  //               icon: Icons.remove,
  //               iconColor: AppColors.white,
  //               onTap: () {
  //                 _controller.removeMoreitem(i);
  //               },
  //             ),
  //           ),
  //         ],
  //       ),
  //       gap2,
  //       NewInputCard(
  //         label: "",
  //         showValidator: true,
  //         readOnly: true,
  //         title: "Price",
  //         validatorMessage: "",
  //         textInputFormatter: [
  //           FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*$')),
  //         ],
  //         controller: TextEditingController(
  //           text: _controller.currentDetails[i].rate.toString(),
  //         ),
  //         height: 80,
  //       ),
  //       gap2,
  //     ],

  //     // Add new type + quantity row
  //     Row(
  //       children: [
  //         Obx(() {
  //           return Expanded(
  //             flex: 2,
  //             child: CustomDropDownWidget<ProductDetail>(
  //               title: "Types",
  //               suffixIconData: Icons.keyboard_arrow_down,
  //               getItemTAble: (ak) => ak.typeName ?? "",
  //               hintText: "",
  //               isValidator: true,
  //               onSuffixIcon: () {},
  //               onChanged: (va) {
  //                 _controller.singleTypeSelection(va);
  //               },
  //               itemList: _controller.productTypeList.value,
  //               selectedItem: _controller.productypes.value,
  //             ),
  //           );
  //         }),
  //         SizedBox(width: AppSpacings.marginWidth),
  //         Expanded(
  //           flex: 2,
  //           child: NewInputCard(
  //             label: "",
  //             showValidator: true,
  //             password: false,
  //             validatorMessage: "Please enter quantity",
  //             formatter: true,
  //             textInputFormatter: [
  //               FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*$')),
  //             ],
  //             controller: _controller.quantityController,
  //             title: "Quantity In Ton",
  //             height: 80,
  //             onChange: (va) {
  //               _controller.totalRateAndAmount(_controller.OrderItemList);
  //             },
  //           ),
  //         ),
  //         SizedBox(width: AppSpacings.marginWidth),
  //         Padding(
  //           padding: EdgeInsets.only(top: 25.h),
  //           child: AppcustomRoundIconWidegt(
  //             size: 42,
  //             backgroundColor: AppColors.secondary,
  //             icon: Icons.add,
  //             iconColor: AppColors.white,
  //             onTap: () {
  //               _controller.addMoreitem();
  //             },
  //           ),
  //         ),
  //       ],
  //     ),
  //     gap2,
  //     NewInputCard(
  //       label: "Enter Price",
  //       showValidator: true,
  //       formatter: true,
  //       validatorMessage: "Enter Price",
  //       textInputFormatter: [
  //         FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*$')),
  //       ],
  //       controller: _controller.singleRate.value,
  //       title: "Price",
  //       height: 80,
  //       onChange: (va) {
  //         _controller.totalRateAndAmount(_controller.OrderItemList);
  //       },
  //     ),
  //     gap2,
  //     Divider(color: AppColors.secondary),
  //   ];
  // }

  // Widget mainStablAdditionProduct() {
  //   return Form(
  //     key: _controller.formKey1,
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         AppTexts.fw4fz4("Product Type and Quantity",
  //             fontWeight: FontWeight.w500, fontSize: 16.sp),
  //         gap2,
  //         AppTexts.fw4fz4(
  //             "Select the type and quantity, then enter the amount to book your order.",
  //             color: AppColors.secondaryLightText),
  //         gap2,
  //         Obx(() {
  //           return CustomDropDownWidget<ProductModel>(
  //             isValidator: true,
  //             title: "Product Category",
  //             suffixIconData: Icons.keyboard_arrow_down,
  //             getItemTAble: (ak) => ak.productName ?? "",
  //             hintText: "Select product category",
  //             onSuffixIcon: () {},
  //             onChanged: (va) {
  //               _controller.ProductSelection(va!);
  //             },
  //             itemList: _controller.productList.value,
  //             selectedItem: _controller.products.value,
  //           );
  //         }),
  //         gap2,
  //         for (int i = 0; i < _controller.currentDetails!.length; i++) ...[
  //           Row(
  //             children: [
  //               Expanded(
  //                 flex: 2,
  //                 child: Obx(() {
  //                   return CustomDropDownWidget<ProductDetail>(
  //                     title: "Type",
  //                     isReadOnly: true,
  //                     suffixIconData: Icons.keyboard_arrow_down,
  //                     getItemTAble: (ak) => ak.typeName ?? "",
  //                     hintText: _controller.currentDetails![i].typeName,
  //                     onSuffixIcon: () {},
  //                     onChanged: (va) {},
  //                     itemList: const [],
  //                     selectedItem: _controller.currentDetails![i],
  //                   );
  //                 }),
  //               ),
  //               SizedBox(
  //                 width: AppSpacings.marginWidth,
  //               ),
  //               Expanded(
  //                 flex: 2,
  //                 child: NewInputCard(
  //                   label: "25 Ton",
  //                   showValidator: true,
  //                   formatter: true,
  //                   readOnly: true,
  //                   textInputFormatter: [
  //                     FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*$')),
  //                   ],
  //                   validatorMessage: "Please enter quantity",
  //                   controller: TextEditingController(
  //                       text:
  //                           _controller.currentDetails![i].quantity.toString()),
  //                   title: "Quantity in Ton",
  //                   height: 80,
  //                   validator: (value) {
  //                     return null;
  //                   },
  //                 ),
  //               ),
  //               SizedBox(
  //                 width: AppSpacings.marginWidth,
  //               ),
  //               Padding(
  //                 padding: EdgeInsets.only(top: 25.h),
  //                 child: AppcustomRoundIconWidegt(
  //                   size: 42,
  //                   backgroundColor: AppColors.secondary,
  //                   icon: Icons.remove,
  //                   iconColor: AppColors.white,
  //                   onTap: () {
  //                     _controller.removeMoreitem(i);
  //                     // setState(() {});
  //                   },
  //                 ),
  //               ),
  //             ],
  //           ),
  //           gap2,
  //           NewInputCard(
  //             label: "",
  //             showValidator: true,
  //             readOnly: true,
  //             validatorMessage: "",
  //             textInputFormatter: [
  //               FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*$')),
  //             ],
  //             controller: TextEditingController(
  //                 text: _controller.currentDetails![i].rate.toString()),
  //             title: "Price",
  //             height: 80,
  //           ),
  //           gap2,
  //         ],
  //         Row(
  //           children: [
  //             Obx(() {
  //               return Expanded(
  //                   flex: 2,
  //                   child: CustomDropDownWidget<ProductDetail>(
  //                     title: "Types",
  //                     suffixIconData: Icons.keyboard_arrow_down,
  //                     getItemTAble: (ak) => ak.typeName ?? "",
  //                     hintText: "",
  //                     isValidator: true,
  //                     onSuffixIcon: () {},
  //                     onChanged: (va) {
  //                       _controller.singleTypeSelection(va);
  //                     },
  //                     itemList: _controller.productTypeList.value,
  //                     selectedItem: _controller.productypes.value,
  //                   ));
  //             }),
  //             SizedBox(
  //               width: AppSpacings.marginWidth,
  //             ),
  //             Expanded(
  //               flex: 2,
  //               child: NewInputCard(
  //                 label: "",
  //                 showValidator: true,
  //                 password: false,
  //                 validatorMessage: "Please enter quantity",
  //                 formatter: true,
  //                 textInputFormatter: [
  //                   FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*$')),
  //                 ],
  //                 controller: _controller.quantityController,
  //                 title: "Quantity In Ton",
  //                 height: 80,
  //                 onChange: (va) {
  //                   _controller.totalRateAndAmount(_controller.OrderItemList);
  //                 },
  //               ),
  //             ),
  //             SizedBox(
  //               width: AppSpacings.marginWidth,
  //             ),
  //             Padding(
  //               padding: EdgeInsets.only(top: 25.h),
  //               child: AppcustomRoundIconWidegt(
  //                 size: 42,
  //                 backgroundColor: AppColors.secondary,
  //                 icon: Icons.add,
  //                 iconColor: AppColors.white,
  //                 onTap: () {
  //                   _controller.addMoreitem();
  //                   setState(() {});
  //                 },
  //               ),
  //             ),
  //           ],
  //         ),
  //         gap2,
  //         NewInputCard(
  //           label: "Price",
  //           showValidator: true,
  //           formatter: true,
  //           validatorMessage: "Enter Price",
  //           textInputFormatter: [
  //             FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*$')),
  //           ],
  //           controller: _controller.singleRate.value,
  //           title: "Price",
  //           height: 80,
  //           onChange: (va) {
  //             _controller.totalRateAndAmount(_controller.OrderItemList);
  //           },
  //         ),
  //         gap2,
  //         Divider(
  //           color: AppColors.secondary,
  //         ),
  //       ],
  //     ),
  //   );
  // }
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
