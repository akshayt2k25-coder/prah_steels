import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:prabhusteels/Core/widgets/app_texts.dart';
import 'package:prabhusteels/core/utils/common_function.dart';
import 'package:prabhusteels/core/utils/total_sum_sec.dart';
import 'package:prabhusteels/core/widgets/app_button.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/utils/app_formatter.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/core/widgets/rowTexts_common.dart';
import 'package:prabhusteels/core/widgets/custom_dropdown.dart';
import 'package:prabhusteels/core/widgets/new_input_card.dart';
import 'package:prabhusteels/core/widgets/curvedbox_greycolor.dart';
import 'package:prabhusteels/core/widgets/dealer_name_search.dart';
import 'package:prabhusteels/core/widgets/custom_borderArrowText.dart';
import 'package:prabhusteels/core/utils/durashine_proct_section.dart';
import 'package:prabhusteels/core/utils/tata_wiron_productSec.dart';
import 'package:prabhusteels/Se/feature/all_lead/view/basic_infomation.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_product.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_creditdays.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_paymentterm.dart';
import 'package:prabhusteels/Se/feature/all_lead/controller/won_lead_controller.dart';
import 'package:prabhusteels/core/widgets/attachment/custom_attachment_widget.dart';

class WonLeaddetailedScreen extends StatefulWidget {
  WonLeaddetailedScreen({super.key});
  static const routeName = "/wonleaddetailedscreen";
  @override
  State<WonLeaddetailedScreen> createState() => _WonLeaddetailedScreenState();
}

class _WonLeaddetailedScreenState extends State<WonLeaddetailedScreen> {
  late final _controller = Get.find<WonLeadController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Obx(() {
              return CusttomCommonAppBAr(
                  appBArName: _controller.customerName.value);
            }),
            Expanded(
                child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: AppSpacings.marginWidth,
                    vertical: AppSpacings.marginHeight),
                child: Obx(() {
                  return Form(
                    key: _controller.formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        rowTextsCommon(
                            padding: EdgeInsets.only(bottom: 10.h),
                            "Status",
                            "Date"),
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
                        Row(
                          children: [
                            Expanded(
                              child: BorderedTextArrowButton(
                                color: AppColors.lightred,
                                heading: "Basic information",
                                onTAp: () {
                                  Get.toNamed(BasicInfomationScreen.routeName);
                                },
                              ),
                            ),
                          ],
                        ),
                        gap2,
                        Divider(
                          color: AppColors.black,
                          thickness: .5,
                          height: 10,
                          indent: 10, // Left spacing
                          endIndent: 10, // Right spacing
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                        AppTexts.Subheading(
                          "Follow-Up Information",
                        ),
                        SizedBox(
                          height: 15.h,
                        ),
                        CommonCurvedContentContainer(
                          backgroundColor: AppColors.primary,
                          children: [
                            rowTextsCommon(
                                "Type of visit",
                                _controller.isEdit.value == true
                                    ? _controller
                                        .wonController.selectedTypeOfVisit.value
                                        .toString()
                                    : _controller
                                            .leadupdate.value.typeOfVisit ??
                                        "Nil"),
                            rowTextsCommon(
                                "Construction type",
                                _controller.isEdit.value == true
                                    ? _controller.wonController
                                        .selectedConstructionType.value
                                        .toString()
                                    : _controller.leadupdate.value
                                            .constructionType ??
                                        "Nil"),
                            if ((_controller.leadupdate.value
                                        .constructiontypename ??
                                    "")
                                .isNotEmpty)
                              rowTextsCommon(
                                "Other Construction Type",
                                _controller.isEdit.value == true
                                    ? _controller
                                            .wonController
                                            .constructionTypeOtherController
                                            .text ??
                                        "Nil"
                                    : _controller.leadupdate.value
                                            .constructiontypename ??
                                        "Nil",
                              ),
                            rowTextsCommon(
                                "Stage of construction",
                                _controller.isEdit.value == true
                                    ? _controller.wonController
                                        .selectedStageOfConstruction.value
                                        .toString()
                                    : _controller.leadupdate.value
                                            .stageOfConstruction ??
                                        "Nil"),
                            rowTextsCommon(
                                "Lead Score",
                                _controller.isEdit.value == true
                                    ? _controller
                                        .wonController.selectedLeadScore.value
                                        .toString()
                                    : _controller.leadupdate.value.leadScore ??
                                        "Nil"),
                            rowTextsCommon(
                                "Source",
                                _controller.isEdit.value == true
                                    ? _controller
                                        .wonController.selectedLeadSource.value
                                        .toString()
                                    : _controller.leadupdate.value.leadSource ??
                                        "Nil"),
                            if ((_controller.isEdit.value
                                        ? _controller.wonController
                                            .selectedLeadSource.value
                                            .toString()
                                        : _controller
                                            .leadupdate.value.leadSource) !=
                                    "Own" &&
                                (_controller.isEdit.value
                                        ? _controller.wonController
                                            .selectedLeadSource.value
                                            .toString()
                                        : _controller
                                            .leadupdate.value.leadSource) !=
                                    "Dealer")
                              rowTextsCommon(
                                "Source Name",
                                _controller.isEdit.value
                                    ? _controller.wonController
                                        .sourceNameController.value.text
                                    : _controller.leadupdate.value.sourceName ??
                                        "Nil",
                              ),
                            if (_controller.leadupdate.value.leadSource ==
                                "Dealer")
                              rowTextsCommon(
                                "Dealer Name",
                                _controller.isEdit.value
                                    ? _controller.wonController.dealerController
                                        .value.text
                                    : _controller.leadupdate.value.dealerName ??
                                        "Nil",
                              ),
                            rowTextsCommon(
                              "Total Deal volume",
                              "${AppFormatter.formatNumberFromStringtoDoblewithComas((double.tryParse(_controller.viewlead.value.currentDealVolume.toString()) ?? 0) != 0 ? (double.tryParse(_controller.viewlead.value.totalDealVolume.toString())?.toStringAsFixed(2) ?? "0") : _controller.leadupdate.value.totalDealVolume.toString())} Ton",
                              rightTextStyle: GoogleFonts.poppins(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w600,
                                color: AppColors.secondary,
                              ),
                            ),
                            Column(
                              children: [
                                ...[
                                  _controller.viewlead.value.wonVolume !=
                                              null &&
                                          _controller
                                                  .viewlead.value.wonVolume! >
                                              0
                                      ? rowTextsCommon(
                                          "Won Volume",
                                          "${AppFormatter.formatNumberFromStringtoDoblewithComas(
                                            _controller.viewlead.value.wonVolume
                                                .toString(),
                                          )} Ton",
                                          rightTextStyle: GoogleFonts.poppins(
                                            fontSize: 12.sp,
                                            fontWeight: FontWeight.w600,
                                            color: AppColors.secondary,
                                          ),
                                        )
                                      : const SizedBox.shrink(),
                                  _controller.viewlead.value.lostV != null &&
                                          _controller.viewlead.value.lostV! > 0
                                      ? rowTextsCommon(
                                          "Lost Volume",
                                          "${AppFormatter.formatNumberFromStringtoDoblewithComas(
                                            _controller.viewlead.value.lostV
                                                .toString(),
                                          )} Ton",
                                          rightTextStyle: GoogleFonts.poppins(
                                            fontSize: 12.sp,
                                            fontWeight: FontWeight.w600,
                                            color: AppColors.secondary,
                                          ),
                                        )
                                      : const SizedBox.shrink(),
                                  if (_controller.BalanceVolume != 0) ...[
                                    rowTextsCommon(
                                      "Balance Deal volume",
                                      "${AppFormatter.formatNumberFromStringtoDoblewithComas("${_controller.BalanceVolume.value.toString()}")} Ton",
                                      rightTextStyle: GoogleFonts.poppins(
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.secondary,
                                      ),
                                      padding: EdgeInsets.zero,
                                    ),
                                  ],
                                ],
                              ],
                            )
                          ],
                        ),
                        gap2,
                        AppTexts.Subheading(
                          "Update Follow-Up Information",
                        ),
                        gap2,
                        greyContentText(
                          "Update the form and fields to follow up on this lead.",
                        ),
                        gap2,
                        DealersSector(
                          title: "Assign to Dealer ",
                          maxSelection: 1,
                          controller: _controller.dealerController.value,
                          onChanged: (list) {
                            _controller.delealerSelection(list[0]);
                          },
                          items: [],
                        ),
                        gap2,
                        Obx(() {
                          return NewInputCard(
                            controller: TextEditingController(
                                text: _controller.delearModel.value.dealerName),
                            title: "Dealer Code",
                            readOnly: true,
                          );
                        }),
                        gap2,
                        Obx(() {
                          return NewInputCard(
                            controller: TextEditingController(
                                text: _controller.delearModel.value.phone),
                            title: "Phone",
                            readOnly: true,
                          );
                        }),
                        gap2,
                        Builder(builder: (context) {
                          return NewInputCard(
                            controller: TextEditingController(
                                text: _controller.delearModel.value.address),
                            title: "Address",
                            readOnly: true,
                          );
                        }),
                        gap2,
                        gap2,
                        Obx(() {
                          return CustomDropDownWidget<ModelPaymentterms>(
                            title: "Payment Terms ",
                            isValidator: true,
                            suffixIconData: Icons.keyboard_arrow_down,
                            getItemTAble: (ak) => ak.paymentTermsName ?? "",
                            hintText: "Select payment terms",
                            onSuffixIcon: () {},
                            onChanged: (va) {
                              debugPrint("value : $va");
                              _controller.selectpaymentterm(va!);
                            },
                            itemList: _controller.paymenttermlist.value,
                            selectedItem: _controller.paymentterm.value,
                          );
                        }),
                        Obx(() {
                          if (_controller.paymentterm.value?.paymentTermsId ==
                              2) {
                            return Column(
                              children: [
                                gap2,
                                CustomDropDownWidget<ModelCreditdays>(
                                  title: "Credit days ",
                                  isValidator: true,
                                  suffixIconData: Icons.keyboard_arrow_down,
                                  getItemTAble: (ak) => ak.creditDay ?? "",
                                  hintText: "Select credit days",
                                  onSuffixIcon: () {},
                                  onChanged: (va) {
                                    debugPrint("value : $va");
                                    _controller.selectcreditdays(va!);
                                  },
                                  itemList: _controller.creditdayslist.value,
                                  selectedItem: _controller.creditdays.value,
                                ),
                              ],
                            );
                          } else {
                            return const SizedBox();
                          }
                        }),
                        Obx(() {
                          debugPrint(_controller
                              .paymentterm.value?.paymentTermsId
                              .toString());
                          if (_controller.paymentterm.value?.paymentTermsId !=
                              2) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                gap1,
                                Obx(() {
                                  return ImageWrap(
                                    images: _controller.selectedImage.value,
                                    onDelete: (index) {
                                      _controller.deleteSelectedImage(index);
                                      setState(() {});
                                    },
                                  );
                                }),
                                gap1,
                                CustomAttachmentWidget(
                                  onSelect: (va) {
                                    debugPrint("the image : $va");
                                    _controller.addImages(va);
                                    setState(() {});
                                  },
                                ),
                              ],
                            );
                          } else {
                            return SizedBox();
                          }
                        }),
                        gap1,
                        mainStablAdditionProduct(),
                        gap2,
                        ProductSummarySection(
                          selectedProduct: _controller.products,
                          totalQuantity: _controller.totalQuantity,
                          totalPieces: _controller.totalQuantity,
                          totalTonnage: _controller.totalTonage,
                          totalAmount: _controller.totalAmount,
                        ),
                        gap2,
                        AppButton(
                          text: "Continue",
                          backgroundColor: AppColors.secondaryThem,
                          onPressed: () {
                            _controller.continuePress();
                          },
                        ),
                      ],
                    ),
                  );
                }),
              ),
            ))
          ],
        ),
      ),
    );
  }

  Widget mainStablAdditionProduct() {
    return Form(
      key: _controller.formKey1,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppTexts.Subheading("Product Type and Quantity"),
          gap2,
          AppTexts.fw4fz4(
            "Select the type and quantity, then enter the amount to book your order.",
            color: AppColors.secondaryLightText,
          ),
          gap2,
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
                    _controller.selectProduct(va!);
                  },
                  itemList: _controller.productsList.value,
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
                    productType: _controller.productTypes,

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

                    tonnageController: _controller.tonnageController.value,
                    tonnageChange: (va, index) {
                      _controller.currentDetails[index] =
                          _controller.currentDetails[index].copyWith(
                        tonnage: num.tryParse(va),
                      );
                      _controller.totalRateAndAmountDurashine(
                          _controller.OrderItemList);
                    },
                  )

                // Conditionally render Tata Tiscon section
                // if (ProductUtils.isTataTisconOrWiron(
                //     selectedProduct?.productCode ?? ""))
                //   ..._buildTataTisconSection()
                // else
                //   DurashineProductSectionLead(
                //     productTypeState: _controller.productTypeState,
                //     isPriceAssign:
                //         Variables.chooseType == "Dealer" ? false : true,
                //     formKey: _controller.formKey2,
                //     onAddPressed: () {
                //       _controller.addMoreQuantityitem();
                //     },
                //     OnRemovedPressed: (i) {
                //       _controller.removeMoreItem(i);
                //     },
                //     itemList: _controller.currentDetails.value,
                //     id: selectedProduct?.productId.toString(),
                //     selectedProduct: _controller.productypes.value,
                //     productType: _controller.productypesController,
                //     productChanged: (va) {
                //       _controller.singleTypeSelection(va);
                //     },
                //     piecesController: _controller.quantityController,
                //     pieceChanged: (va) {
                //       _controller.totalRateAndAmountDurashine(
                //           _controller.OrderItemList);
                //     },
                //     priceController: _controller.singleRate.value,
                //     priceChange: (va) {
                //       _controller.totalRateAndAmountDurashine(
                //           _controller.OrderItemList);
                //     },
                //     tonnageController: _controller.tonnageController.value,
                //     tonnageChange: (va) {
                //       _controller.totalRateAndAmountDurashine(
                //           _controller.OrderItemList);
                //     },
                //   )
              ],
            );
          }),
        ],
      ),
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
  //               hintText: "Select",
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
  //             label: "Enter Quantity",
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
}
