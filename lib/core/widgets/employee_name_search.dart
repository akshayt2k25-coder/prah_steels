import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:prabhusteels/Dsm/repositorydsm.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/utils/app_dialogue.dart';
import 'package:prabhusteels/core/widgets/textfield_search.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_simple_multiselect/flutter_simple_multiselect.dart';
import 'package:prabhusteels/Sm/features/sales_target_&_acheivement/model/model_sales_target_&_acheivement.dart';

class SearchEmployeeByNmae extends StatefulWidget {
  final int maxSelection;
  final String id;
  final String productId;
  final ValueChanged<List<EmployeeModel>> onChanged;
  final TextEditingController? controller;
  List<EmployeeModel> items;
  final String? title;
  SearchEmployeeByNmae(
      {required this.maxSelection,
      required this.onChanged,
      Key? key,
      required this.productId,
      this.items = const [],
      this.title,
      required this.id,
      this.controller})
      : super(key: key);
  @override
  State<SearchEmployeeByNmae> createState() => SearchEmployeeByNmaeState();
}

class SearchEmployeeByNmaeState extends State<SearchEmployeeByNmae> {
  bool isLoading = false;
  List<EmployeeModel> selectedItems = [];
  late FToast fToast;
  @override
  void initState() {
    fToast = FToast();
    fToast.init(context);
    selectedItems = widget.items.isNotEmpty ? widget.items : [];
    super.initState();
  }

  clearList() {
    selectedItems.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.title?.isNotEmpty == true) ...[
          Text(
            widget.title!,
            style: GoogleFonts.poppins(
                fontSize: 13.sp,
                fontWeight: FontWeight.w400,
                color: AppColors.secondary),
          ),
          const SizedBox(height: 8),
        ],
        FlutterMultiselect<EmployeeModel>(
            controller: widget.controller,
            autofocus: false,
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
            enableBorderColor: Colors.grey.shade400,
            focusedBorderColor: Colors.grey.shade400,
            backgroundColor: AppColors.primary,
            suggestionsBoxBackgroundColor: Colors.white,
            borderRadius: 10,
            borderSize: 1,
            multiselect: false,
            inputDecoration: InputDecoration(
              hintText: "Search customer names",
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 15, vertical: 0),
              errorStyle: TextStyle(fontSize: 1, color: Colors.red),
            ),
            textStyle: const TextStyle(
                fontFamily: 'Roboto',
                fontSize: 14,
                color: Colors.black,
                fontWeight: FontWeight.normal),
            suggestionsBoxRadius: 12,
            resetTextOnSubmitted: true,
            minTextFieldWidth: 300,
            validator: (value) {
              if (selectedItems.length < widget.maxSelection) {
                return "Min ${widget.maxSelection} employee${widget.maxSelection == 1 ? '' : 's'} required";
              }
              return null;
            },
            suggestionsBoxMaxHeight: 300,
            length: selectedItems.length,
            isLoading: isLoading,
            tagBuilder: (context, index) => SelectTag(
                  index: index,
                  label: '${selectedItems[index].name}',
                  onDeleted: (value) {
                    selectedItems.removeAt(index);
                    setState(() {});
                    widget.onChanged.call(selectedItems);
                  },
                ),
            suggestionBuilder: (context, state, data) {
              var existingIndex = selectedItems.indexWhere(
                  (element) => element.employeeId == data.employeeId);
              var selectedData = data;
              return Material(
                  color: Colors.white,
                  child: GestureDetector(
                    onPanDown: (_) {
                      var existingIndex = selectedItems.indexWhere(
                          (element) => element.employeeId == data.employeeId);
                      if (existingIndex >= 0) {
                        selectedItems.removeAt(existingIndex);
                      } else {
                        if (selectedItems.length >= widget.maxSelection) {
                          AppDialog.showToast(
                              "You can only select ${widget.maxSelection} employee",
                              isError: true);
                          /*fToast.showToast(
                            child: Center(
                              child: showToastMessage(msg: ,
                                  iconColor: Colors.red,icon: Icons.close_rounded),
                            ));*/
                          return;
                        }
                        selectedItems.add(data);
                      }
                      state.selectAndClose(data);
                      setState(() {});
                      widget.onChanged.call(selectedItems);
                    },
                    child: ListTile(
                      selected: existingIndex >= 0,
                      titleTextStyle: TextStyle(
                          fontSize: 14,
                          color:
                              existingIndex >= 0 ? Colors.white : Colors.black),
                      trailing:
                          existingIndex >= 0 ? const Icon(Icons.close) : null,
                      selectedColor: Colors.white,
                      selectedTileColor: AppColors.primary,
                      title: Text('${selectedData.name} '),
                    ),
                  ));
            },
            suggestionsBoxElevation: 0,
            findSuggestions: (String searchkey) async {
              debugPrint("the query is here$searchkey");
              if (searchkey.isEmpty) {
                selectedItems.clear();
                return [];
              }
              setState(() {
                isLoading = true;
              });
              var data = await searchFunctionAsync(
                  searchkey, widget.id, widget.productId);
              setState(() {
                isLoading = false;
              });
              return data;
            }),
      ],
    );
  }

  Future<List<EmployeeModel>> searchFunctionAsync(
      searchkey, String id, String productId) async {
    var response = await DsmRepository().searchEmployeeByName(
        typeId: id, name: searchkey, productId: productId);
    if (response.isNotEmpty) {
      return response;
    } else {
      return [];
    }
  }
}
