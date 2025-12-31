import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/resources/repository.dart';
import 'package:prabhusteels/core/utils/app_dialogue.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_simple_multiselect/flutter_simple_multiselect.dart';
import 'package:prabhusteels/Se/feature/create_lead/model/model_leadlist.dart';

class EmployeeSelector extends StatefulWidget {
  final int maxSelection;
  final String id;
  final ValueChanged<List<Modelleadlist>> onChanged;
  final TextEditingController? controller;
  List<Modelleadlist> items;
  final String? title;
  final Function? valueClear;
  EmployeeSelector(
      {super.key,
      required this.maxSelection,
      required this.onChanged,
      this.items = const [],
      this.title,
      required this.id,
      this.controller,
      this.valueClear});
  @override
  State<EmployeeSelector> createState() => _EmployeeSelectorState();
}

class _EmployeeSelectorState extends State<EmployeeSelector> {
  bool isLoading = false;
  List<Modelleadlist> selectedItems = [];
  late FToast fToast;
  @override
  void initState() {
    fToast = FToast();
    fToast.init(context);
    selectedItems = widget.items.isNotEmpty ? widget.items : [];
    super.initState();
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
                    color: AppColors.secondary),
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
        FlutterMultiselect<Modelleadlist>(
            controller: widget.controller,
            autofocus: false,
            readOnly: selectedItems.isNotEmpty,
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
            enableBorderColor: Colors.grey.shade400,
            focusedBorderColor: Colors.grey.shade400,
            backgroundColor: AppColors.primary,
            suggestionsBoxBackgroundColor: Colors.white,
            borderRadius: 10,
            borderSize: 1,
            multiselect: false,
            inputDecoration: InputDecoration(
              isDense: true,
              hintText: "Search customer name",
               hintStyle: TextStyle(
                    fontSize: 15.sp,
                    color: AppColors.secondary.withOpacity(.8),
                  ),
              contentPadding:
                  EdgeInsets.symmetric(horizontal: 15, vertical: 17.h),
              errorStyle: TextStyle(fontSize: 1, color: Colors.red),
              suffixIcon: selectedItems.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        setState(() {
                          selectedItems.clear();
                          widget.controller?.clear();
                        });
                        // widget.onChanged.call(selectedItems);
                        if (widget.valueClear != null) widget.valueClear!();
                      },
                    )
                  : null,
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
                return "Min ${widget.maxSelection} customer${widget.maxSelection == 1 ? '' : 's'} required";
              }
              return null;
            },
            suggestionsBoxMaxHeight: 300,
            length: selectedItems.length,
            isLoading: isLoading,
            tagBuilder: (context, index) => SelectTag(
                  index: index,
                  label: '${selectedItems[index].customerName}',
                  onDeleted: (value) {
                    selectedItems.removeAt(index);
                    setState(() {});
                    widget.onChanged.call(selectedItems);
                  },
                ),
            suggestionBuilder: (context, state, data) {
              var existingIndex = selectedItems
                  .indexWhere((element) => element.id == data.id);
              var selectedData = data;
              return Material(
                  child: GestureDetector(
                onPanDown: (_) {
                  var existingIndex = selectedItems
                      .indexWhere((element) => element.id == data.id);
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
                  titleTextStyle: TextStyle(fontSize: 14, color: Colors.black),
                  trailing: existingIndex >= 0 ? const Icon(Icons.close) : null,
                  selectedColor: Colors.white,
                  title: RichText(
                    text: TextSpan(
                      style: TextStyle(fontSize: 14),
                      children: [
                        TextSpan(
                          text: '${selectedData.customerName} ',
                          style: TextStyle(color: AppColors.secondary),
                        ),
                        TextSpan(
                          text: ', Phone : ${selectedData.phone}',
                          style: TextStyle(color: AppColors.secondary),
                        ),
                      ],
                    ),
                  ),
                  // leading: Text(
                  //   '${selectedData.customerName} ',
                  //   style: TextStyle(
                  //     color: AppColors.secondary,
                  //   ),
                  // ),
                  // selectedTileColor: AppColors.lightGrey,
                  // title: Text('${selectedData.phone} '),
                ),
              ));
            },
            suggestionsBoxElevation: 0,
            findSuggestions: (String searchkey) async {
              debugPrint("the query is here$searchkey");
              if (searchkey.isEmpty) {
                return [];
              }
              setState(() {
                isLoading = true;
              });
              var data = await searchFunctionAsync(searchkey, widget.id);
              setState(() {
                isLoading = false;
              });
              return data;
            }),
      ],
    );
  }

  Future<List<Modelleadlist>> searchFunctionAsync(searchkey, String id) async {
    var response = await Repository().getLeadList(searchkey: searchkey, id: id);
    if (response.isNotEmpty) {
      return response;
    } else {
      return [];
    }
  }
}

class SelectTag extends StatelessWidget {
  const SelectTag({
    super.key,
    required this.label,
    required this.onDeleted,
    required this.index,
  });

  final String label;
  final ValueChanged<int> onDeleted;
  final int index;
  final Color darkAlias6 = const Color.fromRGBO(36, 37, 51, 0.06);

  @override
  Widget build(BuildContext context) {
    return Chip(
      backgroundColor: AppColors.secondary,
      padding: EdgeInsets.symmetric(vertical: 2, horizontal: 4),
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: Colors.red)),
      labelPadding:
          const EdgeInsets.only(left: 4.0, top: 0, bottom: 0, right: 6),
      label: Text(
        label,
        style: TextStyle(color: Colors.white, fontSize: 12),
      ),
      deleteIcon: const CircleAvatar(
        radius: 10,
        backgroundColor: Colors.white,
        child: Icon(
          Icons.close,
          size: 18,
          color: AppColors.secondary,
        ),
      ),
      onDeleted: () {
        onDeleted(index);
      },
    );
  }
}
