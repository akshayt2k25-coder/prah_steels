import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';

class YearDropdown extends StatelessWidget {
  final ValueChanged<String?> onChanged;
  final String? selectedItem;
  final String hintText;
  final String title;

  const YearDropdown({
    Key? key,
    required this.onChanged,
    this.selectedItem,
    this.hintText = "Select Year",
    required this.title,
  }) : super(key: key);

  List<String> getYearList() {
    int currentYear = DateTime.now().year;
    int startYear = 2000;
    int endYear =
        currentYear + 20; // Allow 20 more years beyond the current year

    return List.generate(endYear - startYear + 1, (index) {
      return (startYear + index).toString();
    });
  }

  @override
  Widget build(BuildContext context) {
    List<String> yearList = getYearList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title.isNotEmpty) ...[
          Padding(
            padding: EdgeInsets.only(
              bottom: 8.0,
            ),
            child: Text(
              title,
              style: GoogleFonts.poppins(
                fontSize: 12.sp,
                fontWeight: FontWeight.w400,
                color: Colors.black.withOpacity(0.8),
              ),
            ),
          ),
        ],
        DropdownButtonHideUnderline(
          child: DropdownButton2<String>(
            isExpanded: true,
            hint: Text(
              hintText,
              style: GoogleFonts.poppins(
                fontSize: 14.sp,
                color: Colors.black.withOpacity(0.8),
                fontWeight: FontWeight.w400,
              ),
            ),
            items: yearList.map((year) {
              return DropdownMenuItem<String>(
                value: year,
                child: Text(
                  year,
                  style: GoogleFonts.poppins(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.secondary.withOpacity(.8),
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              );
            }).toList(),
            value: selectedItem != null ? selectedItem : "test",
            onChanged: onChanged,
            buttonStyleData: ButtonStyleData(
              height: 53.h,
              padding: EdgeInsets.only(left: 8.h, right: 15.h),
              decoration: BoxDecoration(
                border: Border.all(
                    color: AppColors.secondary.withOpacity(.5), width: 1),
                borderRadius: BorderRadius.circular(10),
                color: Colors.white,
              ),
            ),
            dropdownStyleData: DropdownStyleData(
              maxHeight: 270.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Colors.white,
              ),
            ),
            iconStyleData: IconStyleData(
              icon: Icon(Icons.keyboard_arrow_down, color: AppColors.secondary),
              iconSize: 24.sp,
            ),
          ),
        ),
      ],
    );
  }
}
