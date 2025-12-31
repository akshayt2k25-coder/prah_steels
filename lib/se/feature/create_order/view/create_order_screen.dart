import 'package:intl/intl.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:prabhusteels/core/utils/common_function.dart';
import 'package:prabhusteels/core/utils/tata_wiron_productSec.dart';
import 'package:prabhusteels/core/utils/total_sum_sec.dart';
import 'package:prabhusteels/core/widgets/app_texts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/Variables.dart';
import 'package:prabhusteels/core/widgets/app_button.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/core/widgets/dealer_name_search.dart';
import 'package:prabhusteels/core/widgets/textfield_search.dart';
import 'package:prabhusteels/core/widgets/custom_dropdown.dart';
import 'package:prabhusteels/core/widgets/new_input_card.dart';
import 'package:prabhusteels/core/utils/durashine_proct_section.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_scheme.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_product.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_vehicle.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_ordertype.dart';
import 'package:prabhusteels/Se/feature/create_lead/model/model_customertype.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_creditdays.dart';
import 'package:prabhusteels/core/widgets/attachment/custom_attachment_widget.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_paymentterm.dart';
import 'package:prabhusteels/Se/feature/create_order/controller/create_order_controller.dart';

class SeCreateOrderScreen extends StatefulWidget {
  const SeCreateOrderScreen({super.key});
  static const routeName = "/seCreateOrderScreen";
  @override
  State<SeCreateOrderScreen> createState() => _SeCreateOrderScreenState();
}

class _SeCreateOrderScreenState extends State<SeCreateOrderScreen> {
  final CreateOrderController _controller = Get.find<CreateOrderController>();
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
                appBArName: _controller.isAiisgend.value
                    ? "Assign Dealer & Order"
                    : "Create Order",
              );
            }),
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
                      greyContentText(
                          "Fill in the details to start your order and review before submission."),
                      gap2,
                      Obx(() {
                        return Container(
                          key: _controller.orderTypeKey,
                          child: CustomDropDownWidget<Ordertype>(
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
                            selectedItem: _controller.ordertype.value,
                          ),
                        );
                      }),

                      if (Variables.chooseType != "Dealer") ...[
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
                            selectedItem: _controller.customerTypeModel.value,
                          );
                        }),
                        gap2,
                        Obx(() {
                          return _controller.customerTypeModel.value
                                      ?.customerTypeName !=
                                  "Dealer"
                              ? Container(
                                  key: _controller.customerSectionKey,
                                  child: Column(
                                    children: [
                                      EmployeeSelector(
                                        valueClear: () {
                                          _controller.clearCustomerValues();
                                        },
                                        title: "Customer Name ",
                                        controller:
                                            _controller.customerName.value,
                                        maxSelection: 1,
                                        id: _controller.customerTypeModel.value
                                                ?.customerTypeId
                                                .toString() ??
                                            "",
                                        onChanged: (list) {
                                          debugPrint("list : $list");
                                          _controller.customerSelection(list);
                                        },
                                        items: _controller.leadList,
                                      ),
                                      gap2,
                                      Obx(() {
                                        return NewInputCard(
                                          label:
                                              "Auto-filled based on customer name",
                                          readOnly: true,
                                          validatorMessage:
                                              "Please enter Phone number",
                                          controller:
                                              _controller.phoneController.value,
                                          title: "Phone",
                                          height: 80,
                                        );
                                      }),
                                      gap2,
                                      Obx(() {
                                        return NewInputCard(
                                          label:
                                              "Auto-filled based on customer name",
                                          readOnly: true,
                                          validatorMessage:
                                              "Please enter Full Address",
                                          controller: _controller
                                              .addressController.value,
                                          title: "Address",
                                          height: 80,
                                        );
                                      }),
                                      gap2,
                                    ],
                                  ),
                                )
                              : SizedBox();
                        }),
                        Container(
                          key: _controller.dealerSectionKey,
                          child: DealersSector(
                            controller: _controller.dealerNameController.value,
                            title: Variables.chooseType != "SE"
                                ? "Dealer Name "
                                : " Assign To Dealer ",
                            maxSelection: 1,
                            valueClear: () {
                              _controller.dealerAssignValueClear();
                            },
                            onChanged: (list) {
                              if (list.isNotEmpty) {
                                _controller.dealerSelection(list[0]);
                              } else {
                                _controller.dealerAssignValueClear();
                                _controller.dealerPhoneController.value.clear();
                                _controller.dealerAddressController.value
                                    .clear();
                              }
                            },
                            items: [],
                          ),
                        ),
                        Variables.chooseType != "SE"
                            ? Obx(() {
                                return Column(
                                  children: [
                                    gap2,
                                    NewInputCard(
                                      label: "Auto-filled based on dealer name",
                                      readOnly: true,
                                      validatorMessage:
                                          "Please enter Phone number",
                                      controller: _controller
                                          .dealerPhoneController.value,
                                      title: "Phone ",
                                      height: 80,
                                    ),
                                    gap2,
                                    NewInputCard(
                                      label: "Auto-filled based on dealer name",
                                      readOnly: true,
                                      validatorMessage:
                                          "Please enter Full Address",
                                      controller: _controller
                                          .dealerAddressController.value,
                                      title: "Address",
                                      height: 80,
                                    ),
                                  ],
                                );
                              })
                            : SizedBox(),
                      ],
                      gap2,
                      Obx(() {
                        return Container(
                          key: _controller.paymentTermKey,
                          child: CustomDropDownWidget<ModelPaymentterms>(
                            title: "Payment Terms",
                            isValidator: true,
                            suffixIconData: Icons.keyboard_arrow_down,
                            getItemTAble: (ak) => ak.paymentTermsName ?? "",
                            hintText: "Select payment term",
                            onSuffixIcon: () {},
                            onChanged: (va) {
                              _controller.paymentTermSelection(va!);
                            },
                            itemList: _controller.paymenttermlist.value,
                            selectedItem: _controller.paymentterm.value,
                          ),
                        );
                      }),
                      Obx(() {
                        if (_controller.paymentterm.value?.paymentTermsId ==
                            2) {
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
                                  _controller.creditDaysSelection(va!);
                                },
                                itemList: _controller.creditdayslist,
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
                        debugPrint("Obx rebuild triggered!");
                        if (_controller.paymentterm.value?.paymentTermsId !=
                            2) {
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
                                  debugPrint("the image : $va");
                                  _controller.addImage(va);
                                  setState(() {});
                                },
                              ),
                              const SizedBox(height: 20),
                            ],
                          );
                        }
                        return SizedBox.shrink();
                      }),
                      Container(
                        key: _controller.billingDeliveryKey,
                        child: Row(
                          children: [
                            Expanded(
                              child: PopUpDateFormField(
                                  format: DateFormat('dd/MM/yyyy'),
                                  controller: _controller.billingDateController,
                                  label: "Billing Date ",
                                  onSaved: (newValue) {
                                    // widget.promisedReceiptDate2.text=   DateFormat('dd-MM-yyyy').format(newValue!);
                                  },
                                  enable: true),
                            ),
                            if (Variables.chooseType == "SE")
                              SizedBox()
                            else ...[
                              SizedBox(
                                width: 16.w,
                              ),
                              Expanded(
                                child: Variables.chooseType == "SE"
                                    ? SizedBox()
                                    : PopUpDateFormField(
                                        format: DateFormat('dd/MM/yyyy'),
                                        controller:
                                            _controller.deliveryDateController,
                                        label: "Delivery Date ",
                                        onSaved: (newValue) {
                                          // widget.promisedReceiptDate2.text=   DateFormat('dd-MM-yyyy').format(newValue!);
                                        },
                                        enable: true),
                              ),
                            ]
                          ],
                        ),
                      ),
                      gap2,
                      Obx(() {
                        debugPrint("${_controller.isReadOnly.value}");
                        return mainStablAdditionProduct();
                      }),
                      Obx(() {
                        debugPrint("${_controller.isReadOnly.value}");
                        if (Variables.chooseType != "SE" &&
                            Variables.chooseType != "Dealer") {
                          final orderTypeId =
                              _controller.ordertype.value?.orderTypeId;
                          if (orderTypeId == 2) {
                            return NewInputCard(
                              label: "EnterScheme",
                              showValidator: true,
                              validatorMessage: "Please enter Scheme",
                              controller: _controller.SchemeController,
                              title: "Scheme",
                              height: 80,
                              textInputFormatter: [
                                LengthLimitingTextInputFormatter(14),
                              ],
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "Please enter Scheme";
                                } else if (value.length > 14) {
                                  return "Maximum 14 characters allowed";
                                }
                                return null;
                              },
                            );
                          }
                          return CustomDropDownWidget<ModelScheme>(
                            title: "Scheme",
                            isValidator: true,
                            suffixIconData: Icons.keyboard_arrow_down,
                            getItemTAble: (scheme) => scheme.scheme ?? "",
                            hintText: "Select scheme",
                            onSuffixIcon: () {},
                            onChanged: (selected) {
                              _controller.schemeSelection(selected!);
                            },
                            itemList: _controller.schemelist.value,
                            selectedItem: _controller.scheme.value,
                          );
                        }
                        return SizedBox.shrink();
                      }),
                      gap2,
                      ProductSummarySection(
                        selectedProduct: _controller.products,
                        totalPieces: _controller.totalQuantity,
                        totalQuantity: _controller.totalQuantity,
                        totalTonnage: _controller.totalTonage,
                        totalAmount: _controller.totalAmount,
                      ),
                      gap2,
                      //-----------------Aso section vehicle type-----------------------
                      if (Variables.chooseType != "SE") ...[
                        Obx(
                          () {
                            return Container(
                              key: _controller.vehicleCategoryKey,
                              child: CustomDropDownWidget<VehicleModel>(
                                title: "Vehicle Category",
                                suffixIconData: Icons.keyboard_arrow_down,
                                getItemTAble: (ak) =>
                                    ak.vehicleCategoryName ?? "",
                                hintText: "Select vehicle category",
                                isValidator: true,
                                onSuffixIcon: () {},
                                onChanged: (va) {
                                  _controller.vehicleSelection(va!);
                                },
                                itemList: _controller.vehicleTypeList.value,
                                selectedItem: _controller.vehicle.value,
                              ),
                            );
                          },
                        ),
                        gap2,
                        Obx(() {
                          return _controller.vehicle.value?.vehicleCategoryId ==
                                  1
                              ? Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    NewInputCard(
                                      label: "Enter vehicle number",
                                      showValidator: true,
                                      validatorMessage: "Enter vehicle number",
                                      controller:
                                          _controller.VehicleNumberController,
                                      title: "Vehicle Number ",
                                      height: 80,
                                    ),
                                    gap2,
                                    NewInputCard(
                                      label: "Enter driver name",
                                      showValidator: true,
                                      validatorMessage: "Enter driver name",
                                      controller:
                                          _controller.DriverNameController,
                                      title: "Driver Name ",
                                      height: 80,
                                    ),
                                    gap2,
                                    NewInputCard(
                                      label: "Enter phone number",
                                      showValidator: true,
                                      formatter: true,
                                      textInputFormatter: [
                                        FilteringTextInputFormatter.allow(
                                            RegExp(r'^\d*\.?\d*$')),
                                      ],
                                      validatorMessage: "Enter phone number",
                                      controller:
                                          _controller.VehiclePhonenoController,
                                      title: "Phone ",
                                      height: 80,
                                      validator: (value) {
                                        if (value == null ||
                                            value.trim().isEmpty) {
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
                      Container(
                        child: NewInputCard(
                          label: "Enter your instruction here....",
                          validatorMessage: "Please enter instructions",
                          controller:
                              _controller.AdditionalInformationController,
                          title: "Instructions",
                          height: 90,
                          maxLines: 3,
                        ),
                      ),
                      gap2,
                      AppButton(
                        text: "Continue",
                        backgroundColor: AppColors.secondaryThem,
                        onPressed: () async {
                          await _controller.handleContinue();
                        },
                      ),
                      gap1
                    ],
                  ),
                ),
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
                    _controller.productSelection(va!);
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
                      onRemoveItem: (i) => _controller.removeMoreItem(i),
                      onAddItem: () => _controller.addMoreitem(),
                      readonly: _controller.ordertype.value?.orderTypeId == 1
                          ? true
                          : false,
                      onSelectType: (index, value) {
                        _controller.singleTypeSelection(value, index);
                        // _controller.totalRateAndAmount(
                        // _controller.OrderItemList);
                      },
                      quantityChange: (index, va) {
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
                    isPriceAssign:
                        Variables.chooseType == "Dealer" ? false : true,
                    //productList: selectedProduct,
                    // productTypeState: _controller.productTypeState,
                    valueClear: (int index) {
                      _controller.clearType(index);
                      _controller.totalRateAndAmountDurashine(
                          _controller.OrderItemList);
                    },
                    readonly: _controller.ordertype.value?.orderTypeId == 1
                        ? true
                        : false,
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
                    productCode:selectedProduct?.productCode ?? "" ,
                    productChanged: (va, i) {
                      _controller.singleTypeSelection(va, i);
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
  //             child: CustomDropDownWidget<ProductDetail>(
  //               title: "Types ",
  //               isReadOnly: true,
  //               suffixIconData: Icons.keyboard_arrow_down,
  //               getItemTAble: (ak) => ak.typeName ?? "",
  //               hintText: _controller.currentDetails[i].typeName,
  //               onSuffixIcon: () {},
  //               onChanged: (va) {},
  //               itemList: const [],
  //               selectedItem: _controller.currentDetails[i],
  //             ),
  //           ),
  //           SizedBox(
  //             width: AppSpacings.marginWidth,
  //           ),
  //           Expanded(
  //             flex: 2,
  //             child: NewInputCard(
  //               label: "",
  //               showValidator: true,
  //               formatter: true,
  //               readOnly: true,
  //               hint: "Select",
  //               textInputFormatter: [
  //                 FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*$')),
  //               ],
  //               validatorMessage: "Please enter quantity",
  //               controller: TextEditingController(
  //                   text: _controller.currentDetails[i].quantity.toString()),
  //               title: "Quantity in ton ",
  //               height: 80,
  //               validator: (value) {
  //                 return null;
  //               },
  //             ),
  //           ),
  //           SizedBox(
  //             width: AppSpacings.marginWidth,
  //           ),
  //           Obx(() {
  //             return Padding(
  //               padding: EdgeInsets.only(top: 25.h),
  //               child: AppcustomRoundIconWidegt(
  //                 size: (!_controller.isTypeRate.value) &&
  //                         (i == (_controller.currentDetails.length - 1))
  //                     ? 32
  //                     : 42,
  //                 backgroundColor: AppColors.secondary,
  //                 icon: Icons.remove,
  //                 iconColor: AppColors.white,
  //                 onTap: () {
  //                   _controller.removeMoreItem(i);
  //                   setState(() {});
  //                 },
  //               ),
  //             );
  //           }),
  //           Obx(() {
  //             if ((!_controller.isTypeRate.value) &&
  //                 (i == (_controller.currentDetails.length - 1))) {
  //               return Container(
  //                 margin: EdgeInsets.only(left: 5),
  //                 padding: EdgeInsets.only(top: 25.h),
  //                 child: AppcustomRoundIconWidegt(
  //                   size: (!_controller.isTypeRate.value) &&
  //                           (i == (_controller.currentDetails.length - 1))
  //                       ? 32
  //                       : 42,
  //                   backgroundColor: AppColors.secondary,
  //                   icon: Icons.add,
  //                   iconColor: AppColors.white,
  //                   onTap: () {
  //                     _controller.isTypeRate.value = true;
  //                     setState(() {});
  //                   },
  //                 ),
  //               );
  //             } else {
  //               return SizedBox.shrink();
  //             }
  //           }),
  //         ],
  //       ),
  //       gap2,
  //       Obx(() {
  //         return NewInputCard(
  //           label: "",
  //           showValidator: true,
  //           readOnly: true,
  //           textInputFormatter: [
  //             FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*$')),
  //           ],
  //           validatorMessage: "",
  //           controller: TextEditingController(
  //               text: _controller.currentDetails[i].rate.toString()),
  //           title: "Rate per ton ",
  //           height: 80,
  //           validator: (value) {
  //             return null;
  //           },
  //         );
  //       }),
  //       gap2,
  //     ],
  //     Obx(() {
  //       if (_controller.isTypeRate.value == true) {
  //         return Column(
  //           children: [
  //             Row(
  //               children: [
  //                 Expanded(
  //                   flex: 2,
  //                   child: CustomDropDownWidget<ProductDetail>(
  //                     title: "Types",
  //                     suffixIconData: Icons.keyboard_arrow_down,
  //                     getItemTAble: (ak) => ak.typeName ?? "",
  //                     hintText: "Select",
  //                     isValidator: true,
  //                     onSuffixIcon: () {},
  //                     onChanged: (va) async {
  //                       await _controller.singleTypeSelection(va);
  //                       _controller
  //                           .totalRateAndAmount(_controller.OrderItemList);
  //                     },
  //                     itemList: _controller.productTypeList.value,
  //                     selectedItem: _controller.productypes.value,
  //                   ),
  //                 ),
  //                 SizedBox(width: AppSpacings.marginWidth),
  //                 Expanded(
  //                   flex: 2,
  //                   child: NewInputCard(
  //                     label: "Enter quantity",
  //                     showValidator: true,
  //                     password: false,
  //                     validatorMessage: "Please enter the quantity.",
  //                     formatter: true,
  //                     textInputFormatter: [
  //                       FilteringTextInputFormatter.allow(
  //                           RegExp(r'^\d*\.?\d*$')),
  //                     ],
  //                     controller: _controller.quantityController,
  //                     title: "Quantity in ton ",
  //                     fontsize: 12.sp,
  //                     height: 80,
  //                     onChange: (va) {
  //                       _controller
  //                           .totalRateAndAmount(_controller.OrderItemList);
  //                     },
  //                   ),
  //                 ),
  //                 SizedBox(width: AppSpacings.marginWidth),
  //                 Obx(() {
  //                   if (_controller.currentDetails.isNotEmpty) {
  //                     return Container(
  //                       margin: EdgeInsets.only(right: 5),
  //                       padding: EdgeInsets.only(top: 25.h),
  //                       child: AppcustomRoundIconWidegt(
  //                         size: _controller.currentDetails.isNotEmpty ? 32 : 42,
  //                         backgroundColor: AppColors.secondary,
  //                         icon: Icons.remove,
  //                         iconColor: AppColors.white,
  //                         onTap: () {
  //                           _controller.removeLastRateType();
  //                           setState(() {});
  //                         },
  //                       ),
  //                     );
  //                   } else {
  //                     return SizedBox.shrink();
  //                   }
  //                 }),
  //                 Obx(() {
  //                   return Padding(
  //                     padding: EdgeInsets.only(top: 25.h),
  //                     child: AppcustomRoundIconWidegt(
  //                       size: _controller.currentDetails.isNotEmpty ? 32 : 42,
  //                       backgroundColor: AppColors.secondary,
  //                       icon: Icons.add,
  //                       iconColor: AppColors.white,
  //                       onTap: () {
  //                         _controller.addMoreitem();
  //                         setState(() {});
  //                       },
  //                     ),
  //                   );
  //                 }),
  //               ],
  //             ),
  //             gap2,
  //             Obx(() {
  //               return NewInputCard(
  //                 label: "Rate per ton ",
  //                 showValidator: true,
  //                 formatter: true,
  //                 readOnly: _controller.ordertype.value?.orderTypeId == 1
  //                     ? true
  //                     : false,
  //                 textInputFormatter: [
  //                   FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*$')),
  //                 ],
  //                 validatorMessage: "Enter Rate in ton.",
  //                 controller: _controller.singleRate.value,
  //                 title: "Rate in ton ",
  //                 height: 80,
  //                 onChange: (va) {
  //                   _controller.totalRateAndAmount(_controller.OrderItemList);
  //                 },
  //               );
  //             }),
  //           ],
  //         );
  //       } else {
  //         return SizedBox.shrink();
  //       }
  //     }),
  //     gap2,
  //     Divider(
  //       color: AppColors.secondary,
  //     ),
  //   ];
  // }
  // Widget mainStablAdditionProduct() {
  //   return Obx(() {
  //     return Form(
  //       key: _controller.formKey1,
  //       child: Column(
  //         crossAxisAlignment: CrossAxisAlignment.start,
  //         children: [
  //           Obx(() {
  //             return CustomDropDownWidget<ProductModel>(
  //               title: "Product Category",
  //               isValidator: true,
  //               suffixIconData: Icons.keyboard_arrow_down,
  //               getItemTAble: (ak) => ak.productName ?? "",
  //               hintText: "Select product category",
  //               onSuffixIcon: () {},
  //               onChanged: (va) {
  //                 _controller.ProductSelection(va!);
  //               },
  //               itemList: _controller.productsList.value,
  //               selectedItem: _controller.products.value,
  //             );
  //           }),
  //           gap2,
  //           for (int i = 0; i < _controller.currentDetails.length; i++) ...[
  //             Row(
  //               children: [
  //                 Expanded(
  //                   flex: 2,
  //                   child: CustomDropDownWidget<ProductDetail>(
  //                     title: "Types ",
  //                     isReadOnly: true,
  //                     suffixIconData: Icons.keyboard_arrow_down,
  //                     getItemTAble: (ak) => ak.typeName ?? "",
  //                     hintText: _controller.currentDetails[i].typeName,
  //                     onSuffixIcon: () {},
  //                     onChanged: (va) {},
  //                     itemList: const [],
  //                     selectedItem: _controller.currentDetails[i],
  //                   ),
  //                 ),
  //                 SizedBox(
  //                   width: AppSpacings.marginWidth,
  //                 ),
  //                 Expanded(
  //                   flex: 2,
  //                   child: NewInputCard(
  //                     label: "",
  //                     showValidator: true,
  //                     formatter: true,
  //                     readOnly: true,
  //                     hint: "Select",
  //                     textInputFormatter: [
  //                       FilteringTextInputFormatter.allow(
  //                           RegExp(r'^\d*\.?\d*$')),
  //                     ],
  //                     validatorMessage: "Please enter quantity",
  //                     controller: TextEditingController(
  //                         text: _controller.currentDetails[i].count.toString()),
  //                     title: "Quantity in ton ",
  //                     height: 80,
  //                     validator: (value) {
  //                       return null;
  //                     },
  //                   ),
  //                 ),
  //                 SizedBox(
  //                   width: AppSpacings.marginWidth,
  //                 ),
  //                 Obx(() {
  //                   return Padding(
  //                     padding: EdgeInsets.only(top: 25.h),
  //                     child: AppcustomRoundIconWidegt(
  //                       size: (!_controller.isTypeRate.value) &&
  //                               (i == (_controller.currentDetails.length - 1))
  //                           ? 32
  //                           : 42,
  //                       backgroundColor: AppColors.secondary,
  //                       icon: Icons.remove,
  //                       iconColor: AppColors.white,
  //                       onTap: () {
  //                         _controller.removeMoreitem(i);
  //                         setState(() {});
  //                       },
  //                     ),
  //                   );
  //                 }),
  //                 Obx(() {
  //                   if ((!_controller.isTypeRate.value) &&
  //                       (i == (_controller.currentDetails.length - 1))) {
  //                     return Container(
  //                       margin: EdgeInsets.only(left: 5),
  //                       padding: EdgeInsets.only(top: 25.h),
  //                       child: AppcustomRoundIconWidegt(
  //                         size: (!_controller.isTypeRate.value) &&
  //                                 (i == (_controller.currentDetails.length - 1))
  //                             ? 32
  //                             : 42,
  //                         backgroundColor: AppColors.secondary,
  //                         icon: Icons.add,
  //                         iconColor: AppColors.white,
  //                         onTap: () {
  //                           _controller.isTypeRate.value = true;
  //                           setState(() {});
  //                         },
  //                       ),
  //                     );
  //                   } else {
  //                     return SizedBox.shrink();
  //                   }
  //                 }),
  //               ],
  //             ),
  //             gap2,
  //             Obx(() {
  //               return NewInputCard(
  //                 label: "",
  //                 showValidator: true,
  //                 readOnly: true,
  //                 textInputFormatter: [
  //                   FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*$')),
  //                 ],
  //                 validatorMessage: "",
  //                 controller: TextEditingController(
  //                     text:
  //                         _controller.currentDetails[i].totalAmount.toString()),
  //                 title: "Rate per ton ",
  //                 height: 80,
  //                 validator: (value) {
  //                   return null;
  //                 },
  //               );
  //             }),
  //             gap2,
  //           ],
  //           Obx(() {
  //             if (_controller.isTypeRate.value == true) {
  //               return Column(
  //                 children: [
  //                   Row(
  //                     children: [
  //                       Expanded(
  //                         flex: 2,
  //                         child: CustomDropDownWidget<ProductDetail>(
  //                           title: "Types ",
  //                           suffixIconData: Icons.keyboard_arrow_down,
  //                           getItemTAble: (ak) => ak.typeName ?? "",
  //                           hintText: "",
  //                           isValidator: true,
  //                           onSuffixIcon: () {},
  //                           onChanged: (va) async {
  //                             await _controller.singleTypeSelection(va);
  //                             _controller.totalRateAndAmount(
  //                                 _controller.OrderItemList);
  //                           },
  //                           itemList: _controller.productTypeList.value,
  //                           selectedItem: _controller.productypes.value,
  //                         ),
  //                       ),
  //                       SizedBox(width: AppSpacings.marginWidth),
  //                       Expanded(
  //                         flex: 2,
  //                         child: NewInputCard(
  //                           label: "",
  //                           showValidator: true,
  //                           password: false,
  //                           validatorMessage: "Please enter the quantity.",
  //                           formatter: true,
  //                           textInputFormatter: [
  //                             FilteringTextInputFormatter.allow(
  //                                 RegExp(r'^\d*\.?\d*$')),
  //                           ],
  //                           controller: _controller.quantityController,
  //                           title: "Quantity in ton ",
  //                           fontsize: 12.sp,
  //                           height: 80,
  //                           onChange: (va) {
  //                             _controller.totalRateAndAmount(
  //                                 _controller.OrderItemList);
  //                           },
  //                         ),
  //                       ),
  //                       SizedBox(width: AppSpacings.marginWidth),
  //                       Obx(() {
  //                         if (_controller.currentDetails.isNotEmpty) {
  //                           return Container(
  //                             margin: EdgeInsets.only(right: 5),
  //                             padding: EdgeInsets.only(top: 25.h),
  //                             child: AppcustomRoundIconWidegt(
  //                               size: _controller.currentDetails.isNotEmpty
  //                                   ? 32
  //                                   : 42,
  //                               backgroundColor: AppColors.secondary,
  //                               icon: Icons.remove,
  //                               iconColor: AppColors.white,
  //                               onTap: () {
  //                                 _controller.removeLastRatetype();
  //                                 setState(() {});
  //                               },
  //                             ),
  //                           );
  //                         } else {
  //                           return SizedBox.shrink();
  //                         }
  //                       }),
  //                       Obx(() {
  //                         return Padding(
  //                           padding: EdgeInsets.only(top: 25.h),
  //                           child: AppcustomRoundIconWidegt(
  //                             size: _controller.currentDetails.isNotEmpty
  //                                 ? 32
  //                                 : 42,
  //                             backgroundColor: AppColors.secondary,
  //                             icon: Icons.add,
  //                             iconColor: AppColors.white,
  //                             onTap: () {
  //                               _controller.addMoreitem();
  //                               setState(() {});
  //                             },
  //                           ),
  //                         );
  //                       }),
  //                     ],
  //                   ),
  //                   gap2,
  //                   Obx(() {
  //                     return NewInputCard(
  //                       label: "Rate per ton ",
  //                       showValidator: true,
  //                       formatter: true,
  //                       readOnly: _controller.orderType.value?.orderTypeId == 1
  //                           ? true
  //                           : false,
  //                       textInputFormatter: [
  //                         FilteringTextInputFormatter.allow(
  //                             RegExp(r'^\d*\.?\d*$')),
  //                       ],
  //                       validatorMessage: "Enter Rate in ton.",
  //                       controller: _controller.singleRate.value,
  //                       title: "Rate in ton ",
  //                       height: 80,
  //                       onChange: (va) {
  //                         _controller
  //                             .totalRateAndAmount(_controller.OrderItemList);
  //                       },
  //                     );
  //                   }),
  //                 ],
  //               );
  //             } else {
  //               return SizedBox.shrink(); // Don't show anything
  //             }
  //           }),
  //           gap2,
  //           Divider(
  //             color: AppColors.secondary,
  //           ),
  //         ],
  //       ),
  //     );
  //   });
  // }
}
