import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:syncfusion_flutter_core/theme.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/Se/feature/profile/controller/attendance_summary_controller.dart';

class AttendanceSummary_SfgridView {
  AttendanceSummaryController controller = Get.find();
  sfgrid_desktop() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: SfDataGridTheme(
        data: SfDataGridThemeData(
          headerColor: Colors.grey.shade100,
        ),
        child: ScrollbarTheme(
          data: ScrollbarThemeData(
            thumbColor: MaterialStateProperty.all<Color>(AppColors.brown),
            thickness: MaterialStateProperty.all<double>(8),
            radius: const Radius.circular(8),
          ),
          child: SfDataGrid(
            showVerticalScrollbar: true,
            showHorizontalScrollbar: true,
            isScrollbarAlwaysShown: true,
            verticalScrollPhysics: BouncingScrollPhysics(),
            horizontalScrollPhysics: BouncingScrollPhysics(),
            gridLinesVisibility: GridLinesVisibility.none,
            headerGridLinesVisibility: GridLinesVisibility.none,
            rowHeight: 52.h,
            headerRowHeight: 54.h,
            source: controller.sfdata!,
            columns: [
              GridColumn(
                minimumWidth: 120,
                columnName: 'Date',
                label: Container(
                  color: AppColors.secondaryThem,
                  padding: EdgeInsets.all(10.0),
                  alignment: Alignment.centerLeft,
                  child: AutoSizeText(
                    'Date',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                    overflow: TextOverflow.visible,
                  ),
                ),
              ),
              GridColumn(
                columnName: 'Status',
                label: Container(
                  color: AppColors.secondaryThem,
                  padding: EdgeInsets.all(10.0),
                  alignment: Alignment.centerLeft,
                  child: AutoSizeText(
                    'Status',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                    overflow: TextOverflow.visible,
                  ),
                ),
              ),
              GridColumn(
                columnName: 'Leave Type',
                label: Container(
                  color: AppColors.secondaryThem,
                  padding: EdgeInsets.all(10.0),
                  alignment: Alignment.centerLeft,
                  child: AutoSizeText(
                    'Leave Type',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                    overflow: TextOverflow.visible,
                  ),
                ),
              ),
              GridColumn(
                columnName: 'Punch In',
                label: Container(
                  color: AppColors.secondaryThem,
                  padding: EdgeInsets.all(10.0),
                  alignment: Alignment.centerLeft,
                  child: AutoSizeText(
                    'Punch In',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                    overflow: TextOverflow.visible,
                  ),
                ),
              ),
              GridColumn(
                minimumWidth: 130,
                columnName: 'Starting Odometer',
                label: Container(
                  color: AppColors.secondaryThem,
                  padding: EdgeInsets.all(10.0),
                  alignment: Alignment.center,
                  child: AutoSizeText(
                    'Starting Odometer',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                    overflow: TextOverflow.visible,
                  ),
                ),
              ),
              GridColumn(
                 minimumWidth: 150,
                columnName: 'Remarks',
                label: Container(
                  color: AppColors.secondaryThem,
                  padding: EdgeInsets.all(10.0),
                  alignment: Alignment.centerLeft,
                  child: AutoSizeText(
                    'Remarks',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                    overflow: TextOverflow.visible,
                  ),
                ),
              ),
              GridColumn(
                columnName: 'Punch Out',
                label: Container(
                  color: AppColors.secondaryThem,
                  padding: EdgeInsets.all(10.0),
                  alignment: Alignment.centerLeft,
                  child: AutoSizeText(
                    'Punch Out',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                    overflow: TextOverflow.visible,
                  ),
                ),
              ),
              GridColumn(
                minimumWidth: 130,
                columnName: 'Ending Odometer',
                label: Container(
                  color: AppColors.secondaryThem,
                  padding: EdgeInsets.all(10.0),
                  alignment: Alignment.center,
                  child: AutoSizeText(
                    'Ending Odometer',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                    overflow: TextOverflow.visible,
                  ),
                ),
              ),
              GridColumn(
                minimumWidth: 250,
                columnName: 'Remarks',
                label: Container(
                  color: AppColors.secondaryThem,
                  padding: EdgeInsets.all(10.0),
                  alignment: Alignment.centerLeft,
                  child: AutoSizeText(
                    'Remarks',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                    overflow: TextOverflow.visible,
                  ),
                ),
              ),
              GridColumn(
                columnName: 'Total Hours',
                label: Container(
                  color: AppColors.secondaryThem,
                  padding: EdgeInsets.all(10.0),
                  alignment: Alignment.centerLeft,
                  child: AutoSizeText(
                    'Total Hours',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                    overflow: TextOverflow.visible,
                  ),
                ),
              ),
              GridColumn(
                minimumWidth: 250,
                columnName: 'Leave Remarks',
                label: Container(
                  color: AppColors.secondaryThem,
                  padding: EdgeInsets.all(10.0),
                  alignment: Alignment.centerLeft,
                  child: AutoSizeText(
                    'Leave Remarks',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                    overflow: TextOverflow.visible,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
