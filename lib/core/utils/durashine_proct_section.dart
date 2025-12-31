import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/utils/common_function.dart';
import 'package:prabhusteels/core/widgets/dealer_name_search.dart';
import 'package:prabhusteels/core/widgets/new_input_card.dart';
import 'package:prabhusteels/core/widgets/attachment/rectangular_centerIcon.dart';
import 'package:prabhusteels/Se/feature/all_lead/model/model_lead_update.dart'
    as update;
import 'package:prabhusteels/Se/feature/create_order/model/model_createorder.dart'
    as order;

class DurashineProductSection extends StatelessWidget {
  final GlobalKey<FormState>? formKey;
  final String title;
  final bool readonly;
  final bool isPriceAssign;

  /// Dropdown 1 - Product Type
  final List<order.ProductDetail>? itemList;
  final String? id;
  final dynamic? selectedProduct;
  final Function(order.ProductDetail?) productChanged;

  /// Dropdown 2 - Quantity Type
  final Function(String)? pieceChanged;
  final Function(String)? tonnageChange;
  final Function(String)? priceChange;

  /// Text fields
  final TextEditingController productType;
  final TextEditingController piecesController;
  final TextEditingController tonnageController;
  final TextEditingController priceController;

  // Button callback
  final VoidCallback? onAddPressed;
  final Function(int)? OnRemovedPressed;
  final VoidCallback? valueClear;
  final GlobalKey<ProductTypeSectorState>? productTypeState;
  const DurashineProductSection({
    Key? key,
    this.formKey,
    this.readonly = true,
    this.isPriceAssign = true,
    this.title = "Product Details",
    this.itemList,
    this.id,
    required this.selectedProduct,
    required this.productChanged,
    this.pieceChanged,
    this.tonnageChange,
    this.priceChange,
    required this.productType,
    required this.piecesController,
    required this.tonnageController,
    required this.priceController,
    this.onAddPressed,
    this.OnRemovedPressed,
    this.valueClear,
    this.productTypeState,
  }) : super(key: key);
  @override
  Widget build(BuildContext context) {
    const gap2 = SizedBox(height: 15);
    final List<order.ProductDetail> details = itemList ?? [];
    selectProduct(List<order.ProductDetail> list) {
      if (list.isNotEmpty) {
        productChanged(list[0]);
      }
    }

    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (int i = 0; i < itemList!.length; i++) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                if (details.length > 0)
                  Container(
                    margin: const EdgeInsets.only(right: 5),
                    child: GestureDetector(
                      onTap: () {
                        if (OnRemovedPressed != null) {
                          OnRemovedPressed!(i);
                        }
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.red.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: Colors.redAccent),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: const [
                            Icon(Icons.delete_outline,
                                size: 18, color: Colors.redAccent),
                            SizedBox(width: 4),
                            Text(
                              "Remove Product",
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.redAccent,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            NewInputCard(
              label: "",
              readOnly: true,
              textInputFormatter: [
                FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*$')),
              ],
              controller:
                  TextEditingController(text: itemList![i].typeName.toString()),
              title: "Product Type",
              hint: "Select product type",
              height: 80,
              validator: (value) {
                return null;
              },
            ),
            gap2,
            NewInputCard(
              label: "",
              readOnly: true,
              textInputFormatter: [
                FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*$')),
              ],
              controller:
                  TextEditingController(text: itemList![i].pieces.toString()),
              title: "Pieces",
              height: 80,
              validator: (value) {
                return null;
              },
            ),
            gap2,
            NewInputCard(
              label: "",
              readOnly: true,
              textInputFormatter: [
                FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*$')),
              ],
              controller:
                  TextEditingController(text: itemList![i].tonnage.toString()),
              title: "Tonnage ",
              height: 80,
              prefixIcon: RectangularCentericon(
                width: 70,
                height: 50,
                text: "TON",
              ),
              validator: (value) {
                return null;
              },
            ),
            NewInputCard(
              label: "",
              readOnly: true,
              textInputFormatter: [
                FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*$')),
              ],
              controller:
                  TextEditingController(text: itemList![i].rate.toString()),
              title: "Price ",
              height: 80,
              prefixIcon: RectangularCentericon(
                width: 50,
                height: 50,
                text: "$rupee",
              ),
              validator: (value) {
                return null;
              },
            ),
            gap2,
          ],
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              if (details.isNotEmpty)
                Container(
                  margin: const EdgeInsets.only(right: 5),
                  child: GestureDetector(
                    onTap: () {
                      if (OnRemovedPressed != null) {
                        OnRemovedPressed!(details.length - 1);
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.red.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.redAccent),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(Icons.delete_outline,
                              size: 18, color: Colors.redAccent),
                          SizedBox(width: 4),
                          Text(
                            "Remove Product",
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.redAccent,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              // TextButton.icon(
              //   onPressed: () {
              //     if (OnRemovedPressed != null) {
              //       OnRemovedPressed!(details.length - 1);
              //     }
              //   },
              //   label: const Text(
              //     "Remove Product",
              //     style: TextStyle(fontWeight: FontWeight.w500),
              //   ),
              //   icon: const Icon(
              //     Icons.delete_outline,
              //     color: Colors.redAccent,
              //     size: 20,
              //   ),
              //   style: TextButton.styleFrom(
              //     padding: EdgeInsets.zero,
              //     foregroundColor: Colors.redAccent,
              //     tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              //   ),
              // ),
            ],
          ),
          ProductTypeSector<OrderProductDetailWrapper>(
            key: productTypeState,
            maxSelection: 1,
            id: id ?? "",
            controller: productType,
            items: [],
            valueClear: valueClear,
            title: "Product Type",
            onChanged: (list) {
              final original = list.map((e) => e.inner).toList();
              selectProduct(original);
            },
          ),
          gap2,
          NewInputCard(
            controller: piecesController,
            formatter: true,
            showValidator: true,
            textInputFormatter: [
              FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*$')),
            ],
            title: "Pieces ",
            onChange: (va) {
              pieceChanged!(va);
            },
            label: "Enter pieces",
          ),
          gap2,
          NewInputCard(
            controller: tonnageController,
            title: "Tonnage",
            label: "Auto Fetch",
            height: 80,
            readOnly: true,
            prefixIcon: RectangularCentericon(
              width: 70,
              height: 50,
              text: "TON",
            ),
          ),
          gap2,
          NewInputCard(
            controller: priceController,
            formatter: true,
            readOnly: readonly,
            showValidator: !isPriceAssign,
            title: "Price",
            label: "Price",
            height: 80,
            onChange: priceChange,
            textInputFormatter: [
              FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*$')),
            ],
            prefixIcon: RectangularCentericon(
              width: 50,
              height: 50,
              text: "$rupee",
            ),
          ),
          gap2,
          TextButton.icon(
            onPressed: onAddPressed,
            label: const Text("Add Product"),
            icon: const Icon(Icons.add, color: AppColors.secondaryThem),
            style: TextButton.styleFrom(
              padding: EdgeInsets.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
          ),
          gap2,
          const Divider(color: AppColors.secondary),
        ],
      ),
    );
  }
}

class DurashineStructuaraProductSection extends StatelessWidget {
  final GlobalKey<FormState>? formKey;
  final String title;
  final bool readonly;
  final bool isPriceAssign;
  final String  productCode;

  /// Dropdown 1 - Product Type
  final List<dynamic>? itemList;
  final String? id;
  final dynamic? selectedProduct;
  final Function(dynamic?, int) productChanged;

  /// Dropdown 2 - Quantity Type
  final Function(String, int)? pieceChanged;
  final Function(String, int)? tonnageChange;
  final Function(String, int)? priceChange;

  /// Text fields
  final List<TextEditingController> productType;
  final List<TextEditingController> piecesController;
  final List<TextEditingController> tonnageController;
  final List<TextEditingController> priceController;

  // Button callback
  final VoidCallback? onAddPressed;
  final Function(int)? OnRemovedPressed;
  final Function(int)? valueClear;
  final GlobalKey<ProductTypeSectorState>? productTypeState;
  const DurashineStructuaraProductSection({
    Key? key,
    this.formKey,
    this.readonly = true,
    this.isPriceAssign = true,
    this.title = "Product Details",
    this.itemList,
    this.id,
    required this.selectedProduct,
    required this.productChanged,
    this.pieceChanged,
    this.tonnageChange,
    this.priceChange,
    required this.productType,
    required this.piecesController,
    required this.tonnageController,
    required this.priceController,
    this.onAddPressed,
    this.OnRemovedPressed,
    this.valueClear,
    this.productTypeState, required this.productCode,
  }) : super(key: key);
  @override
  Widget build(BuildContext context) {
    const gap2 = SizedBox(height: 15);
    final List<dynamic> details = itemList ?? [];
    selectProduct(dynamic list, int index) {
      if (list.isNotEmpty) {
        productChanged(list[0], index);
      }
    }

    tonnageCalculation(String piece, int i) {
      final tonPerPiece = itemList![i].singleTon ?? 0;
      if (piece.isNotEmpty && piece != null) {
        final pieces = double.tryParse(piece) ?? 0;

        final totalTonnage = pieces * tonPerPiece;
        tonnageController[i].text = totalTonnage.toStringAsFixed(3);
        itemList?[i] = itemList![i].copyWith(
            pieces: num.tryParse(piece),
            quantity: num.tryParse(piece),
            tonnage: totalTonnage);
      } else {
        tonnageController[i].text = tonPerPiece.toStringAsFixed(3);
        itemList?[i] = itemList![i].copyWith(
            pieces: num.tryParse(piece),
            quantity: num.tryParse(piece),
            tonnage: tonPerPiece);
      }
    }

    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (int i = 0; i < itemList!.length; i++) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                if (details.isNotEmpty && itemList!.length > 1)
                  Container(
                    margin: const EdgeInsets.only(right: 5),
                    child: GestureDetector(
                      onTap: () {
                        if (OnRemovedPressed != null) {
                          OnRemovedPressed!(details.length - 1);
                        }
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.red.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: Colors.redAccent),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: const [
                            Icon(Icons.delete_outline,
                                size: 18, color: Colors.redAccent),
                            SizedBox(width: 4),
                            Text(
                              "Remove Product",
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.redAccent,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            ProductTypeSector<OrderProductDetailWrapper>(
              key: productTypeState,
              maxSelection: 1,
              id: id ?? "",
              controller: productType[i],
              items: [],
              valueClear: () {
                if (valueClear != null) {
                  valueClear!(i);
                }
              },
              title: "Product Type",
              onChanged: (list) {
                final original = list.map((e) => e.inner).toList();
                selectProduct(original, i);
              },
            ),
            gap2,
            NewInputCard(
              controller: piecesController[i],
              formatter: true,
              showValidator: true,
              textInputFormatter: [
                FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*$')),
              ],
              title: "Pieces ",
              onChange: (va) {
                pieceChanged!(va, i);
                // tonnageCalculation(va,i);
              },
              label: "Enter pieces",
            ),
            gap2,
         if(ProductUtils.isStructura(
                    productCode ?? ""))   NewInputCard(
              controller: tonnageController[i],
              title: "Tonnage",
              label: "Auto Fetch",
              height: 80,
              readOnly: true,
              prefixIcon: RectangularCentericon(
                width: 70,
                height: 50,
                text: "TON",
              ),
            ),
            gap2,
            NewInputCard(
              controller: priceController[i],
              formatter: true,
              readOnly: readonly,
              showValidator: !isPriceAssign,
              title: "Price",
              label: "Price",
              height: 80,
              onChange: (va) {
                priceChange!(va, i);
              },
              textInputFormatter: [
                FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*$')),
              ],
              prefixIcon: RectangularCentericon(
                width: 50,
                height: 50,
                text: "$rupee",
              ),
            ),
            gap2,
            if (itemList!.length - 1 == i)
              TextButton.icon(
                onPressed: onAddPressed,
                label: const Text("Add Product"),
                icon: const Icon(Icons.add, color: AppColors.secondaryThem),
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
              ),
            gap2,
            const Divider(color: AppColors.secondary),
          ],
        ],
      ),
    );
  }
}

class DurashineProductSectionLead extends StatelessWidget {
  final GlobalKey<FormState>? formKey;
  final String title;
  final bool isPriceAssign;

  /// Dropdown 1 - Product Type
  final List<update.ProductDetail>? itemList;
  final String? id;
  final update.ProductDetail? selectedProduct;
  final Function(update.ProductDetail?) productChanged;

  /// Dropdown 2 - Quantity Type
  final Function(String)? pieceChanged;
  final Function(String)? tonnageChange;
  final Function(String)? priceChange;

  /// Text fields
  final TextEditingController productType;
  final TextEditingController piecesController;
  final TextEditingController tonnageController;
  final TextEditingController priceController;

  /// Button callback
  final VoidCallback? onAddPressed;
  final Function(int)? OnRemovedPressed;
  final VoidCallback? valueClear;
  final GlobalKey<ProductTypeSectorState>? productTypeState;
  const DurashineProductSectionLead({
    Key? key,
    this.formKey,
    this.isPriceAssign = true,
    this.title = "Product Details",
    this.itemList,
    this.id,
    required this.selectedProduct,
    required this.productChanged,
    this.pieceChanged,
    this.tonnageChange,
    this.priceChange,
    required this.productType,
    required this.piecesController,
    required this.tonnageController,
    required this.priceController,
    this.onAddPressed,
    this.OnRemovedPressed,
    this.valueClear,
    this.productTypeState,
  });
  @override
  Widget build(BuildContext context) {
    const gap2 = SizedBox(height: 15);
    final List<update.ProductDetail> details = itemList ?? [];
    selectProduct(List<update.ProductDetail> list) {
      if (list.isNotEmpty) {
        productChanged(list[0]);
      }
    }

    return Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (int i = 0; i < itemList!.length; i++) ...[
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  if (details.length > 0)
                    Container(
                      margin: const EdgeInsets.only(right: 5),
                      child: GestureDetector(
                        onTap: () {
                          if (OnRemovedPressed != null) {
                            OnRemovedPressed!(i);
                          }
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.red.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: Colors.redAccent),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: const [
                              Icon(Icons.delete_outline,
                                  size: 18, color: Colors.redAccent),
                              SizedBox(width: 4),
                              Text(
                                "Remove Product",
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.redAccent,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              gap2,
              NewInputCard(
                label: "",
                readOnly: true,
                textInputFormatter: [
                  FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*$')),
                ],
                controller: TextEditingController(
                    text: itemList![i].typeName.toString()),
                title: "Product Type ",
                hint: "Select Product Type",
                height: 80,
                validator: (value) {
                  return null;
                },
              ),
              gap2,
              NewInputCard(
                label: "",
                readOnly: true,
                textInputFormatter: [
                  FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*$')),
                ],
                validatorMessage: "",
                controller:
                    TextEditingController(text: itemList![i].pieces.toString()),
                title: "Pieces",
                height: 80,
                validator: (value) {
                  return null;
                },
              ),
              NewInputCard(
                label: "",
                readOnly: true,
                textInputFormatter: [
                  FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*$')),
                ],
                validatorMessage: "",
                controller: TextEditingController(
                    text: itemList![i].tonnage.toString()),
                title: "Tonnage ",
                height: 80,
                prefixIcon: RectangularCentericon(
                  width: 70,
                  height: 50,
                  text: "TON",
                ),
                validator: (value) {
                  return null;
                },
              ),
              NewInputCard(
                label: "",
                readOnly: true,
                textInputFormatter: [
                  FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*$')),
                ],
                validatorMessage: "",
                controller:
                    TextEditingController(text: itemList![i].rate.toString()),
                title: "Price",
                height: 80,
                prefixIcon: RectangularCentericon(
                  width: 50,
                  height: 50,
                  text: "$rupee",
                ),
                validator: (value) {
                  return null;
                },
              ),
              gap2,
            ],
            if (details.isNotEmpty)
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(
                    margin: const EdgeInsets.only(right: 5),
                    child: GestureDetector(
                      onTap: () {
                        if (OnRemovedPressed != null) {
                          OnRemovedPressed!(details.length - 1);
                        }
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.red.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: Colors.redAccent),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: const [
                            Icon(Icons.delete_outline,
                                size: 18, color: Colors.redAccent),
                            SizedBox(width: 4),
                            Text(
                              "Remove Product",
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.redAccent,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            gap1,
            ProductTypeSector<LeadProductDetailWrapper>(
              key: productTypeState,
              maxSelection: 1,
              id: id ?? "",
              controller: productType,
              items: [],
              valueClear: valueClear,
              title: "Product Type",
              onChanged: (list) {
                debugPrint(" product type: $list");
                final original = list.map((e) => e.inner).toList();
                selectProduct(original);
              },
            ),
            gap2,
            NewInputCard(
              controller: piecesController,
              formatter: true,
              showValidator: true,
              textInputFormatter: [
                FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*$')),
              ],
              title: "Pieces ",
              onChange: (va) {
                pieceChanged!(va);
              },
              label: "Enter quantity in pieces",
            ),
            gap2,
            NewInputCard(
              controller: tonnageController,
              title: "Tonnage",
              label: "Auto Fetch",
              height: 80,
              readOnly: true,
              prefixIcon: RectangularCentericon(
                width: 70,
                height: 50,
                text: "TON",
              ),
            ),
            gap2,
            NewInputCard(
              controller: priceController,
              formatter: true,
              showValidator: true,
              title: "Price ",
              label: "Enter Amount",
              height: 80,
              onChange: priceChange,
              textInputFormatter: [
                FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*$')),
              ],
              prefixIcon: RectangularCentericon(
                width: 50,
                height: 50,
                text: "$rupee",
              ),
            ),
            gap2,
            // TextButton.icon(
            //   onPressed: onAddPressed,
            //   label: const Text("Add Product"),
            //   icon: const Icon(Icons.add, color: AppColors.secondaryThem),
            //   style: TextButton.styleFrom(
            //     padding: EdgeInsets.zero,
            //     tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            //   ),
            // ),
            TextButton.icon(
              onPressed: onAddPressed,
              icon: const Icon(
                Icons.add_rounded,
                size: 20,
              ),
              label: const Text(
                "Add Product",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                ),
              ),
              style: TextButton.styleFrom(
                foregroundColor: AppColors.secondaryThem,
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
            gap2,
            const Divider(color: AppColors.secondary),
          ],
        ));
  }
}
