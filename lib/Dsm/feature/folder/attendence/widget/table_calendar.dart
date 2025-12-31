// import 'package:flutter/material.dart';
// import 'package:table_calendar/table_calendar.dart';
// import 'package:prabhusteels/core/constants/app_styles.dart';


// class TableCalendarWidget extends StatelessWidget {
//   const TableCalendarWidget({
//     super.key,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//         color: AppColors.blue.withOpacity(.1),
//         child: TableCalendar(
//           // locale: 'en_US',
//           firstDay: DateTime.utc(2010, 10, 16),
//           lastDay: DateTime.utc(2030, 3, 14),
//           focusedDay: DateTime.now(),
          
//           calendarStyle: CalendarStyle(
//             holidayTextStyle: TextStyle(
//               color: Colors.red,
//             ),
//           ),
//           headerStyle: HeaderStyle(
//             decoration: BoxDecoration(color: AppColors.primary),
//             titleTextStyle: TextStyle(
//               color: Colors.black,
//               fontSize: 20.0,
//             ),
//             formatButtonTextStyle: TextStyle(
//               color: Colors.black,
//             ),
//             formatButtonDecoration: BoxDecoration(
//               color: AppColors.primary,
//               borderRadius: BorderRadius.circular(16.0),
//             ),
//           ),
//         ));
//   }
// }
