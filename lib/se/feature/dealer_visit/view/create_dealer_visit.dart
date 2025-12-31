import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/Variables.dart';
import 'package:prabhusteels/core/utils/total_sum_sec.dart';
import 'package:prabhusteels/core/widgets/app_button.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/core/utils/common_function.dart';
import 'package:prabhusteels/core/widgets/new_input_card.dart';
import 'package:prabhusteels/core/widgets/textfield_search.dart';
import 'package:prabhusteels/core/widgets/custom_dropdown.dart';
import 'package:prabhusteels/core/widgets/dealer_name_search.dart';
import 'package:prabhusteels/core/utils/tata_wiron_productSec.dart';
import 'package:prabhusteels/core/utils/durashine_proct_section.dart';
import 'package:prabhusteels/Se/core/network/custom_row_checked_box.dart';
import 'package:prabhusteels/Se/feature/dealer_visit/model/model_brand.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_product.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_vehicle.dart';
import 'package:prabhusteels/Se/feature/dealer_visit/model/model_typeofitem.dart';
import 'package:prabhusteels/Se/feature/create_lead/model/model_customertype.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_creditdays.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_ordertype.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_paymentterm.dart';
import 'package:prabhusteels/core/widgets/attachment/custom_attachment_widget.dart';
import 'package:prabhusteels/Se/feature/dealer_visit/model/model_purposeofvisit.dart';
import 'package:prabhusteels/Se/feature/dealer_visit/controller/create_dealer_visit_controller.dart';

class CreateDealerVisitScreen extends StatefulWidget {
  const CreateDealerVisitScreen({super.key});
  static const routeName = "/createDealerVisitScreen";
  @override
  State<CreateDealerVisitScreen> createState() =>
      CreateDealerVisitScreenState();
}

class CreateDealerVisitScreenState extends State<CreateDealerVisitScreen> {
  final CreateDealerVisit_Controller _controller =
      Get.find<CreateDealerVisit_Controller>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.white,
        body: SafeArea(
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          CusttomCommonAppBAr(
            appBArName: "Create Dealer Visits",
          ),
          Expanded(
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
                      DealersSector(
                        controller: _controller.dealerNameController.value,
                        title: "Dealer name",
                        maxSelection: 1,
                        valueClear: () {
                          _controller.dealerAssignValueClear();
                        },
                        onChanged: (list) {
                          _controller.dealercodeController.value.clear();
                          _controller.districtController.value.clear();
                          _controller.areasalesofficerController.value.clear();
                          _controller.dealerSelection(list[0]);
                        },
                        items: [],
                      ),
                      gap2,
                      NewInputCard(
                        label: "Auto-filled based on dealer name",
                        readOnly: true,
                        validatorMessage:
                            "Dealer code will be auto-filled after selecting a dealer.",
                        controller: _controller.dealercodeController.value,
                        title: "Dealer code",
                        height: 80,
                      ),
                      gap2,
                      NewInputCard(
                        label: "Auto-filled based on dealer name",
                        readOnly: true,
                        validatorMessage:
                            "District will be auto-filled after selecting a dealer.",
                        controller: _controller.districtController.value,
                        title: "District",
                        height: 80,
                      ),
                      gap2,
                      Obx(() {
                        return NewInputCard(
                          label: "Auto-filled based on dealer name",
                          readOnly: true,
                          validatorMessage:
                              "Aso will be auto-filled after selecting a dealer.",
                          controller:
                              _controller.areasalesofficerController.value,
                          title: "Area sales officer",
                          height: 80,
                        );
                      }),
                      gap2,
                      Obx(() {
                        return CustomDropDownWidget<ModelPurposeofvisit>(
                          title: "Purpose of visit",
                          isValidator: true,
                          suffixIconData: Icons.keyboard_arrow_down,
                          getItemTAble: (ak) => ak.purpose ?? "",
                          hintText: "Select Purpose of visit",
                          onSuffixIcon: () {},
                          onChanged: (va) {
                            _controller.PurposevisitSelection(va!);
                          },
                          itemList: _controller.purposeofVisitList.value,
                          selectedItem: _controller.purposeofVisit.value,
                        );
                      }),
                      gap2,
                      Obx(() {
                        if (_controller.purposeofVisit.value?.purposeId == 1) {
                          return giftMarketigSecTwo();
                        } else if (_controller
                                .purposeofVisit.value?.purposeId ==
                            2) {
                          return stockTakingSecTwo();
                        } else if (_controller
                                .purposeofVisit.value?.purposeId ==
                            3) {
                          return casualTypeVisit();
                        } else if (_controller
                                .purposeofVisit.value?.purposeId ==
                            4) {
                          return orderTaking();
                        } else {
                          return SizedBox();
                        }
                      }),
                      gap2,
                      AppButton(
                        text: "Submit",
                        backgroundColor: AppColors.secondaryThem,
                        onPressed: () {
                          _controller.validateAndContinue();
                        },
                      )
                    ],
                  ),
                )),
          )),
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
                    _controller.productSelection(va!);
                    debugPrint(
                        "Product Name : ${selectedProduct?.productName}");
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
                        print("va : $va");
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
                    productCode: selectedProduct?.productCode ?? "",

                    productChanged: (va, i) {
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

  Widget giftMarketigSecTwo() {
    return Form(
      key: _controller.formKeyGift,
      child: Obx(() {
        return Column(
          children: [
            CustomDropDownWidget<Modeltypeofitems>(
              title: "Type of item ",
              isValidator: true,
              suffixIconData: Icons.keyboard_arrow_down,
              getItemTAble: (ak) => ak.type ?? "",
              hintText: "Select item ",
              onSuffixIcon: () {},
              onChanged: (va) {
                debugPrint("Type of item : $va");
                _controller.TypeofitemSelection(va!);
              },
              itemList: _controller.TypeofitemList.value,
              selectedItem: _controller.Typeofitem.value,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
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
                    debugPrint("the image : $va");
                    _controller.addImages(va);
                    setState(() {});
                  },
                ),
                const SizedBox(height: 20),
              ],
            ),
            NewInputCard(
              label: "Enter your remarks here",
              validatorMessage: "Please enter remarks",
              controller: _controller.RemarksController,
              title: "Remarks ",
              height: 90,
              maxLines: 3,
            ),
          ],
        );
      }),
    );
  }

  Widget stockTakingSecTwo() {
    return Obx(() {
      return Form(
        key: _controller.formKeyStock,
        child: Column(
          children: [
            Obx(() {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: _controller.stocks.value.asMap().entries.map((entry) {
                  int index = entry.key;
                  var stock = entry.value;
                  return GestureDetector(
                    onTap: () {
                      debugPrint("Tapped index: $index");
                    },
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AppTexts.heading(
                              "Stock",
                              color: AppColors.secondary.withOpacity(.7),
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w500,
                            ),
                            Spacer(),
                            TextButton.icon(
                              onPressed: () {
                                _controller.stocks.removeAt(index);
                                _controller.stocks.refresh();
                              },
                              label: Text(
                                "Remove",
                                style:
                                    TextStyle(color: AppColors.secondaryThem),
                              ),
                            ),
                          ],
                        ),
                        gap,
                        //             // stock.type = "tata";
                        //             // _controller.stocks.value[index]=_controller.stocks.value[index].copyWith(type: stock.type  )
                        //             debugPrint("TATA selected at index $index");
                        //           },
                        //         )),
                        //           onChanged: () {
                        //             // _controller.brandcheckbox.value =
                        //             //     "other_brands";
                        //             debugPrint(
                        //                 "Other Brands selected at index $index");
                        //           },
                        //         )),
                        //   ],
                        // ),
                        Column(
                          children: [
                            Obx(() => RoundCheckbox(
                                  text: "TATA",
                                  validater:
                                      _controller.checkBoxValidator.value,
                                  selected: stock.type == "TATA",
                                  onChanged: () {
                                    stock.type = "TATA";
                                    debugPrint("TATA selected at index $index");
                                  },
                                )),
                            gap1,
                            Obx(() => RoundCheckbox(
                                  text: "Other Brands",
                                  validater:
                                      _controller.checkBoxValidator.value,
                                  selected: stock.type == "Other Brands",
                                  onChanged: () {
                                    stock.type = "Other Brands";
                                    debugPrint(
                                        "Other Brands selected at index $index");
                                  },
                                )),
                            gap2,
                            stock.type == "Other Brands"
                                ? Column(
                                    children: [
                                      NewInputCard(
                                        label: "",
                                        showValidator: true,
                                        readOnly: true,
                                        password: false,
                                        validatorMessage:
                                            "Please enter brand name",
                                        formatter: false,
                                        controller: TextEditingController(
                                            text: stock.brand),
                                        title: "Other Brands",
                                        fontsize: 13.sp,
                                        height: 80,
                                        onChange: (va) {},
                                      ),
                                      gap2,
                                    ],
                                  )
                                : const SizedBox.shrink(),
                          ],
                        ),
                        NewInputCard(
                          label: "",
                          showValidator: true,
                          password: false,
                          readOnly: true,
                          validatorMessage: "Please enter quantity",
                          formatter: true,
                          textInputFormatter: [
                            FilteringTextInputFormatter.allow(
                                RegExp(r'^\d*\.?\d*$')),
                          ],
                          controller: TextEditingController(
                              text: stock.quantity.toString()),
                          title: "Quantity ",
                          fontsize: 13.sp,
                          height: 80,
                          onChange: (va) {
                            debugPrint("Quantity changed at index $index: $va");
                          },
                        ),
                        gap2,
                      ],
                    ),
                  );
                }).toList(),
              );
            }),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppTexts.heading("Stock",
                    color: AppColors.secondary.withOpacity(.7),
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500),
              ],
            ),
            gap1,
            Column(
              children: [
                // "TATA" checkbox
                Obx(() => RoundCheckbox(
                      text: "TATA",
                      validater: _controller.checkBoxValidator.value,
                      selected: _controller.brandcheckbox.value == "TATA",
                      onChanged: () {
                        _controller.brandcheckbox.value = "TATA";
                        _controller.brand.value = null;
                      },
                    )),
                gap1,
                // "Other Brands" checkbox
                Obx(() => RoundCheckbox(
                      text: "Other Brands",
                      validater: _controller.checkBoxValidator.value,
                      selected:
                          _controller.brandcheckbox.value == "Other Brands",
                      onChanged: () {
                        _controller.brandcheckbox.value = "Other Brands";
                      },
                    )),
                gap2,
                // Dropdown shown only when "Other Brands" is selected
                Obx(() {
                  if (_controller.brandcheckbox.value == "Other Brands") {
                    return Column(
                      children: [
                        CustomDropDownWidget<ModelBrand>(
                          title: "Other Brands ",
                          isValidator: _controller.stocks.value.isEmpty,
                          suffixIconData: Icons.keyboard_arrow_down,
                          getItemTAble: (ak) => ak.name ?? "",
                          hintText: "Select brand name",
                          onSuffixIcon: () {},
                          onChanged: (va) {
                            _controller.BrandSelection(va!);
                          },
                          itemList: _controller.brandList.value,
                          selectedItem: _controller.brand.value,
                        ),
                        gap2,
                      ],
                    );
                  } else {
                    return const SizedBox.shrink();
                  }
                }),
              ],
            ),
            NewInputCard(
              label: "",
              showValidator: _controller.stocks.value.isEmpty,
              password: false,
              validatorMessage: "Please enter quantity",
              formatter: true,
              textInputFormatter: [
                FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*$')),
              ],
              controller: _controller.QuantityController,
              title: "Quantity ",
              fontsize: 13.sp,
              height: 80,
              onChange: (va) {
                //  _controller.totalRateAndAmount(_controller.OrderItemList);
              },
            ),
            gap2,
            InkWell(
              onTap: () {
                _controller.addMoreStock();
                setState(() {});
              },
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Icon(Icons.add_circle,
                      color: AppColors.secondaryThem, size: 24),
                  SizedBox(width: 8),
                  Text(
                    "Add More",
                    style: TextStyle(
                      color: AppColors.secondaryThem,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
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
              ],
            ),
            gap2,
            NewInputCard(
              label: "Enter your remarks here",
              validatorMessage: "Please enter remarks",
              controller: _controller.RemarksController,
              title: "Remarks ",
              height: 90,
              maxLines: 3,
            ),
          ],
        ),
      );
    });
  }

  Widget casualTypeVisit() {
    return Form(
      key: _controller.formKeyOrder,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppTexts.heading("New Order",
              color: AppColors.secondary.withOpacity(.7),
              fontSize: 12.sp,
              fontWeight: FontWeight.w500),
          gap2,
          Obx(() => RoundCheckbox(
                text: "YES",
                selected: _controller.newOrderValue.value == "Yes",
                onChanged: () {
                  _controller.newOrderValue.value = "Yes";
                },
              )),
          gap1,
          Obx(() => RoundCheckbox(
                text: "NO",
                selected: _controller.newOrderValue.value == "No",
                onChanged: () {
                  _controller.newOrderValue.value = "No";
                },
              )),
          Obx(() {
            if (_controller.newOrderValue.value.toLowerCase() == "yes") {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  gap2,
                  AppTexts.heading("Order details",
                      color: AppColors.secondary,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500),
                  gap2,
                  orderTaking(),
                ],
              );
            } else {
              return const SizedBox();
            }
          }),
        ],
      ),
    );
  }

  Widget orderTaking() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Obx(() {
          return CustomDropDownWidget<Ordertype>(
            title: "Order Type",
            suffixIconData: Icons.keyboard_arrow_down,
            getItemTAble: (ak) => ak.orderTypeName ?? "",
            isValidator: true,
            hintText: "Select order type",
            onSuffixIcon: () {},
            onChanged: (va) {
              _controller.orderTypeSelection(va);
            },
            itemList: _controller.orderTypesList.value ?? [],
            selectedItem: _controller.orderType.value,
          );
        }),
        gap2,
        Obx(() {
          return CustomDropDownWidget<ModelCustomerType>(
            title: "Customer Type",
            isValidator: true,
            suffixIconData: Icons.keyboard_arrow_down,
            getItemTAble: (ak) => ak.customerTypeName ?? "",
            hintText: "Select customer type",
            onSuffixIcon: () {},
            onChanged: (va) {
              _controller.customerTypeSelection(va);
            },
            itemList: _controller.customerTypeList.value,
            selectedItem: _controller.customerType.value,
          );
        }),
        gap2,
        Obx(() {
          return Column(
            children: [
              EmployeeSelector(
                valueClear: () {
                  _controller.clearCustomerValues();
                },
                title: "Customer name",
                controller: _controller.customerName.value,
                maxSelection: 1,
                id: _controller.customerType.value?.customerTypeId.toString() ??
                    "",
                onChanged: (list) {
                  debugPrint("list$list");
                  _controller.customerSelection(list);
                },
                items: _controller.leadList,
              ),
              gap2,
              NewInputCard(
                label: "Auto-filled based on customer name",
                readOnly: true,
                validatorMessage: "Please enter customer name",
                controller: _controller.phoneController.value,
                title: "Phone",
                height: 80,
              ),
              gap2,
              NewInputCard(
                label: "Auto-filled based on customer name",
                readOnly: true,
                validatorMessage: "Please enter customer name",
                controller: _controller.addressController.value,
                title: "Address",
                height: 80,
              ),
            ],
          );
        }),
        gap2,
        Obx(() {
          return CustomDropDownWidget<ModelPaymentterms>(
            title: "Payment Terms ",
            isValidator: true,
            suffixIconData: Icons.keyboard_arrow_down,
            getItemTAble: (ak) => ak.paymentTermsName ?? "",
            hintText: "Select payment terms ",
            onSuffixIcon: () {},
            onChanged: (va) {
              _controller.paymentTermSelection(va!);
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
                  title: "Credit days ",
                  isValidator: true,
                  suffixIconData: Icons.keyboard_arrow_down,
                  getItemTAble: (ak) => ak.creditDay ?? "",
                  hintText: "Select credit days ",
                  onSuffixIcon: () {},
                  onChanged: (va) {
                    _controller.CreditdaysSelection(va!);
                  },
                  itemList: _controller.creditdayslist.value,
                  selectedItem: _controller.creditdays.value,
                ),
                gap2,
              ],
            );
          } else {
            return const SizedBox();
          }
        }),
        Obx(() {
          if (_controller.paymentterm.value?.paymentTermsId != 2) {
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
          } else {
            return SizedBox();
          }
        }),
        Row(
          children: [
            Expanded(
              child: PopUpDateFormField(
                  format: DateFormat('dd/MM/yyyy'),
                  controller: _controller.billingDateController,
                  label: "Billing Date ",
                  onSaved: (newValue) {},
                  enable: true),
            ),
            SizedBox(
              width: 16.w,
            ),
            Expanded(
              child: Variables.chooseType == "SE"
                  ? SizedBox()
                  : PopUpDateFormField(
                      format: DateFormat('dd/MM/yyyy'),
                      controller: _controller.deliveryDateController,
                      label: "Delivery Date ",
                      onSaved: (newValue) {},
                      enable: true),
            ),
          ],
        ),
        gap2,
        Obx(() {
          debugPrint("${_controller.isReadOnly.value}");
          return mainStablAdditionProduct();
        }),
        gap2,
        ProductSummarySection(
          selectedProduct: _controller.products,
          totalQuantity: _controller.totalQuantity,
          totalPieces: _controller.totalQuantity,
          totalTonnage: _controller.totalTonage,
          totalAmount: _controller.totalAmount,
        ),
        // else
        //   Obx(() {
        //     return CommonCurvedContentContainer(
        //       backgroundColor: AppColors.primary,
        //       children: [
        //         rowTextsCommon(
        //           "Total Quantity",
        //           "${AppFormatter.formatNumberFromStringtoDoblewithComas(_controller.totalQuantity.value.toString())} Ton",
        //         ),
        //         rowTextsCommon("Total Amount",
        //             "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(_controller.totalAmount.value.toString())}",
        //             padding: EdgeInsets.zero),
        //       ],
        //     );
        //   }
        //),
        gap2,
        if (Variables.chooseType != "SE") ...[
          Obx(
            () {
              return CustomDropDownWidget<VehicleModel>(
                title: "Vehicle Category ",
                suffixIconData: Icons.keyboard_arrow_down,
                getItemTAble: (ak) => ak.vehicleCategoryName ?? "",
                hintText: "Select vehicle category",
                isValidator: true,
                onSuffixIcon: () {},
                onChanged: (va) {
                  _controller.VehicleSelection(va!);
                },
                itemList: _controller.vehicleTypeList.value,
                selectedItem: _controller.vehicle.value,
              );
            },
          ),
          gap2,
          Obx(() {
            return _controller.vehicle.value?.vehicleCategoryId == 1
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      NewInputCard(
                        label: "Enter vehicle number",
                        showValidator: true,
                        validatorMessage: "Enter vehicle number",
                        controller: _controller.VehicleNumberController,
                        title: "Vehicle Number ",
                        height: 80,
                      ),
                      gap2,
                      NewInputCard(
                        label: "Enter driver name",
                        showValidator: true,
                        validatorMessage: "Enter driver name",
                        controller: _controller.DriverNameController,
                        title: "Driver Name ",
                        height: 80,
                      ),
                      gap2,
                      NewInputCard(
                        label: "Enter phone number",
                        showValidator: true,
                        textInputFormatter: [
                          FilteringTextInputFormatter.allow(
                              RegExp(r'^\d*\.?\d*$')),
                        ],
                        validatorMessage: "Enter phone number",
                        controller: _controller.VehiclePhonenoController,
                        title: "Phone ",
                        height: 80,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return "Enter phone number";
                          }
                          if (value.trim().length != 10) {
                            return "Phone number must be exactly 10 digits";
                          }
                          return null;
                        },
                      ),
                      gap2,
                    ],
                  )
                : SizedBox();
          }),
        ],
        AppTexts.fw4fz4("Additional Information",
            fontWeight: FontWeight.w500, fontSize: 16.sp),
        gap2,
        NewInputCard(
          label: "Enter your instruction here",
          validatorMessage: "Please enter instructions",
          controller: _controller.AdditionalInformationController,
          title: "Instructions",
          height: 90,
          maxLines: 3,
        )
      ],
    );
  }
}
