import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/utils/app_formatter.dart';
import 'package:prabhusteels/core/utils/common_function.dart';
import 'package:prabhusteels/core/utils/durashine_proct_section.dart';
import 'package:prabhusteels/core/utils/tata_wiron_productSec.dart';
import 'package:prabhusteels/core/utils/total_sum_sec.dart';
import 'package:prabhusteels/core/widgets/app_button.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/core/widgets/custom_dropdown.dart';
import 'package:prabhusteels/core/widgets/dealer_name_search.dart';
import 'package:prabhusteels/core/widgets/new_input_card.dart';
import 'package:prabhusteels/core/widgets/rowTexts_common.dart';
import 'package:prabhusteels/Core/widgets/curvedbox_greycolor.dart';
import 'package:prabhusteels/Se/core/network/custom_row_checked_box.dart';
import 'package:prabhusteels/Se/feature/create_lead/model/model_district.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_product.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_creditdays.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_paymentterm.dart';
import 'package:prabhusteels/core/widgets/attachment/custom_attachment_widget.dart';
import 'package:prabhusteels/Se/feature/dealer_visit/model/model_purposeofvisit.dart';
import 'package:prabhusteels/Se/feature/influencer_visit/model/model_leadtype.dart';
import 'package:prabhusteels/Se/feature/influencer_visit/model/model_leadstatus.dart';
import 'package:prabhusteels/Se/feature/dealer_visit/model/competitor_model.dart';
import 'package:prabhusteels/Se/feature/influencer_visit/model/model_typeofinfluencer.dart';
import 'package:prabhusteels/Se/feature/influencer_visit/controller/create_Influencer_visit_controller.dart';

class CreateInfluenceerVisitScreen extends StatefulWidget {
  const CreateInfluenceerVisitScreen({super.key});
  static const routeName = "/createInfluenceerVisitScreen";
  @override
  State<CreateInfluenceerVisitScreen> createState() =>
      CreateInfluenceerVisitScreenState();
}

class CreateInfluenceerVisitScreenState
    extends State<CreateInfluenceerVisitScreen> {
  final CreateInfluencerVisit_Controller _controller =
      Get.find<CreateInfluencerVisit_Controller>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.white,
        body: SafeArea(
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          CusttomCommonAppBAr(
            appBArName: "Create Influencer Visit",
          ),
          Obx(() {
            return Expanded(
                child: SingleChildScrollView(
              child: Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: AppSpacings.marginWidth,
                      vertical: AppSpacings.marginHeight),
                  child: Form(
                    key: _controller.formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Column(
                          children: [
                            NewInputCard(
                              label: "Enter Influencer name ",
                              showValidator: true,
                              validatorMessage: "Enter Influencer Name ",
                              controller: _controller.InfluencerNameController,
                              title: "Influencer Name ",
                              height: 80,
                            ),
                            gap2,
                            NewInputCard(
                              label: "Enter phone ",
                              showValidator: true,
                              validatorMessage:
                                  "Enter a valid 10-digit phone number",
                              controller: _controller.PhoneController,
                              title: "Phone ",
                              height: 80,
                              formatter: true,
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return "Enter Phone Number";
                                }
                                if (value.trim().length != 10) {
                                  return "Phone number must be exactly 10 digits";
                                }
                                return null;
                              },
                            ),
                            gap2,
                            NewInputCard(
                              label: "Enter place ",
                              showValidator: true,
                              validatorMessage: "Enter Place ",
                              controller: _controller.PlaceController,
                              title: "Place ",
                              height: 80,
                            ),
                            gap2,
                            CustomDropDownWidget<ModelTypeofInfluencer>(
                              title: "Type of Influencer ",
                              isValidator: true,
                              suffixIconData: Icons.keyboard_arrow_down,
                              getItemTAble: (ak) => ak.name ?? "",
                              hintText: "Select influencer type ",
                              onSuffixIcon: () {},
                              onChanged: (va) {
                                _controller.TypeofInfluencerSelection(va!);
                              },
                              itemList: _controller.typeOfInfluencerList.value,
                              selectedItem: _controller.Typeofinfluencer.value,
                            ),
                            gap2,
                            CustomDropDownWidget<String>(
                              title: "Type of Visit ",
                              suffixIconData: Icons.keyboard_arrow_down,
                              getItemTAble: (ak) => ak,
                              hintText: "Select type of visit ",
                              isValidator: true,
                              onSuffixIcon: () {},
                              onChanged: (va) {
                                _controller.typeOfVisit.value = va ?? "";
                              },
                              itemList: const [
                                "Phone call",
                                "First Visit",
                                "Re-Visit"
                              ],
                              selectedItem: _controller.typeOfVisit.value,
                            ),
                            gap2,
                            CustomDropDownWidget<ModelPurposeofvisit>(
                              title: "Purpose of Visit",
                              isValidator: true,
                              suffixIconData: Icons.keyboard_arrow_down,
                              getItemTAble: (ak) => ak.purpose ?? "",
                              hintText: "Select purpose of visit",
                              onSuffixIcon: () {},
                              onChanged: (va) {
                                _controller.PurposevisitSelection(va!);
                              },
                              itemList: _controller.purposeOfVisitList.value,
                              selectedItem: _controller.purposeofVisit.value,
                            ),
                            gap2,
                            CustomDropDownWidget<ModelDistrict>(
                              title: "District ",
                              isValidator: true,
                              suffixIconData: Icons.keyboard_arrow_down,
                              getItemTAble: (ak) => ak.districtName ?? "",
                              hintText: "Select district",
                              onSuffixIcon: () {},
                              onChanged: (va) {
                                _controller.DistrictSelection(va!);
                              },
                              itemList: _controller.districtList.value,
                              selectedItem: _controller.district.value,
                            ),
                            gap2,
                            CustomDropDownWidget<ModelLeadType>(
                              title: "Lead Type ",
                              isValidator: true,
                              suffixIconData: Icons.keyboard_arrow_down,
                              getItemTAble: (ak) => ak.type ?? "",
                              hintText: "Select lead type ",
                              onSuffixIcon: () {},
                              onChanged: (va) {
                                _controller.LeadtypeSelection(va!);
                              },
                              itemList: _controller.leadTypeList.value,
                              selectedItem: _controller.leadtype.value,
                            ),
                            gap2,
                            NewInputCard(
                              label: "Enter current project ",
                              showValidator: true,
                              formatter: true,
                              validatorMessage: "Enter current project ",
                              controller:
                                  _controller.CurrentRunnigProjectController,
                              textInputFormatter: [
                                FilteringTextInputFormatter.allow(
                                    RegExp(r'^\d*\.?\d*$')),
                              ],
                              title: "Current Running Project ",
                              height: 80,
                            ),
                            gap2,
                            NewInputCard(
                              label: "Enter upcoming project ",
                              showValidator: true,
                              formatter: true,
                              validatorMessage: "Enter upcoming project ",
                              controller: _controller.UpcomingProjectController,
                              textInputFormatter: [
                                FilteringTextInputFormatter.allow(
                                    RegExp(r'^\d*\.?\d*$')),
                              ],
                              title: "Upcoming Project ",
                              height: 80,
                            ),
                            gap2,
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                AppTexts.fw4fz4(
                                  "Steel Used",
                                ),
                                SizedBox(
                                  height: 10.h,
                                ),
                                Obx(() {
                                  debugPrint(
                                      _controller.newOrderValues.toString());
                                  return Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      GridView.builder(
                                        itemCount:
                                            _controller.orderOptionsList.length,
                                        gridDelegate:
                                            SliverGridDelegateWithFixedCrossAxisCount(
                                          crossAxisCount: 3,
                                          crossAxisSpacing: 5.5.w,
                                          mainAxisSpacing: 1.w,
                                          mainAxisExtent: 40,
                                        ),
                                        shrinkWrap: true,
                                        physics:
                                            const NeverScrollableScrollPhysics(),
                                        itemBuilder: (context, index) {
                                          final label = _controller
                                              .orderOptionsList[index];
                                          return Align(
                                            alignment: Alignment.center,
                                            child: RoundCheckbox(
                                              text: label,
                                              selected: _controller
                                                  .newOrderValues
                                                  .contains(label),
                                              onChanged: () {
                                                if (_controller.newOrderValues
                                                    .contains(label)) {
                                                  _controller.newOrderValues
                                                      .remove(label);
                                                  if (label == "Others") {
                                                    _controller
                                                            .SteelNameController
                                                        .clear();
                                                  }
                                                } else {
                                                  _controller.newOrderValues
                                                      .add(label);
                                                }
                                                _controller.newOrderValues
                                                    .refresh();
                                                if (_controller.newOrderValues
                                                    .isNotEmpty) {
                                                  _controller.steelUsedError
                                                      .value = "";
                                                }
                                              },
                                            ),
                                          );
                                        },
                                      ),
                                      if (_controller.steelUsedError.isNotEmpty)
                                        Padding(
                                          padding:
                                              const EdgeInsets.only(top: 4.0),
                                          child: Text(
                                            _controller.steelUsedError.value,
                                            style: TextStyle(
                                              color: Colors.red,
                                              fontSize: 12,
                                            ),
                                          ),
                                        ),
                                    ],
                                  );
                                }),
                                gap2,
                                Obx(() {
                                  if (_controller.newOrderValues
                                      .contains("Others")) {
                                    return Column(
                                      children: [
                                        NewInputCard(
                                          label: "Enter Steel Name ",
                                          showValidator: true,
                                          textInputFormatter: [
                                            FilteringTextInputFormatter.allow(
                                                RegExp(r'^\d*\.?\d*$')),
                                          ],
                                          validatorMessage: "Enter Steel Name",
                                          controller:
                                              _controller.SteelNameController,
                                          title: "Others",
                                          height: 80,
                                        ),
                                        gap2,
                                      ],
                                    );
                                  }
                                  return SizedBox.shrink();
                                }),
                              ],
                            ),
                            NewInputCard(
                              label: "Enter total deal volume",
                              showValidator: true,
                              formatter: true,
                              textInputFormatter: [
                                FilteringTextInputFormatter.allow(
                                    RegExp(r'^\d*\.?\d*$')),
                              ],
                              validatorMessage: "Enter total deal volume",
                              controller: _controller.TotaldealVolumeContoller,
                              title: "Total Deal Volume ",
                              height: 80,
                            ),
                            gap2,
                            CustomDropDownWidget<ModelLeadstatus>(
                              title: "Lead Status ",
                              suffixIconData: Icons.keyboard_arrow_down,
                              getItemTAble: (ak) => ak.status ?? "",
                              hintText: "Status ",
                              onSuffixIcon: () {},
                              onChanged: (va) {
                                _controller.LeadStatuselection(va!);
                              },
                              itemList: _controller.leadStatusList.value,
                              selectedItem: _controller.leadstatus.value,
                            ),
                            gap2,
                            if (_controller.leadstatus.value?.status ==
                                "Follow Up") ...[
                              Form(
                                key: _controller.formKeyFollowUp,
                                child: Column(
                                  children: [
                                    PopUpDateFormField(
                                      format: DateFormat('dd/MM/yyyy'),
                                      controller: _controller
                                          .FollowupdateController.value,
                                      label: "New follow-up date",
                                      onSaved: (newValue) {},
                                      enable: true,
                                    ),
                                    gap2,
                                    NewInputCard(
                                      label: "Enter your reason here",
                                      validatorMessage: "Please enter reason",
                                      controller: _controller
                                          .ReasonforchangeController.value,
                                      title: "Reason for change",
                                      height: 90,
                                      maxLines: 3,
                                    ),
                                    gap2,
                                  ],
                                ),
                              )
                            ],
                            if (_controller.leadstatus.value?.status ==
                                "Won") ...[
                              Form(
                                  key: _controller.formKeyWon,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      DealersSector(
                                        title: "Assign to Dealer",
                                        maxSelection: 1,
                                        controller: _controller
                                            .dealerNameController.value,
                                        onChanged: (list) {
                                          _controller.dealerSelection(list[0]);
                                        },
                                        items: [],
                                      ),
                                      gap2,
                                      Obx(() {
                                        return CustomDropDownWidget<
                                            ModelPaymentterms>(
                                          title: "Payment Terms",
                                          isValidator: true,
                                          suffixIconData:
                                              Icons.keyboard_arrow_down,
                                          getItemTAble: (ak) =>
                                              ak.paymentTermsName ?? "",
                                          hintText: "Select payment terms",
                                          onSuffixIcon: () {},
                                          onChanged: (va) {
                                            _controller.PaymenttermSelection(
                                                va!);
                                          },
                                          itemList:
                                              _controller.paymentTermList.value,
                                          selectedItem:
                                              _controller.paymentterm.value,
                                        );
                                      }),
                                      Obx(() {
                                        if (_controller.paymentterm.value
                                                ?.paymentTermsId ==
                                            2) {
                                          return Column(
                                            children: [
                                              gap2,
                                              CustomDropDownWidget<
                                                  ModelCreditdays>(
                                                title: "Credit days",
                                                isValidator: true,
                                                suffixIconData:
                                                    Icons.keyboard_arrow_down,
                                                getItemTAble: (ak) =>
                                                    ak.creditDay ?? "",
                                                hintText: "Select credit days",
                                                onSuffixIcon: () {},
                                                onChanged: (va) {
                                                  debugPrint("value : $va");
                                                  _controller
                                                      .CreditdaysSelection(va!);
                                                },
                                                itemList: _controller
                                                    .creditDaysList.value,
                                                selectedItem: _controller
                                                    .creditdays.value,
                                              ),
                                            ],
                                          );
                                        } else {
                                          return Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              const SizedBox(height: 10),
                                              Obx(() {
                                                return ImageWrap(
                                                  images: _controller
                                                      .selectedImage.value,
                                                  onDelete: (index) {
                                                    _controller
                                                        .deleteSelectedImage(
                                                            index);
                                                    setState(() {});
                                                  },
                                                );
                                              }),
                                              CustomAttachmentWidget(
                                                onSelect: (va) {
                                                  debugPrint("the image $va");
                                                  _controller.addImages(va);
                                                  setState(() {});
                                                },
                                              ),
                                              const SizedBox(height: 20),
                                            ],
                                          );
                                        }
                                      }),
                                      gap1,
                                      Obx(() {
                                        debugPrint(
                                            "${_controller.isReadOnly.value}");
                                        return mainStablAdditionProduct();
                                      }),
                                      gap2,
                                      if (ProductUtils.isDurashineOrStructura(
                                          _controller.products.value
                                                  ?.productCode ??
                                              ""))
                                        ProductSummarySection(
                                          selectedProduct: _controller.products,
                                          totalPieces:
                                              _controller.totalQuantity,
                                          totalQuantity:
                                              _controller.totalQuantity,
                                          totalTonnage: _controller.totalTonage,
                                          totalAmount: _controller.totalAmount,
                                        )
                                      else
                                        Obx(() {
                                          return CommonCurvedContentContainer(
                                            backgroundColor: AppColors.primary,
                                            children: [
                                              rowTextsCommon(
                                                  "Total Quantity",
                                                "${_controller
                                                      .totalQuantity.value
                                                      .toString()} Ton",
                                                        rightTextStyle:
                                                    GoogleFonts.poppins(
                                                  fontSize: 14.sp,
                                                  fontWeight: FontWeight.w500,
                                                  color:
                                                      AppColors.secondary,
                                                ),),
                                              rowTextsCommon(
                                                "Total Amount",
                                                "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(_controller.totalAmount.value.toString())}",
                                                rightTextStyle:
                                                    GoogleFonts.poppins(
                                                  fontSize: 16.sp,
                                                  fontWeight: FontWeight.w500,
                                                  color:
                                                      AppColors.secondaryThem,
                                                ),
                                                padding: EdgeInsets.zero,
                                              ),
                                            ],
                                          );
                                        }),
                                      gap2,
                                    ],
                                  ))
                            ],
                            if (_controller.leadstatus.value?.status ==
                                "Lost") ...[
                              Form(
                                key: _controller.formKeyLost,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    NewInputCard(
                                      label: "Lost Volume",
                                      showValidator: true,
                                      formatter: true,
                                      textInputFormatter: [
                                        FilteringTextInputFormatter.allow(
                                            RegExp(r'^\d*\.?\d*$')),
                                      ],
                                      validatorMessage:
                                          "Please enter Lost Volume",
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
                                      itemList:
                                          _controller.competitorList.value ??
                                              [],
                                      selectedItem:
                                          _controller.selectedCompetitor.value,
                                    ),
                                    gap2,
                                    Obx(() {
                                      final selectedCompetitor =
                                          _controller.selectedCompetitor.value;
                                      final isOther = selectedCompetitor?.name
                                              ?.toLowerCase() ==
                                          "others";
                                      return isOther
                                          ? Column(
                                              children: [
                                                NewInputCard(
                                                  label:
                                                      "Enter other competitor",
                                                  validatorMessage:
                                                      "Enter other competitor",
                                                  controller: _controller
                                                      .otherCompetitor.value,
                                                  title: "Others",
                                                  height: 80,
                                                ),
                                                gap2,
                                              ],
                                            )
                                          : const SizedBox.shrink();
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
                                ),
                              )
                            ],
                            AppButton(
                              text: "Submit",
                              backgroundColor: AppColors.secondaryThem,
                              onPressed: () {
                                _controller.validateAndContinue();
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  )),
            ));
          }),
        ])));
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
                    _controller.ProductSelection(va!);
                  },
                  itemList: _controller.productList.value,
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

                // DurashineProductSection(
                //   //_controller: _controller,
                //   //productList: selectedProduct,
                //   productTypeState: _controller.productTypeState,
                //   valueClear: _controller.clearType,
                //   formKey: _controller.formKey2,
                //   OnRemovedPressed: (index) {
                //     _controller.removeMoreitem(index);
                //   },
                //   onAddPressed: () {
                //     _controller.addMoreQuantityitem();
                //   },
                //   // OnRemovedPressed: () {
                //   //   _controller.removeMoreitem(
                //   //       _controller.currentDetails.length - 1);
                //   // },
                //   itemList: _controller.currentDetails.value,
                //   id: selectedProduct?.productId.toString(),
                //   selectedProduct: _controller.productypes.value,
                //   productType: _controller.productType,

                //   productChanged: (va) {
                //     _controller.singleTypeSelection(va, 1);
                //   },
                //   piecesController: _controller.quantityController.value,
                //   pieceChanged: (va) {
                //     _controller.totalRateAndAmountDurashine(
                //         _controller.OrderItemList);
                //   },

                //   priceController: _controller.singleRate.value,
                //   priceChange: (va) {
                //     _controller.totalRateAndAmountDurashine(
                //         _controller.OrderItemList);
                //   },

                //   tonnageController: _controller.tonageController.value,
                //   tonnageChange: (va) {
                //     _controller.totalRateAndAmountDurashine(
                //         _controller.OrderItemList);
                //   },
                // )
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
  //           debugPrint(_controller.productsList.value);
  //           return CustomDropDownWidget<ProductModel>(
  //             isValidator: true,
  //             title: "Product Category",
  //             suffixIconData: Icons.keyboard_arrow_down,
  //             getItemTAble: (ak) => ak.productName ?? "",
  //             hintText: ""Select product category",",
  //             onSuffixIcon: () {},
  //             onChanged: (va) {
  //               _controller.ProductSelection(va!);
  //             },
  //             itemList: _controller.productsList.value,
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
  //                       text: _controller.currentDetails![i].count.toString()),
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
  //                 text: _controller.currentDetails![i].totalAmount.toString()),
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
