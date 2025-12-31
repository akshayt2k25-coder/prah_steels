import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';

class CustomDropDownWidget<T> extends StatefulWidget {
  final String title;
  final double fontsize;
  final double horizontal;
  final double vertical;
  final List<T> itemList;
  final IconData suffixIconData;
  final T? selectedItem;
  final String? hintText;
  final ValueChanged<T?> onChanged;
  final String Function(T) getItemTAble;
  final bool isValidator;
  final bool isReadOnly;
  final VoidCallback? onSuffixIcon;

  const CustomDropDownWidget({
    super.key,
    required this.title,
    this.horizontal = 0,
    this.vertical = 14,
    this.fontsize = 13,
    this.suffixIconData = Icons.arrow_drop_down,
    required this.getItemTAble,
    required this.itemList,
    this.isValidator = false,
    required this.onChanged,
    this.onSuffixIcon,
    required this.selectedItem,
    this.hintText,
    this.isReadOnly = false,
  });

  @override
  _CustomDropDownWidgetState<T> createState() =>
      _CustomDropDownWidgetState<T>();
}

class _CustomDropDownWidgetState<T> extends State<CustomDropDownWidget<T>> {
  final GlobalKey<DropdownButton2State> dropdownKey =
      GlobalKey<DropdownButton2State>();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.title.isNotEmpty) ...[
          Row(
            children: [
              Text(
                widget.title,
                style: GoogleFonts.poppins(
                  fontSize: widget.fontsize.sp,
                  fontWeight: FontWeight.w400,
                  color: AppColors.secondary,
                ),
              ),
              if (widget.isValidator) ...[
                const SizedBox(width: 4),
                Text(
                  "*",
                  style: GoogleFonts.poppins(
                    fontSize: widget.fontsize.sp,
                    fontWeight: FontWeight.w400,
                    color: AppColors.secondaryThem,
                  ),
                ),
              ]
            ],
          ),
          const SizedBox(height: 8),
        ],

        // ----------------------- DROPDOWN ----------------------
        DropdownButtonFormField2<T>(
          key: dropdownKey,
          decoration: dropdownDecoration.copyWith(
            contentPadding: EdgeInsets.symmetric(
                horizontal: widget.horizontal, vertical: widget.vertical),
          ),
          isExpanded: true,
          hint: Text(
            widget.hintText ?? "Select",
            style: GoogleFonts.poppins(
              fontSize: 14.sp,
              color: AppColors.secondary.withOpacity(.8),
            ),
          ),
          // VALIDATION
          validator: (value) {
            if (widget.isValidator && value == null) {
              return 'This is a mandatory field';
            }
            return null;
          },
          dropdownStyleData: const DropdownStyleData(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(10)),
              color: AppColors.white,
            ),
            maxHeight: 250,
          ),

          // ---------------------- FIXED ICON TAP ----------------------
          iconStyleData: IconStyleData(
            icon: InkWell(
              onTap: () {
                if (!widget.isReadOnly) {
                  dropdownKey.currentState?.callTap();
                }
                if (widget.onSuffixIcon != null) {
                  widget.onSuffixIcon!();
                }
              },
              child: Padding(
                padding: const EdgeInsets.fromLTRB(0, 0, 15, 0),
                child: Icon(
                  widget.suffixIconData,
                  size: 32.sp,
                  color: widget.isReadOnly
                      ? AppColors.secondary.withOpacity(0.5)
                      : AppColors.secondary,
                ),
              ),
            ),
          ),

          items: widget.isReadOnly
              ? []
              : widget.itemList.map((item) {
                  return DropdownMenuItem<T>(
                    value: item,
                    child: Text(
                      widget.getItemTAble(item),
                      //overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.poppins(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        color: AppColors.secondary,
                      ),
                    ),
                  );
                }).toList(),
          selectedItemBuilder: (context) {
            return widget.itemList.map((item) {
              return Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  widget.getItemTAble(item),
                  //  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.poppins(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.secondary,
                  ),
                ),
              );
            }).toList();
          },

          onChanged: widget.isReadOnly ? null : widget.onChanged,

          value: widget.itemList.contains(widget.selectedItem)
              ? widget.selectedItem
              : null,
        ),
      ],
    );
  }
}

InputDecoration dropdownDecoration = InputDecoration(
  border: OutlineInputBorder(
    borderRadius: BorderRadius.circular(10),
    borderSide:
        BorderSide(color: AppColors.secondary.withOpacity(.5), width: 1),
  ),
  enabledBorder: OutlineInputBorder(
    borderRadius: BorderRadius.circular(10),
    borderSide:
        BorderSide(color: AppColors.secondary.withOpacity(.5), width: 1),
  ),
  focusedBorder: OutlineInputBorder(
    borderRadius: BorderRadius.circular(10),
    borderSide:
        BorderSide(color: AppColors.secondary.withOpacity(.7), width: 1),
  ),
);

// import 'package:dropdown_button2/dropdown_button2.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:prabhusteels/core/constants/app_styles.dart';

// class CustomDropDownWidget<T> extends StatefulWidget {
//   final String title;
//   final double fontsize;
//   final double vertical;
//   final List<T> itemList;
//   final IconData suffixIconData;
//   final T? selectedItem;
//   final String? hintText;
//   final ValueChanged<T?> onChanged;
//   final String Function(T) getItemTAble;
//   final bool isValidator;
//   final bool isReadOnly;
//   final VoidCallback? onSuffixIcon;
//   final String? selectedValue;
//   const CustomDropDownWidget({
//     super.key,
//     required this.title,
//     this.vertical = 14,
//     this.fontsize = 12,
//     this.suffixIconData = Icons.arrow_drop_down,
//     required this.getItemTAble,
//     required this.itemList,
//     this.isValidator = false,
//     required this.onChanged,
//     this.onSuffixIcon,
//     required this.selectedItem,
//     this.hintText,
//     this.selectedValue,
//     this.isReadOnly = false,
//   });
//   @override
//   _CustomDropDownWidgetState<T> createState() =>
//       _CustomDropDownWidgetState<T>();
// }

// class _CustomDropDownWidgetState<T> extends State<CustomDropDownWidget<T>> {
//   final FocusNode _focusNode = FocusNode();
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         if (widget.title.isNotEmpty) ...[
//           Row(
//             children: [
//               Text(
//                 widget.title,
//                 style: GoogleFonts.poppins(
//                   fontSize: widget.fontsize.sp,
//                   fontWeight: FontWeight.w400,
//                   color: AppColors.secondary,
//                 ),
//               ),
//               if (widget.isValidator) ...[
//                 const SizedBox(height: 8),
//                 Text(
//                   "*",
//                   style: GoogleFonts.poppins(
//                     fontSize: widget.fontsize.sp,
//                     fontWeight: FontWeight.w400,
//                     color: AppColors.secondaryThem,
//                   ),
//                 ),
//               ]
//             ],
//           ),
//           const SizedBox(height: 8),
//         ],
//         DropdownButtonFormField2<T>(
//           focusNode: _focusNode,
//           decoration: dropdownDecoration.copyWith(
//             contentPadding:
//                 EdgeInsets.symmetric(horizontal: 15, vertical: widget.vertical),
//             focusColor: Colors.transparent,
//             prefixIconConstraints: BoxConstraints.tight(const Size(2, 0)),
//             prefixIcon: Container(width: 0),
//           ),
//           hint: Text(
//             widget.hintText ?? "Select",
//             style: GoogleFonts.poppins(
//               fontSize: 14.sp,
//               color: const Color.fromARGB(255, 5, 45, 5).withOpacity(.8),
//               fontWeight: FontWeight.w400,
//             ),
//           ),
//           alignment: Alignment.centerLeft,
//           validator: (value) {
//             if (widget.isValidator && value == null) {
//               return 'This is a mandatory field';
//             }
//             return null;
//           },
//           buttonStyleData: ButtonStyleData(
//             height: 23.h,
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.all(Radius.circular(10)),
//               color: Colors.transparent,
//             ),
//             overlayColor: WidgetStatePropertyAll(Colors.white),
//           ),
//           dropdownStyleData: const DropdownStyleData(
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.all(Radius.circular(10)),
//               color: AppColors.white,
//             ),
//             maxHeight: 250,
//           ),
//           isExpanded: true,
//           iconStyleData: IconStyleData(
//             icon: InkWell(
//               onTap: () {
//                 if (!widget.isReadOnly) {
//                   _focusNode.requestFocus();
//                 }

//                 if (widget.onSuffixIcon != null) {
//                   widget.onSuffixIcon!();
//                 }
//               },
//               child: Padding(
//                 padding: const EdgeInsets.only(right: 0),
//                 child: Icon(
//                   widget.suffixIconData,
//                   size: 22.sp,
//                   color: widget.isReadOnly
//                       ? AppColors.secondary.withOpacity(0.5)
//                       : AppColors.secondary,
//                 ),
//               ),
//             ),
//             iconSize: 13,
//           ),
//           items: widget.isReadOnly
//               ? []
//               : widget.itemList.map((e) {
//                   return DropdownMenuItem(
//                     value: e,
//                     child: Text(
//                       widget.getItemTAble(e),
//                       style: GoogleFonts.poppins(
//                         fontSize: 14.sp,
//                         fontWeight: FontWeight.w500,
//                         color: AppColors.secondary.withOpacity(.8),
//                       ),
//                       overflow: TextOverflow.ellipsis,
//                     ),
//                   );
//                 }).toList(),
//           onChanged: widget.isReadOnly ? null : widget.onChanged,
//           value: widget.itemList.contains(widget.selectedItem)
//               ? widget.selectedItem
//               : null,
//         ),
//       ],
//     );
//   }
// }

// InputDecoration dropdownDecoration = InputDecoration(
//   contentPadding: EdgeInsets.symmetric(horizontal: 10),
//   border: OutlineInputBorder(
//     borderSide:
//         BorderSide(color: AppColors.secondary.withOpacity(.5), width: 1),
//     borderRadius: BorderRadius.circular(10),
//   ),
//   enabledBorder: OutlineInputBorder(
//     borderSide:
//         BorderSide(color: AppColors.secondary.withOpacity(.5), width: 1),
//     borderRadius: BorderRadius.circular(10),
//   ),
//   focusedBorder: OutlineInputBorder(
//     borderSide:
//         BorderSide(color: AppColors.secondary.withOpacity(.5), width: 1),
//     borderRadius: BorderRadius.circular(10),
//   ),
// );
