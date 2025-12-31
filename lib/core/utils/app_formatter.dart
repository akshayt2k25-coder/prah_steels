import 'dart:io';
import 'dart:math';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class AppFormatter {
  static String formatNumberFromStringtoDoblewithComas(String numberString) {
    try {
      if (numberString.trim().isEmpty ||
          numberString == 'null') {
        return "0.0000";
      }
      double number = double.parse(numberString);

      // Always show 2 decimal places for basic formatting.
      String formatted = NumberFormat('#,##,##,##0.0000').format(number);

      // Check if the number has more decimals, and if so, show them
      String decimalPart =
          numberString.split('.').length > 1 ? numberString.split('.')[1] : '';

      // If there are more than 2 decimal digits, keep all of them
      if (decimalPart.length > 2) {
        // Split the formatted number to get integer and decimal parts separately
        List<String> parts = formatted.split('.');
        formatted = '${parts[0]}.${decimalPart}';
      }

      return formatted;
    } catch (e) {
      // Fallback on any parse/format failure
      return "0.0000";
    }
  }

  static String formatHHMMSS(int seconds) {
    int hours = (seconds / 3600).truncate();
    seconds = (seconds % 3600).truncate();
    int minutes = (seconds / 60).truncate();

    String hoursStr = (hours).toString().padLeft(2, '0');
    String minutesStr = (minutes).toString().padLeft(2, '0');
    String secondsStr = (seconds % 60).toString().padLeft(2, '0');

    if (hours == 0) {
      return "$minutesStr:$secondsStr";
    }
    return "$hoursStr:$minutesStr:$secondsStr";
  }

  static String formatDDMMYYYY(DateTime date) {
    return DateFormat('dd/MM/yyyy').format(date);
  }

  static String formatYYYYMMDD(DateTime date) {
    return DateFormat('yyyy-MM-dd').format(date);
  }

  static DateTime formatStringToDate(String date) {
    return DateFormat('dd-MM-yyyy').parse(date);
  }

  static DateTime formatStringYYYYMMDDToDate(String date) {
    return DateFormat('yyyy-MM-dd').parse(date);
  }

  static String formatDate(String? dateString) {
    if (dateString == null || dateString.isEmpty) {
      return "N/A";
    }

    try {
      DateTime dateTime = DateTime.parse(dateString);
      return DateFormat('dd/MM/yyyy').format(dateTime);
    } catch (e) {
      return "Invalid date";
    }
  }

  static String formatDateString(String? dateStr) {
    if (dateStr == null || dateStr.isEmpty) return "N/A";
    try {
      final inputFormat = DateFormat("dd-MM-yyyy HH:mm:ss");
      final date = inputFormat.parse(dateStr);
      return DateFormat("dd/MMM/yyyy").format(date); // e.g. 29 Oct 2025
    } catch (e) {
      return dateStr; // fallback if format is unexpected
    }
  }
  static String formatDDMMMYYYY(DateTime date) {
    return DateFormat('dd-MMM-yyyy').format(date);
  }

  static String formatDayDateString(DateTime date) {
    return DateFormat.yMMMMEEEEd().format(date);
  }

  static String formatBookingDateString(DateTime date) {
    return DateFormat('EEE, d MMM yyyy').format(date);
  }

  static String formatBookingDateListString(DateTime date) {
    return DateFormat("EEE, d MMM ''yy").format(date);
  }

  static String formatDateToDayString(String date) {
    return DateFormat("EEEE").format(DateFormat('yyyy-MM-dd').parse(date));
  }

  static String formatDateToYMD(String date) {
    try {
      DateTime parsedDate = DateFormat('dd-MM-yyyy').parse(date);
      return DateFormat('yyyy-MM-dd').format(parsedDate);
    } catch (e) {
      return "Invalid date";
    }
  }

  static String convertDateFormat(String date) {
    DateTime parsedDate =
        DateFormat("dd/MM/yyyy").parse(date); // Parse input date
    return DateFormat("yyyy-MM-dd")
        .format(parsedDate); // Convert to "YYYY-MM-DD"
  }

  static String formatDayDateStringWithTime(DateTime date) {
    return DateFormat("EEE, d MMM ''yy hh:mm a").format(date);
  }

  static String formatToEventShortDate(String date) {
    return DateFormat("EEE, MMM d")
        .format(DateFormat('yyyy-MM-dd').parse(date));
  }

  static String formatToDay(String date) {
    return DateFormat("d").format(DateFormat('yyyy-MM-dd').parse(date));
  }

  static String formatToMonth(String date) {
    return DateFormat("MMMM").format(DateFormat('yyyy-MM-dd').parse(date));
  }

  static String formatToEventLongDate(String date) {
    return DateFormat("dd MMMM, yyyy")
        .format(DateFormat('yyyy-MM-dd').parse(date));
  }

  static String convertDate(String originalString, int targetYear) {
    debugPrint("orginalstring$originalString");
    if (originalString.isEmpty) {
      return "";
    }
    // Parse the original string to a DateTime object
    DateTime dateTime = DateTime.parse(originalString);

    // Manually set the year to the target year
    dateTime = DateTime(
        targetYear,
        dateTime.month,
        dateTime.day,
        dateTime.hour,
        dateTime.minute,
        dateTime.second,
        dateTime.millisecond,
        dateTime.microsecond);

    // Format the DateTime object to DD/MM/YYYY
    String formattedDate = DateFormat('dd/MM/yyyy').format(dateTime);

    return formattedDate;
  }

  static String format24to12(String time) {
    return DateFormat("hh:mm a").format(DateFormat('HH:mm:ss').parse(time));
  }

  static String formatDyMMMMd(DateTime date) {
    return DateFormat('dd MMM yyyy').format(date);
  }

  static String formatToHumanDate(DateTime date) {
    if (date.isSameDate(DateTime.now())) {
      return 'Today';
    }
    if (date.isSameDate(DateTime.now().subtract(const Duration(days: 1)))) {
      return 'Yesterday';
    }
    return DateFormat('dd MMM yyyy').format(date);
  }

  static String formatDoubleTimeString(double time) {
    int rounded = time.round();
    if (rounded > 12) {
      rounded = rounded - 12;
    }
    return "${rounded.toString().padLeft(2, "0")}:00 ${time.round() >= 12 ? "PM" : "AM"}"; //;
  }

  static String formatDouble24TimeString(double time) {
    int rounded = time.round();
    return "${rounded.toString().padLeft(2, "0")}:00"; //;
  }

  static toAge(DateTime? dateTime) {
    int age = 0;
    if (dateTime != null) {
      age = DateTime.now().difference(dateTime).inDays ~/ 365;
    }
    return '$age Yrs';
  }

  static convertSecToDay(int hour) {
    debugPrint("hours: $hour: ${(hour / 24)}");
    int day = (hour / 24).truncate();

    int hours = hour.remainder(24);

    return "$day days ${hours > 0 ? " $hours hrs" : ""} ";
  }

  static toBase64FromPath(path) {
    final bytes = File(path).readAsBytesSync();
    return base64Encode(bytes);
  }

  static String formatMonthYear(String? dateString) {
    if (dateString == null || dateString.isEmpty) {
      return "N/A";
    }

    try {
      DateTime dateTime = DateTime.parse(dateString);
      return DateFormat('MMMM yyyy').format(dateTime);
    } catch (e) {
      return "Invalid date";
    }
  }

  static String formatMonthYearFromDate(DateTime? dateTime) {
    if (dateTime == null) {
      return "N/A";
    }

    try {
      return DateFormat('MMMM yyyy').format(dateTime);
    } catch (e) {
      return "Invalid date";
    }
  }
}

extension AddMonthExtension on DateTime {
  DateTime addMonths(int months) {
    final r = months % 12;
    final q = (months - r) ~/ 12;
    var newYear = year + q;
    var newMonth = month + r;
    if (newMonth > 12) {
      newYear++;
      newMonth -= 12;
    }
    final newDay = min(day, _daysInMonth(newYear, newMonth));
    if (isUtc) {
      return DateTime.utc(newYear, newMonth, newDay, hour, minute, second,
          millisecond, microsecond);
    } else {
      return DateTime(newYear, newMonth, newDay, hour, minute, second,
          millisecond, microsecond);
    }
  }

  int _daysInMonth(int year, int month) {
    var result = _daysInMonthArray[month];
    if (month == 2 && _isLeapYear(year)) result++;
    return result;
  }

  bool _isLeapYear(int year) =>
      (year % 4 == 0) && ((year % 100 != 0) || (year % 400 == 0));
  static const _daysInMonthArray = [
    0,
    31,
    28,
    31,
    30,
    31,
    30,
    31,
    31,
    30,
    31,
    30,
    31
  ];
}

extension isSameDateAs on DateTime {
  bool isSameDate(DateTime other) {
    return year == other.year && month == other.month && day == other.day;
  }
}
