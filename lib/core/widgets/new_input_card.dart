import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:datetime_picker_formfield/datetime_picker_formfield.dart';

class NewInputCard extends StatefulWidget {
  final double fontsize;
  final double height;
  final bool readOnly;
  final bool formatter;
  final TextEditingController controller;
  final int maxLines;
  final Color colors;
  final String? label;
  final String? keyboardType;
  final bool isBorder;
  List<TextInputFormatter>? textInputFormatter;
  final bool showValidator;
  final String? Function(String?)? validator;
  final String? validatorMessage;
  final String title;
  final String? hint;
  final String? initialValue;

  final TextInputType? keyType;
  final bool isLink;
  final VoidCallback? ontap;
  final IconData? suffixIcon;
  final Function? onChange;
  final String? errorText;
  final Widget? prefixIcon;
  final TextCapitalization? textCapitalization;
  final bool password;
  final bool direction;
  final bool isManatoriIcon;
  NewInputCard({
    super.key,
    this.isBorder = true,
    this.prefixIcon,
    required this.controller,
    this.label,
    this.keyboardType,
    this.hint,
    this.textInputFormatter,
    this.formatter = false,
    this.readOnly = false,
    this.isLink = false,
    this.errorText,
    this.password = false,
    this.direction = false,
    this.showValidator = false,
    required this.title,
    this.validatorMessage,
    this.ontap,
    this.colors = const Color(0xffC3C7C9),
    this.maxLines = 1,
    this.height = 50,
    this.fontsize = 13,
    this.isManatoriIcon = true,
    this.validator,
    this.keyType,
    this.suffixIcon,
    this.onChange,
    this.textCapitalization,
    this.initialValue,
  });

  @override
  State<NewInputCard> createState() => _NewInputCardState();
}

class _NewInputCardState extends State<NewInputCard> {
  bool show = false;
  @override
  void initState() {
    super.initState();
    show = widget.password;
  }

  InputBorder? borderStyle() {
    return OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(
            color: widget.isBorder
                ? AppColors.secondary.withOpacity(.5)
                : Colors.transparent));
  }

  InputBorder transparentBorder() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: Colors.transparent),
    );
  }

  @override
  Widget build(BuildContext context) {
    widget.controller.text == "null"
        ? widget.controller.text = ""
        : widget.controller.text;

    return widget.direction == false
        ? Column(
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
                          color: AppColors.secondary),
                    ),
                    if (widget.showValidator && widget.isManatoriIcon) ...[
                      const SizedBox(height: 8),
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
              widget.keyboardType == "int"
                  ? Container(
                      alignment: Alignment.center,
                      height: widget.height,
                      child: TextFormField(
                        textAlignVertical: TextAlignVertical.center,
                        readOnly: widget.readOnly,
                        maxLines: widget.maxLines,
                        controller: widget.controller,
                        obscureText: show,
                        keyboardType:
                            widget.formatter ? TextInputType.number : null,
                        inputFormatters: widget.formatter
                            ? <TextInputFormatter>[
                                FilteringTextInputFormatter.digitsOnly
                              ]
                            : null,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: widget.readOnly
                              ? const Color(0xffF2F3F5).withOpacity(.2)
                              : Colors.white,
                          suffixIcon: widget.password
                              ? IconButton(
                                  icon: show
                                      ? const Icon(
                                          Icons.visibility,
                                          size: 18,
                                        )
                                      : const Icon(
                                          Icons.visibility_off_outlined,
                                          size: 18,
                                        ),
                                  onPressed: () {
                                    show = !show;
                                    setState(() {});
                                  },
                                )
                              : null,
                          labelStyle: const TextStyle(
                            fontSize: 13,
                          ),
                          hintStyle: const TextStyle(
                              fontSize: 14, color: Colors.black),
                          hintText: widget.label,
                          enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(5),
                              borderSide: BorderSide(
                                  color:
                                      const Color(0xff3E4F5B).withOpacity(.1))),
                          focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(5),
                              borderSide: BorderSide(
                                  color:
                                      const Color(0xff3E4F5B).withOpacity(.1))),
                        ),
                      ),
                    )
                  : Container(
                      alignment: Alignment.topLeft,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: TextFormField(
                        enabled: true,
                        textAlignVertical: TextAlignVertical.center,
                        textCapitalization: widget.textCapitalization ??
                            TextCapitalization.none,
                        readOnly: widget.readOnly,
                        initialValue: widget.controller == null
                            ? widget.initialValue
                            : null,
                        maxLines: widget.maxLines,
                        controller: widget.controller,
                        onTap: () {},
                        obscureText: show,
                        style: GoogleFonts.poppins(
                            fontSize: 14.sp,
                            color: AppColors.secondary.withOpacity(.8),
                            fontWeight: FontWeight.w500),
                        onChanged: (va) {
                          if (widget.onChange != null) {
                            widget.onChange!(va);
                          }
                        },
                        validator: widget.showValidator
                            ? widget.validator ??
                                (value) {
                                  if (value == null || value.isEmpty) {
                                    return widget.validatorMessage ??
                                        'This is a mandatory field';
                                  }
                                  return null;
                                }
                            : null,
                        keyboardType: widget.formatter
                            ? TextInputType.number
                            : widget.keyType,
                        inputFormatters: widget.formatter
                            ? widget.textInputFormatter ??
                                <TextInputFormatter>[
                                  FilteringTextInputFormatter.digitsOnly
                                ]
                            : null,
                        decoration: InputDecoration(
                          filled: true,
                          prefixIcon: widget.prefixIcon,
                          contentPadding: EdgeInsets.symmetric(
                              vertical: 10.0, horizontal: 12.0),
                          fillColor: widget.readOnly
                              ? const Color(0xffF6F6F6)
                              : Colors.white,
                          suffixIcon: widget.password
                              ? IconButton(
                                  icon: show
                                      ? const Icon(
                                          Icons.visibility,
                                          size: 18,
                                          color: AppColors.secondary,
                                        )
                                      : const Icon(
                                          Icons.visibility_off_outlined,
                                          size: 18,
                                          color: AppColors.secondary,
                                        ),
                                  onPressed: () {
                                    show = !show;
                                    setState(() {});
                                  },
                                )
                              : IconButton(
                                  icon: Icon(
                                    widget.suffixIcon,
                                    size: 18,
                                    color: AppColors.secondary,
                                  ),
                                  onPressed: () {},
                                ),
                          labelStyle: const TextStyle(
                            fontSize: 13,
                          ),
                          hintStyle: GoogleFonts.poppins(
                              fontSize: 14.sp,
                              color: AppColors.secondary.withOpacity(.8),
                              fontWeight: FontWeight.w400),
                          hintText: widget.label,
                          disabledBorder: widget.readOnly
                              ? transparentBorder()
                              : borderStyle(),
                          enabledBorder: widget.readOnly
                              ? transparentBorder()
                              : borderStyle(),
                          border: widget.readOnly
                              ? transparentBorder()
                              : borderStyle(),
                          focusedBorder: widget.readOnly
                              ? transparentBorder()
                              : borderStyle(),
                        ),
                      ),
                    ),
            ],
          )
        : SizedBox(
            height: 300,
            width: 300,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  widget.title,
                  style: TextStyle(
                      fontSize: widget.fontsize, fontWeight: FontWeight.bold),
                ),
                SizedBox(width: MediaQuery.of(context).size.width * .003),
                SizedBox(
                  height: widget.height,
                  child: TextFormField(
                    textAlignVertical: TextAlignVertical.center,
                    maxLines: widget.maxLines,
                    controller: widget.controller,
                    obscureText: show,
                    decoration: InputDecoration(
                      suffixIcon: widget.password
                          ? IconButton(
                              icon: show
                                  ? const Icon(
                                      Icons.visibility,
                                      size: 18,
                                    )
                                  : const Icon(
                                      Icons.visibility_off_outlined,
                                      size: 18,
                                    ),
                              onPressed: () {
                                show = !show;
                                setState(() {});
                              },
                            )
                          : null,
                      labelStyle: const TextStyle(
                        fontSize: 13,
                      ),
                      hintStyle:
                          const TextStyle(fontSize: 12, color: Colors.black),
                      hintText: widget.label,
                      border: OutlineInputBorder(
                          borderSide: BorderSide(color: widget.colors)),
                    ),
                  ),
                ),
              ],
            ),
          );
  }
}

class PopUpDateFormField extends StatefulWidget {
  final String? label;
  final DateTime? initialValue;
  final bool enable;
  final String? hint;
  final bool required;
  final bool row;
  final bool isCreate;
  final FocusNode? focusNode;
  final TextEditingController? controller;
  final FormFieldSetter<DateTime>? onSaved;
  final DateFormat? format;
  const PopUpDateFormField(
      {super.key,
      this.label,
      this.controller,
      this.row = false,
      this.isCreate = false,
      this.enable = true,
      this.required = true,
      this.hint,
      this.onSaved,
      this.format,
      this.initialValue,
      this.focusNode});

  @override
  _PopUpDateFormFieldState createState() => _PopUpDateFormFieldState();
}

class _PopUpDateFormFieldState extends State<PopUpDateFormField> {
  InputBorder? borderStyle() {
    return OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: AppColors.secondary.withOpacity(.5)));
  }

  @override
  Widget build(BuildContext context) {
    final mFormat = widget.format ?? DateFormat.yMd();
    return widget.row
        ? SizedBox(
            child: ListTile(
                contentPadding: EdgeInsets.symmetric(vertical: 5),
                leading: SizedBox(
                    width: 70,
                    child: Text.rich(TextSpan(
                        text: widget.label,
                        children: widget.required
                            ? [
                                TextSpan(
                                    text: "*",
                                    style: TextStyle(color: AppColors.red))
                              ]
                            : []))),
                title: SizedBox(
                    height: 38,
                    child: DateTimeField(
                      initialValue: widget.initialValue,
                      enabled: widget.enable,
                      validator: (value) => value == null ? "* required" : null,
                      decoration: InputDecoration(
                        suffixIcon: Icon(Icons.calendar_today_outlined),
                        contentPadding: null,
                        labelStyle: TextStyle(color: Colors.black),
                        hintText: widget.hint ?? 'DD/MM/YYYY',
                        isDense: true,
                        label: null,
                        alignLabelWithHint: true,
                        enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(2),
                            borderSide: BorderSide(
                                color: Color(0xff3E4F5B).withOpacity(.1))),
                        focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(2),
                            borderSide: BorderSide(
                                color: Color(0xff3E4F5B).withOpacity(.1))),
                        border: OutlineInputBorder(
                            borderSide: BorderSide(
                                color: Color(0xff3E4F5B).withOpacity(.001))),
                      ),
                      format: mFormat,
                      style: TextStyle(fontSize: 14),
                      onChanged: widget.onSaved,
                      onShowPicker: (context, currentValue) async {
                        DateTime? date;
                        if (widget.enable) {
                          date = await showDatePicker(
                            context: context,
                            firstDate: DateTime.now(),
                            initialDate: widget.isCreate
                                ? DateTime.now()
                                : currentValue ?? DateTime.now(),
                            lastDate: DateTime(2100),
                          );
                        }

                        return date ??
                            (widget.isCreate ? DateTime.now() : currentValue);
                      },
                    ))))
        : Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (widget.label?.isNotEmpty == true) ...[
                Row(
                  children: [
                    Text(
                      widget.label!,
                      style: GoogleFonts.poppins(
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w400,
                          color: AppColors.secondary),
                    ),
                    if (widget.required) ...[
                      const SizedBox(height: 8),
                      Text(
                        "*",
                        style: GoogleFonts.poppins(
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w400,
                            color: AppColors.secondaryThem),
                      ),
                    ]
                  ],
                ),
                const SizedBox(height: 8),
                SizedBox(
                  height: 3,
                ),
              ],
              DateTimeField(
                controller: widget.controller,
                enabled: widget.enable,
                validator: (value) => value == null ? "* required" : null,
                focusNode: widget.focusNode,
                decoration: InputDecoration(
                  suffixIcon: Icon(Icons.calendar_month),
                  contentPadding:
                      EdgeInsets.symmetric(vertical: 10.0, horizontal: 12.0),
                  labelStyle: TextStyle(color: Colors.black),
                  isDense: true,
                  hintText: "DD/MM/YYYY",
                  hintStyle: TextStyle(fontSize: 14.sp),
                  alignLabelWithHint: true,
                  enabledBorder: borderStyle(),
                  focusedBorder: borderStyle(),
                  border: borderStyle(),
                ),
                format: mFormat,
                style: TextStyle(fontSize: 14),
                onChanged: widget.onSaved,
                onShowPicker: (context, currentValue) async {
                  DateTime? date;
                  if (widget.enable) {
                    date = await showDatePicker(
                      context: context,
                      firstDate: DateTime
                          .now(), // Disable all previous dates by setting firstDate to today
                      initialDate: widget.isCreate
                          ? DateTime.now()
                          : currentValue ?? DateTime.now(),
                      lastDate: DateTime(2100),
                    );
                  }
                  return date ??
                      (widget.isCreate ? DateTime.now() : currentValue);
                },
              )
            ],
            // ),
          );
  }
}
