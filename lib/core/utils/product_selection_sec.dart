// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:prabhusteels/core/constants/app_styles.dart';
// import 'package:prabhusteels/core/utils/durashine_proct_section.dart';
// import 'package:prabhusteels/core/widgets/custom_dropdown.dart';
// import 'package:prabhusteels/core/widgets/new_input_card.dart';
// import 'package:prabhusteels/Se/feature/create_order/model/model_product.dart';
// import 'package:prabhusteels/core/widgets/round_icon_widget.dart';
// import 'package:prabhusteels/Se/feature/create_order/model/model_createorder.dart';


// class ProductSelectionSection extends StatelessWidget {
//   final GlobalKey<FormState> formKey;

//   /// Product dropdown
//   final List<ProductDetail> productList;
//   final ProductModel? selectedProduct;
//   final Function(ProductModel) onProductChanged;

//   /// Tata Tiscon callbacks and data
//   final List<dynamic> tataDetails; // can be List<ProductDetailLead> or other models
//   final Function(int) onRemoveTataItem;
//   final VoidCallback onAddTataItem;
//   final Function(dynamic) onTataTypeSelected;
//   final TextEditingController tataQuantityController;
//   final TextEditingController tataPriceController;
//   final List<dynamic> tataTypeList;
//   final dynamic tataSelectedType;

//   /// Durashine callbacks and data
//   final List<ProductModel> durashineProductList;
//   final List<ProductModel> durashineQuantityTypeList;
//   final ProductModel? durashineSelectedProduct;
//   final ProductModel? durashineSelectedQuantityType;
//   final Function(ProductModel?) onDurashineProductChanged;
//   final Function(String?) onDurashineQuantityTypeChanged;
//   final TextEditingController durashinePiecesController;
//   final TextEditingController durashineTonnageController;
//   final TextEditingController durashinePriceController;

//   const ProductSelectionSection({
//     super.key,
//     required this.formKey,
//     required this.productList,
//     required this.selectedProduct,
//     required this.onProductChanged,

//     // Tata Tiscon
//     required this.tataDetails,
//     required this.onRemoveTataItem,
//     required this.onAddTataItem,
//     required this.onTataTypeSelected,
//     required this.tataQuantityController,
//     required this.tataPriceController,
//     required this.tataTypeList,
//     required this.tataSelectedType,

//     // Durashine
//     required this.durashineProductList,
//     required this.durashineQuantityTypeList,
//     required this.durashineSelectedProduct,
//     required this.durashineSelectedQuantityType,
//     required this.onDurashineProductChanged,
//     required this.onDurashineQuantityTypeChanged,
//     required this.durashinePiecesController,
//     required this.durashineTonnageController,
//     required this.durashinePriceController,
//   });

//   @override
//   Widget build(BuildContext context) {
//     const gap2 = SizedBox(height: 15);

//     return Form(
//       key: formKey,
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           AppTexts.Subheading("Product Type and Quantity"),
//           gap2,
//           AppTexts.fw4fz4(
//             "Select the type and quantity, then enter the amount to book your order.",
//             color: AppColors.secondaryLightText,
//           ),
//           gap2,

//           /// Product dropdown (not reactive, parent handles Obx)
//           CustomDropDownWidget<ProductModel>(
//             isValidator: true,
//             title: "Product Category",
//             suffixIconData: Icons.keyboard_arrow_down,
//             getItemTAble: (ak) => ak.productName ?? "",
//             hintText: "Select product category",
//             onSuffixIcon: () {},
//             onChanged: (va) => onProductChanged(va!),
//             itemList: productList,
//             selectedItem: selectedProduct,
//           ),

//           gap2,

//           /// Conditional section
//           if (selectedProduct?.productName?.toLowerCase() == "tata tiscon")
//             TataTisconSection(
//               details: tataDetails,
//               onRemove: onRemoveTataItem,
//               onAdd: onAddTataItem,
//               onTypeSelected: onTataTypeSelected,
//               quantityController: tataQuantityController,
//               priceController: tataPriceController,
//               typeList: tataTypeList,
//               selectedType: tataSelectedType,
//             )
//           else
//             DurashineProductSection(
//               formKey: formKey,
//               productList: durashineProductList,
//               selectedProduct: durashineSelectedProduct,
//               onProductChanged: onDurashineProductChanged,
//               quantityTypeList: [],
//               selectedQuantityType: "",
//               onQuantityTypeChanged: onDurashineQuantityTypeChanged,
//               piecesController: durashinePiecesController,
//               tonnageController: durashineTonnageController,
//               priceController: durashinePriceController,
//             ),
//         ],
//       ),
//     );
//   }
// }
// class TataTisconSection extends StatelessWidget {
//   final List<dynamic> details;
//   final Function(int) onRemove;
//   final VoidCallback onAdd;
//   final Function(dynamic) onTypeSelected;
//   final TextEditingController quantityController;
//   final TextEditingController priceController;
//   final List<dynamic> typeList;
//   final dynamic selectedType;

//   const TataTisconSection({
//     required this.details,
//     required this.onRemove,
//     required this.onAdd,
//     required this.onTypeSelected,
//     required this.quantityController,
//     required this.priceController,
//     required this.typeList,
//     required this.selectedType,
//   });

//   @override
//   Widget build(BuildContext context) {
//     const gap2 = SizedBox(height: 15);

//     return Column(
//       children: [
//         for (int i = 0; i < details.length; i++) ...[
//           Row(
//             key: ValueKey("tata_row_$i"), 
//             children: [
//               Expanded(
//                 flex: 2,
//                 child: CustomDropDownWidget<dynamic>(
//                   title: "Types",
//                   isReadOnly: true,
//                   suffixIconData: Icons.keyboard_arrow_down,
//                   getItemTAble: (ak) => ak.typeName ?? "",
//                   hintText: details[i].typeName,
//                   onSuffixIcon: () {},
//                   onChanged: (va) {},
//                   itemList: const [],
//                   selectedItem: details[i],
//                 ),
//               ),
//               SizedBox(width: AppSpacings.marginWidth),
//               Expanded(
//                 flex: 2,
//                 child: NewInputCard(
//                   label: "0 Ton",
//                   showValidator: true,
//                   readOnly: true,
//                   controller: TextEditingController(
//                     text: details[i].count.toString(),
//                   ),
//                   title: "Quantity in Ton",
//                   height: 80,
//                 ),
//               ),
//               SizedBox(width: AppSpacings.marginWidth),
//               Padding(
//                 padding: const EdgeInsets.only(top: 25),
//                 child: AppcustomRoundIconWidegt(
//                   size: 42,
//                   backgroundColor: AppColors.secondary,
//                   icon: Icons.remove,
//                   iconColor: AppColors.white,
//                   onTap: () => onRemove(i),
//                 ),
//               ),
//             ],
//           ),
//           gap2,
//           NewInputCard(
//             label: "",
//             showValidator: true,
//             readOnly: true,
//             title: "Price",
//             controller: TextEditingController(
//               text: details[i].totalAmount.toString(),
//             ),
//             height: 80,
//           ),
//           gap2,
//         ],
//         Row(
//           children: [
//             Expanded(
//               flex: 2,
//               child: CustomDropDownWidget<dynamic>(
//                 title: "Types",
//                 suffixIconData: Icons.keyboard_arrow_down,
//                 getItemTAble: (ak) => ak.typeName ?? "",
//                 hintText: "",
//                 isValidator: true,
//                 onSuffixIcon: () {},
//                 onChanged: onTypeSelected,
//                 itemList: typeList,
//                 selectedItem: selectedType,
//               ),
//             ),
//             SizedBox(width: AppSpacings.marginWidth),
//             Expanded(
//               flex: 2,
//               child: NewInputCard(
//                 label: "",
//                 showValidator: true,
//                 controller: quantityController,
//                 title: "Quantity In Ton",
//                 height: 80,
//               ),
//             ),
//             SizedBox(width: AppSpacings.marginWidth),
//             Padding(
//               padding: const EdgeInsets.only(top: 25),
//               child: AppcustomRoundIconWidegt(
//                 size: 42,
//                 backgroundColor: AppColors.secondary,
//                 icon: Icons.add,
//                 iconColor: AppColors.white,
//                 onTap: onAdd,
//               ),
//             ),
//           ],
//         ),
//         gap2,
//         NewInputCard(
//           label: "Enter Price",
//           showValidator: true,
//           controller: priceController,
//           title: "Price",
//           height: 80,
//         ),
//         gap2,
//         const Divider(color: AppColors.secondary),
//       ],
//     );
//   }
// }
