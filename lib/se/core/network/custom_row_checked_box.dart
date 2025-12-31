import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';

class RoundCheckbox extends StatefulWidget {
  final String text;
  final Function onChanged;
  final bool selected;
  final bool validater;
  const RoundCheckbox(
      {super.key,
      required this.text,
      required this.onChanged,
      this.selected = false,
      this.validater = false});
  @override
  _RoundCheckboxState createState() => _RoundCheckboxState();
}

class _RoundCheckboxState extends State<RoundCheckbox> {
  final bool _isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: () {
            widget.onChanged();
          },
          child: Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: widget.validater
                    ? AppColors.red
                    : widget.selected
                        ? AppColors.secondaryThem
                        : AppColors.secondary,
                width: widget.selected ? 5.0.w : 2.w,
              ),
            ),
          ),
        ),
        SizedBox(
          width: AppSpacings.small10,
        ),
        AppTexts.fw4fz4(widget.text,
            color: widget.validater ? AppColors.red : AppColors.secondary),
      ],
    );
  }
}
