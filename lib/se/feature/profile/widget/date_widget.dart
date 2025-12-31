import 'package:datetime_picker_formfield/datetime_picker_formfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';

class ActiveDateFormField extends StatefulWidget {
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

  const ActiveDateFormField({
    super.key,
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
    this.focusNode,
  });

  @override
  _ActiveDateFormFieldState createState() => _ActiveDateFormFieldState();
}

class _ActiveDateFormFieldState extends State<ActiveDateFormField> {
  InputBorder? borderStyle() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(color: AppColors.secondary.withOpacity(.5)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final mFormat = widget.format ?? DateFormat("dd/MM/yyyy");

    return widget.row
        ? SizedBox(
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(vertical: 5),
              leading: SizedBox(
                width: 70,
                child: Text.rich(
                  TextSpan(
                    text: widget.label,
                    children: widget.required
                        ? [
                            TextSpan(
                              text: "*",
                              style: TextStyle(color: AppColors.red),
                            )
                          ]
                        : [],
                  ),
                ),
              ),
              title: SizedBox(
                height: 38,
                child: DateTimeField(
                  initialValue: widget.initialValue,
                  enabled: widget.enable,
                  validator: (value) =>
                      widget.required && value == null ? "* required" : null,
                  decoration: InputDecoration(
                    suffixIcon: const Icon(Icons.calendar_today_outlined),
                    contentPadding: EdgeInsets.zero,
                    labelStyle: const TextStyle(color: Colors.black),
                    hintText: widget.hint ?? 'DD/MM/YYYY',
                    isDense: true,
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(2),
                      borderSide: BorderSide(
                        color: const Color(0xff3E4F5B).withOpacity(.1),
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(2),
                      borderSide: BorderSide(
                        color: const Color(0xff3E4F5B).withOpacity(.1),
                      ),
                    ),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: const Color(0xff3E4F5B).withOpacity(.001),
                      ),
                    ),
                  ),
                  format: mFormat,
                  style: const TextStyle(fontSize: 14),
                  onChanged: widget.onSaved,
                  onShowPicker: (context, currentValue) async {
                    DateTime? date;
                    if (widget.enable) {
                      date = await showDatePicker(
                        context: context,
                        firstDate: DateTime(1900), // ✅ allow past dates
                        initialDate: widget.isCreate
                            ? DateTime.now()
                            : currentValue ?? DateTime.now(),
                        lastDate: DateTime(2100),
                      );
                    }
                    return date ??
                        (widget.isCreate ? DateTime.now() : currentValue);
                  },
                ),
              ),
            ),
          )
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
                        color: AppColors.secondary,
                      ),
                    ),
                    if (widget.required) ...[
                      const SizedBox(width: 4),
                      Text(
                        "*",
                        style: GoogleFonts.poppins(
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w400,
                          color: AppColors.secondaryThem,
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 8),
              ],
              DateTimeField(
                controller: widget.controller,
                enabled: widget.enable,
                validator: (value) =>
                    widget.required && value == null ? "* required" : null,
                focusNode: widget.focusNode,
                decoration: InputDecoration(
                  suffixIcon: const Icon(Icons.calendar_month),
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 10.0,
                    horizontal: 12.0,
                  ),
                  labelStyle: const TextStyle(color: Colors.black),
                  hintText: "DD/MM/YYYY",
                  hintStyle: TextStyle(fontSize: 14.sp),
                  isDense: true,
                  alignLabelWithHint: true,
                  enabledBorder: borderStyle(),
                  focusedBorder: borderStyle(),
                  border: borderStyle(),
                ),
                format: mFormat,
                style: const TextStyle(fontSize: 14),
                onChanged: widget.onSaved,
                onShowPicker: (context, currentValue) async {
                  DateTime? date;
                  if (widget.enable) {
                    date = await showDatePicker(
                      context: context,
                      firstDate: DateTime(1900), // ✅ allow past dates
                      initialDate: widget.isCreate
                          ? DateTime.now()
                          : currentValue ?? DateTime.now(),
                      lastDate: DateTime(2100),
                    );
                  }
                  return date ??
                      (widget.isCreate ? DateTime.now() : currentValue);
                },
              ),
            ],
          );
  }
}
