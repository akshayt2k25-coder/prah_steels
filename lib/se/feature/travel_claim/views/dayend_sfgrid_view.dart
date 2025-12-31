import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:syncfusion_flutter_core/theme.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/Se/feature/travel_claim/controller/travel_claim_controller.dart';

class DayendSummary_SfgridView {
  TravelclaimController controller = Get.find();
  sfgrid_desktop() {
    return SfDataGridTheme(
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
          source: controller.sfData!,
          columns: [
            GridColumn(
              minimumWidth: 110,
              columnName: 'Date',
              label: Container(
                decoration: BoxDecoration(
                  color: AppColors.secondaryThem,
                  border: Border(
                    bottom: BorderSide(
                      ///  color: AppColors.hintTextGrey,
                      width: 1.0,
                    ),
                  ),
                ),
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
              minimumWidth: 150,
              columnName: 'Travel Method',
              label: Container(
                decoration: BoxDecoration(
                  color: AppColors.secondaryThem,
                  border: Border(
                    bottom: BorderSide(
                      //color: AppColors.hintTextGrey,
                      width: 1.0,
                    ),
                  ),
                ),
                padding: EdgeInsets.all(10.0),
                alignment: Alignment.centerLeft,
                child: AutoSizeText(
                  'Travel Method',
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
              minimumWidth: 120,
              columnName: 'Charge for 1 Km',
              label: Container(
                decoration: BoxDecoration(
                  color: AppColors.secondaryThem,
                  border: Border(
                    bottom: BorderSide(
                      //color: AppColors.hintTextGrey,
                      width: 1.0,
                    ),
                  ),
                ),
                padding: EdgeInsets.all(10.0),
                alignment: Alignment.centerLeft,
                child: AutoSizeText(
                  'Charge for 1 Km',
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
              minimumWidth: 135,
              columnName: 'Total Kilometer',
              label: Container(
                decoration: BoxDecoration(
                  color: AppColors.secondaryThem,
                  border: Border(
                    bottom: BorderSide(
                      // color: AppColors.hintTextGrey,
                      width: 1.0,
                    ),
                  ),
                ),
                padding: EdgeInsets.all(10.0),
                alignment: Alignment.centerRight,
                child: AutoSizeText(
                  'Total Kilometer',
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
              minimumWidth: 122,
              columnName: 'Other Expenses',
              label: Container(
                decoration: BoxDecoration(
                  color: AppColors.secondaryThem,
                  border: Border(
                    bottom: BorderSide(
                      //  color: AppColors.hintTextGrey,
                      width: 1.0,
                    ),
                  ),
                ),
                padding: EdgeInsets.all(10.0),
                alignment: Alignment.centerRight,
                child: AutoSizeText(
                  'Other Expenses',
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
              columnName: 'Route',
              label: Container(
                decoration: BoxDecoration(
                  color: AppColors.secondaryThem,
                  border: Border(
                    bottom: BorderSide(
                      // color: AppColors.hintTextGrey,
                      width: 1.0,
                    ),
                  ),
                ),
                padding: EdgeInsets.all(10.0),
                alignment: Alignment.center,
                child: AutoSizeText(
                  'Route',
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
              columnName: 'Reason',
              label: Container(
                decoration: BoxDecoration(
                  color: AppColors.secondaryThem,
                  border: Border(
                    bottom: BorderSide(
                      // color: AppColors.hintTextGrey,
                      width: 1.0,
                    ),
                  ),
                ),
                padding: EdgeInsets.all(10.0),
                alignment: Alignment.centerLeft,
                child: AutoSizeText(
                  'Reason',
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
              columnName: 'Total Amount',
              label: Container(
                decoration: BoxDecoration(
                  color: AppColors.secondaryThem,
                  border: Border(
                    bottom: BorderSide(
                      //color: AppColors.hintTextGrey,
                      width: 1.0,
                    ),
                  ),
                ),
                padding: EdgeInsets.all(10.0),
                alignment: Alignment.centerRight,
                child: AutoSizeText(
                  'Total Amount',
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
    );
  }
}
