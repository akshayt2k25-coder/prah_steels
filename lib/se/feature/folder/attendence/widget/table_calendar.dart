import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

class SimpleTableCalendarWidget extends StatelessWidget {
  final List<DateTime> leaveDates; // List to hold the leave dates

  const SimpleTableCalendarWidget({
    super.key,
    required this.leaveDates, // Initialize with the leave dates
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      child: TableCalendar(
        firstDay: DateTime.utc(2010, 10, 16),
        lastDay: DateTime.utc(2030, 3, 14),
        focusedDay: DateTime.now(),
        calendarStyle: CalendarStyle(
          defaultTextStyle: TextStyle(
            color: Colors.green,
          ),
          todayDecoration: BoxDecoration(
            color: Colors.blueAccent,
            shape: BoxShape.circle,
          ),
          selectedDecoration: BoxDecoration(
            color: Colors.blue,
            shape: BoxShape.circle,
          ),
          weekendTextStyle: TextStyle(
            color: Colors.red,
          ),
        ),
        headerStyle: HeaderStyle(
          formatButtonVisible: false,
          titleTextStyle: TextStyle(
            fontSize: 18.0,
            color: Colors.black,
          ),
        ),

        calendarBuilders: CalendarBuilders(
          markerBuilder: (context, date, events) {
            // Check if the date is in the leaveDates list and highlight it
            if (leaveDates.contains(date)) {
              return Positioned(
                bottom: 1,
                right: 1,
                child: Container(
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: Colors.orange, // Orange color for leave dates
                    shape: BoxShape.circle,
                  ),
                ),
              );
            }
            return SizedBox();
          },
        ),
      ),
    );
  }
}
