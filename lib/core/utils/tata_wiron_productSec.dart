import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_createorder.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/custom_dropdown.dart';
import 'package:prabhusteels/core/widgets/new_input_card.dart';
import 'package:prabhusteels/core/widgets/round_icon_widget.dart';

class TataTisconSection extends StatelessWidget {
  final List<dynamic> currentDetails;
  final List<dynamic> productTypeList;
  final dynamic? selectedType;
  final List< TextEditingController> quantityController;
  final List<TextEditingController >rateController;
  final Function(int index) onRemoveItem;
  final Function() onAddItem;
  final Function(int index, dynamic value) onSelectType;
  final Function(int index, String data) quantityChange;
  final Function(int index, String data) priceChange;
 final bool readonly;
   TataTisconSection({
    super.key,
    required this.currentDetails,
    required this.productTypeList,
    required this.selectedType,

    required this.onRemoveItem,
    required this.onAddItem,
    required this.onSelectType,
    required this.quantityChange,
    required this.priceChange, required this.quantityController, required this.rateController,  this.readonly=false,
  });

  

  @override
  Widget build(BuildContext context) { 

    return Obx(
    () {
        return Column(
          children: [
            /// Existing items
            for (int i = 0; i < currentDetails.length; i++) ...[
              Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: CustomDropDownWidget<dynamic>(
                      title: "Types",
                      suffixIconData: Icons.keyboard_arrow_down,
                      getItemTAble: (ak) => ak.typeName ?? "",
                      hintText: "",
                      isValidator: true,
                      onSuffixIcon: () {},
                      onChanged: (va) => onSelectType(i, va!),
                      itemList: productTypeList,
                      selectedItem: productTypeList.firstWhereOrNull(
                          (e) => e.typeName == currentDetails[i].typeName),
                    ),
                  ),
                  const SizedBox(width: 10),
        
                  /// QUANTITY INPUT
                  Expanded(
                    flex: 2,
                    child: NewInputCard(
                      label: "",
                      showValidator: true,
                      password: false,
                      validatorMessage: "Please enter quantity",
                      formatter: true,
                      textInputFormatter: [
                        FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*$')),
                      ],
                      controller:quantityController[i],
                      title: "Quantity In Ton",
                      height: 80,
                      onChange: (va) => quantityChange(i, va),
                    ),
                  ),
                  const SizedBox(width: 10),
        
                  /// ADD BUTTON
                  Padding(
                    padding: EdgeInsets.only(top: 25),
                    child: Row(
                      children: [
                       if(currentDetails.length - 1==i&&currentDetails.length >1) ...[
                        AppcustomRoundIconWidegt(
                            size: 36,
                            backgroundColor: AppColors.secondary,
                            icon:   Icons.remove,
                            iconColor: AppColors.white,
                            onTap: () {
                          
                           onRemoveItem(i);
                               
                            }),
                            SizedBox(width: 2,)

                       ] ,
                        AppcustomRoundIconWidegt(
                            size:currentDetails.length - 1==i?36: 42,
                            backgroundColor: AppColors.secondary,
                            icon:   currentDetails.length - 1 != i?Icons.remove:Icons.add,
                            iconColor: AppColors.white,
                            onTap: () {
                              currentDetails.length - 1 != i
                                  ? onRemoveItem(i)
                                  : onAddItem();
                            }),
                      ],
                    ),
                  ),
                ],
              ),
        
              const SizedBox(height: 20),
        
              /// PRICE INPUT
              NewInputCard(
                label: "Enter Price",
                showValidator: true,
                readOnly:readonly ,
                formatter: true,
                validatorMessage: "Enter Price",
                textInputFormatter: [
                  FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*$')),
                ],
                controller: rateController[i],
                title: "Price",
                height: 80,
                onChange: (va) => priceChange(i, va),
              ),
        
              const SizedBox(height: 20),
              Divider(color: AppColors.secondary),
            ],
        
            /// NEW ITEM ROW
          ],
        );
      }
    );
  }   
}
