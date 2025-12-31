import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:prabhusteels/core/utils/app_dialogue.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/resources/repository.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_dealer.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_createorder.dart'
    as order;
import 'package:prabhusteels/Se/feature/all_lead/model/model_lead_update.dart'
    as lead;

class DealersSector extends StatefulWidget {
  final int maxSelection;
  final ValueChanged<List<DealerModel>> onChanged;
  List<DealerModel> items;
  final TextEditingController? controller;
  final String? title;
  final Function? valueClear;

  DealersSector({
    super.key,
    required this.maxSelection,
    required this.onChanged,
    this.items = const [],
    this.title,
    this.valueClear,
    this.controller,
  });

  @override
  State<DealersSector> createState() => _DealersSectorState();
}

class _DealersSectorState extends State<DealersSector> {
  final ValueNotifier<List<DealerModel>> selectedItemsNotifier =
      ValueNotifier([]);
  final ValueNotifier<bool> isLoadingNotifier = ValueNotifier(false);
  late FToast fToast;

  @override
  void initState() {
    super.initState();
    fToast = FToast()..init(context);
    selectedItemsNotifier.value = widget.items.isNotEmpty ? widget.items : [];
  }

  @override
  void dispose() {
    selectedItemsNotifier.dispose();
    isLoadingNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.title?.isNotEmpty == true) ...[
          Row(
            children: [
              Text(
                widget.title!,
                style: GoogleFonts.poppins(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w400,
                  color: AppColors.secondary,
                ),
              ),
              Text(
                "*",
                style: GoogleFonts.poppins(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w400,
                  color: AppColors.secondaryThem,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
        ],
        ValueListenableBuilder<List<DealerModel>>(
          valueListenable: selectedItemsNotifier,
          builder: (context, selectedItems, _) {
            return TypeAheadFormField<DealerModel>(
              textFieldConfiguration: TextFieldConfiguration(
                controller: widget.controller,
                decoration: InputDecoration(
                  isDense: true,
                  hintText: "Search dealer name or code",
                  hintStyle: TextStyle(
                    fontSize: 15.sp,
                    color: AppColors.secondary.withOpacity(.8),
                  ),
                  suffixIcon: selectedItems.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: () {
                            selectedItemsNotifier.value = [];
                            widget.controller?.clear();
                            widget.onChanged([]);
                            widget.valueClear?.call();
                          },
                        )
                      : null,
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 15, vertical: 15.h),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  errorStyle:
                      const TextStyle(fontSize: 1, color: Colors.transparent),
                ),
              ),
              suggestionsCallback: (String pattern) async {
                if (pattern.isEmpty) return [];
                isLoadingNotifier.value = true;
                final data = await searchFunctionAsyncDealer(pattern);
                isLoadingNotifier.value = false;
                return data;
              },
              itemBuilder: (context, DealerModel suggestion) {
                final alreadySelected = selectedItems.any(
                  (item) => item.dealerId == suggestion.dealerId,
                );
                return ListTile(
                  title: Text(suggestion.dealerName.toString()),
                  tileColor: alreadySelected
                      ? Colors.red.shade100
                      : Colors.transparent,
                  trailing: alreadySelected ? const Icon(Icons.check) : null,
                );
              },
              onSuggestionSelected: (DealerModel suggestion) {
                final exists = selectedItemsNotifier.value.any(
                  (item) => item.dealerId == suggestion.dealerId,
                );

                if (!exists) {
                  if (selectedItemsNotifier.value.length >=
                      widget.maxSelection) {
                    AppDialog.showToast(
                      "You can only select ${widget.maxSelection} dealer(s)",
                      isError: true,
                    );
                    return;
                  }

                  selectedItemsNotifier.value = [
                    ...selectedItemsNotifier.value,
                    suggestion,
                  ];
                }

                widget.controller?.text = suggestion.dealerName.toString();
                widget.onChanged(selectedItemsNotifier.value);
              },
              noItemsFoundBuilder: (context) => const Padding(
                padding: EdgeInsets.all(8.0),
                child: Text("No dealers found"),
              ),
              loadingBuilder: (context) => ValueListenableBuilder<bool>(
                valueListenable: isLoadingNotifier,
                builder: (context, isLoading, _) {
                  return isLoading
                      ? const Padding(
                          padding: EdgeInsets.all(8.0),
                          child: CircularProgressIndicator(),
                        )
                      : const SizedBox.shrink();
                },
              ),
              suggestionsBoxDecoration: SuggestionsBoxDecoration(
                borderRadius: BorderRadius.circular(10),
                elevation: 4,
                constraints: const BoxConstraints(maxHeight: 300),
              ),
              transitionBuilder: (context, suggestionsBox, controller) {
                return Scrollbar(
                  thumbVisibility: true,
                  child: suggestionsBox,
                );
              },
              validator: (value) {
                if (selectedItems.length < widget.maxSelection) {
                  return "Min ${widget.maxSelection} dealer(s) required";
                }
                return null;
              },
            );
          },
        ),
      ],
    );
  }

  Future<List<DealerModel>> searchFunctionAsyncDealer(String searchKey) async {
    return await Repository().getDealersList(searchkey: searchKey);
  }
}

class ProductTypeSector<T extends ProductDetailBase> extends StatefulWidget {
  final int maxSelection;
  final ValueChanged<List<T>> onChanged;
  final List<T> items;
  final String id;
  final TextEditingController? controller;
  final String? title;
  final double fontsize;
  final Function? valueClear;

  const ProductTypeSector({
    super.key,
    required this.maxSelection,
    required this.onChanged,
    this.items = const [],
    this.title,
    this.fontsize = 13,
    this.valueClear,
    this.controller,
    required this.id,
  });

  @override
  State<ProductTypeSector<T>> createState() => ProductTypeSectorState<T>();
}

class ProductTypeSectorState<T extends ProductDetailBase>
    extends State<ProductTypeSector<T>> {
  final ValueNotifier<List<T>> selectedItemsNotifier = ValueNotifier([]);
  final ValueNotifier<bool> isLoadingNotifier = ValueNotifier(false);
  late FToast fToast;

  @override
  void initState() {
    super.initState();
    fToast = FToast()..init(context);
    selectedItemsNotifier.value = widget.items.isNotEmpty ? widget.items : [];
  }

  @override
  void dispose() {
    selectedItemsNotifier.dispose();
    isLoadingNotifier.dispose();
    super.dispose();
  }

  void clearList() {
    selectedItemsNotifier.value = [];
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.title?.isNotEmpty == true) ...[
          Row(
            children: [
              Text(
                widget.title!,
                style: GoogleFonts.poppins(
                  fontSize: 13.sp,
                  // fontSize: widget.fontsize.sp,
                  fontWeight: FontWeight.w400,
                  color: AppColors.secondary,
                ),
              ),
              Text(
                " *",
                style: GoogleFonts.poppins(
                  fontSize: 13.sp,
                  //fontSize: widget.fontsize.sp,
                  fontWeight: FontWeight.w400,
                  color: AppColors.secondaryThem,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
        ],
        ValueListenableBuilder<List<T>>(
          valueListenable: selectedItemsNotifier,
          builder: (context, selectedItems, _) {
            return TypeAheadFormField<T>(
              textFieldConfiguration: TextFieldConfiguration(
                controller: widget.controller,
                decoration: InputDecoration(
                  isDense: true,
                  hint: Text(
                    "Search product type",
                    style: GoogleFonts.poppins(
                      fontSize: 14.sp,
                      color: AppColors.secondary.withOpacity(.8),
                    ),
                  ),
                  suffixIcon: selectedItems.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: () {
                            selectedItemsNotifier.value = [];
                            widget.controller?.clear();
                            widget.onChanged([]);
                            widget.valueClear?.call();
                          },
                        )
                      : null,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 17.h,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  errorStyle: const TextStyle(
                    fontSize: 1,
                    color: Colors.transparent,
                  ),
                ),
              ),
              suggestionsCallback: (String pattern) async {
                if (pattern.isEmpty) return [];
                isLoadingNotifier.value = true;
                final data = await searchFunctionAsync<T>(pattern, widget.id);
                isLoadingNotifier.value = false;
                return data;
              },
              itemBuilder: (context, T suggestion) {
                final alreadySelected = selectedItems.any(
                  (item) => item.productTypeId == suggestion.productTypeId,
                );
                return ListTile(
                  title: Text(suggestion.typeName.toString()),
                  tileColor: alreadySelected
                      ? Colors.red.shade100
                      : Colors.transparent,
                  trailing: alreadySelected ? const Icon(Icons.check) : null,
                );
              },
              onSuggestionSelected: (T suggestion) {
                final exists = selectedItemsNotifier.value.any(
                  (item) => item.productTypeId == suggestion.productTypeId,
                );

                if (!exists) {
                  if (selectedItemsNotifier.value.length >=
                      widget.maxSelection) {
                    AppDialog.showToast(
                      "You can only select ${widget.maxSelection} product type(s)",
                      isError: true,
                    );
                    return;
                  }

                  selectedItemsNotifier.value = [
                    ...selectedItemsNotifier.value,
                    suggestion,
                  ];
                }

                widget.controller?.text = suggestion.typeName.toString();
                widget.onChanged(selectedItemsNotifier.value);
              },
              noItemsFoundBuilder: (context) => const Padding(
                padding: EdgeInsets.all(8.0),
                child: Text("No product type found"),
              ),
              loadingBuilder: (context) => ValueListenableBuilder<bool>(
                valueListenable: isLoadingNotifier,
                builder: (context, isLoading, _) {
                  return isLoading
                      ? const Padding(
                          padding: EdgeInsets.all(8.0),
                          child: CircularProgressIndicator(),
                        )
                      : const SizedBox.shrink();
                },
              ),
              suggestionsBoxDecoration: SuggestionsBoxDecoration(
                borderRadius: BorderRadius.circular(10),
                elevation: 4,
                constraints: const BoxConstraints(maxHeight: 300),
              ),
              transitionBuilder: (context, suggestionsBox, controller) {
                return Scrollbar(
                  thumbVisibility: true,
                  child: suggestionsBox,
                );
              },
              validator: (value) {
                if (selectedItems.length < widget.maxSelection) {
                  return "Min ${widget.maxSelection} product type(s) required";
                }
                return null;
              },
            );
          },
        ),
      ],
    );
  }

  Future<List<T>> searchFunctionAsync<T extends ProductDetailBase>(
    String searchKey,
    String id,
  ) async {
    if (T == OrderProductDetailWrapper) {
      final list = await Repository().getOrderProductSearch(id, searchKey);
      return list.map((e) => OrderProductDetailWrapper(e) as T).toList();
    } else if (T == LeadProductDetailWrapper) {
      final list = await Repository().getLeadProductSearch(id, searchKey);
      return list.map((e) => LeadProductDetailWrapper(e) as T).toList();
    }

    return [];
  }
}

class OrderProductDetailWrapper implements ProductDetailBase {
  final order.ProductDetail inner;
  OrderProductDetailWrapper(this.inner);

  @override
  int? get productTypeId => inner.productTypeId;

  @override
  String? get typeName => inner.typeName;
}

class LeadProductDetailWrapper implements ProductDetailBase {
  final lead.ProductDetail inner;
  LeadProductDetailWrapper(this.inner);

  @override
  int? get productTypeId => inner.productTypeId;

  @override
  String? get typeName => inner.typeName;
}

abstract class ProductDetailBase {
  int? get productTypeId;
  String? get typeName;
}

// class ProductTypeSector extends StatefulWidget {
//   final int maxSelection;
//   final ValueChanged<List<order.ProductDetail>> onChanged;
//   List<order.ProductDetail> items;
//   final String id;
//   final TextEditingController? controller;
//   final String? title;
//   final Function? valueClear;

//   ProductTypeSector({
//     super.key,
//     required this.maxSelection,
//     required this.onChanged,
//     this.items = const [],
//     this.title,
//     this.valueClear,
//     this.controller, required this.id,
//   });

//   @override
//   State<ProductTypeSector> createState() => ProductTypeSectorState();
// }

// class ProductTypeSectorState extends State<ProductTypeSector> {
//   final ValueNotifier<List<order.ProductDetail>> selectedItemsNotifier = ValueNotifier([]);
//   final ValueNotifier<bool> isLoadingNotifier = ValueNotifier(false);
//   late FToast fToast;

//   @override
//   void initState() {
//     super.initState();
//     fToast = FToast()..init(context);
//     selectedItemsNotifier.value = widget.items.isNotEmpty ? widget.items : [];
//   }

//   @override
//   void dispose() {
//     selectedItemsNotifier.dispose();
//     isLoadingNotifier.dispose();
//     super.dispose();
//   }
//   clearList() {
//     selectedItemsNotifier.value.clear();
//   }
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         if (widget.title?.isNotEmpty == true) ...[
//           Row(
//             children: [
//               Text(
//                 widget.title!,
//                 style: GoogleFonts.poppins(
//                   fontSize: 13.sp,
//                   fontWeight: FontWeight.w400,
//                   color: AppColors.secondary,
//                 ),
//               ),
//               Text(
//                 "*",
//                 style: GoogleFonts.poppins(
//                   fontSize: 13.sp,
//                   fontWeight: FontWeight.w400,
//                   color: AppColors.secondaryThem,
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 8),
//         ],
//         ValueListenableBuilder<List<order.ProductDetail>>(
//           valueListenable: selectedItemsNotifier,
//           builder: (context, selectedItems, _) {
//             return TypeAheadFormField<order.ProductDetail>(
//               textFieldConfiguration: TextFieldConfiguration(
//                 controller: widget.controller,
//                 decoration: InputDecoration(
//                   isDense: true,
//                   hintText: "Search Product Type",
//                   suffixIcon: selectedItems.isNotEmpty
//                       ? IconButton(
//                           icon: const Icon(Icons.clear),
//                           onPressed: () {
//                             selectedItemsNotifier.value = [];
//                             widget.controller?.clear();
//                             widget.onChanged([]);
//                             widget.valueClear?.call();
//                           },
//                         )
//                       : null,
//                   contentPadding:
//                       EdgeInsets.symmetric(horizontal: 15, vertical: 17.h),
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                   errorStyle: const TextStyle(fontSize: 1, color: Colors.transparent),
//                 ),
//               ),
//               suggestionsCallback: (String pattern) async {
//                 if (pattern.isEmpty) return [];
//                 isLoadingNotifier.value = true;
//                 final data = await searchFunctionAsyncDealer(pattern,widget.id);
//                 isLoadingNotifier.value = false;
//                 return data;
//               },
//               itemBuilder: (context, order.ProductDetail suggestion) {
//                 final alreadySelected = selectedItems.any(
//                   (item) => item.productTypeId == suggestion.productTypeId,
//                 );
//                 return ListTile(
//                   title: Text(suggestion.typeName.toString()),
//                   tileColor: alreadySelected ? Colors.red.shade100 : Colors.transparent,
//                   trailing: alreadySelected ? const Icon(Icons.check) : null,
//                 );
//               },
//               onSuggestionSelected: (order.ProductDetail suggestion) {
//                 final exists = selectedItemsNotifier.value.any(
//                   (item) => item.productTypeId == suggestion.productTypeId,
//                 );

//                 if (!exists) {
//                   if (selectedItemsNotifier.value.length >= widget.maxSelection) {
//                     AppDialog.showToast(
//                       "You can only select ${widget.maxSelection} dealer(s)",
//                       isError: true,
//                     );
//                     return;
//                   }

//                   selectedItemsNotifier.value = [
//                     ...selectedItemsNotifier.value,
//                     suggestion,
//                   ];
//                 }

//                 widget.controller?.text = suggestion.typeName.toString();
//                 widget.onChanged(selectedItemsNotifier.value);
//               },
//               noItemsFoundBuilder: (context) => const Padding(
//                 padding: EdgeInsets.all(8.0),
//                 child: Text("No dealers found"),
//               ),
//               loadingBuilder: (context) => ValueListenableBuilder<bool>(
//                 valueListenable: isLoadingNotifier,
//                 builder: (context, isLoading, _) {
//                   return isLoading
//                       ? const Padding(
//                           padding: EdgeInsets.all(8.0),
//                           child: CircularProgressIndicator(),
//                         )
//                       : const SizedBox.shrink();
//                 },
//               ),
//               suggestionsBoxDecoration: SuggestionsBoxDecoration(
//                 borderRadius: BorderRadius.circular(10),
//                 elevation: 4,
//                 constraints: const BoxConstraints(maxHeight: 300),
//               ),
//               transitionBuilder: (context, suggestionsBox, controller) {
//                 return Scrollbar(
//                   thumbVisibility: true,
//                   child: suggestionsBox,
//                 );
//               },
//               validator: (value) {
//                 if (selectedItems.length < widget.maxSelection) {
//                   return "Min ${widget.maxSelection} dealer(s) required";
//                 }
//                 return null;
//               },
//             );
//           },
//         ),
//       ],
//     );
//   }

//  Future<List<order.ProductDetail>> searchFunctionAsyncDealer(
//     String searchKey, String id) async {
//   List<order.ProductDetail> result =
//       await Repository().getProductSearch(id, searchKey);

//   return result; // valid, because function is async
// }
// }
