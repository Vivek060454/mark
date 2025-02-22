import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';
import 'package:mark_app/utils/strings_utils.dart';

class AppDateFormatter {
  DateTime fromTimeStamp(int milliSec) {
    return DateTime.fromMillisecondsSinceEpoch(milliSec);
  }

  String parseFromTimeStamp(int milliSec,
      {String format = "dd MMM yyyy hh:mm a"}) {
    try {
      final date = DateTime.fromMillisecondsSinceEpoch(milliSec);
      final formatter = DateFormat(format);
      return formatter.format(date);
    } catch (e) {
      if (kDebugMode) {
        print('Error parsing timestamp: $e');
      }
      return '';
    }
  }

  String getRelativeTime(DateTime? dateTime) {
    if (dateTime == null) {
      return '';
    }

    DateTime now = DateTime.now();

    if (dateTime.year == now.year &&
        dateTime.month == now.month &&
        dateTime.day == now.day) {
      return 'Today';
    }

    Duration difference = now.difference(dateTime);

    if (difference.inDays == 1) {
      return '1 day ago';
    } else if (difference.inDays == 2) {
      return '2 days ago';
    } else if (difference.inDays == 15) {
      return '15 days ago';
    } else if (difference.inDays < 30) {
      return '${difference.inDays} days ago';
    } else {
      return '${dateTime.day} ${getMonthName(dateTime.month)} ${dateTime.year}';
    }
  }

  String getMonthName(int month) {
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December'
    ];
    return months[month - 1];
  }

  String getCurrentDateString({String format = "dd MMM yyyy hh:mm a"}) {
    try {
      final date = DateTime.now();
      final formatter = DateFormat(format);
      return formatter.format(date);
    } catch (e) {
      if (kDebugMode) {
        print('Error getting current date string: $e');
      }
      return '';
    }
  }

  String getDateString({String format = "dd MMM yyyy", DateTime? date}) {
    try {
      final formatter = DateFormat(format);
      return formatter.format(date!);
    } catch (e) {
      if (kDebugMode) {
        print('Error formatting date string: $e');
      }
      return '';
    }
  }

  String getCurrentDateStringForApis({String format = "yyyy-MM-dd HH:mm:ss"}) {
    try {
      final date = DateTime.now();
      final formatter = DateFormat(format);
      return formatter.format(date);
    } catch (e) {
      if (kDebugMode) {
        print('Error getting current date string for APIs: $e');
      }
      return '';
    }
  }

  DateTime? parseStringDateTime(String? dateTime,
      {String fromFormat = "yyyy-MM-dd HH:mm:ss"}) {
    if (dateTime == null) return null;
    try {
      return DateFormat(fromFormat).parse(dateTime);
    } catch (e) {
      if (kDebugMode) {
        print('Error parsing string to DateTime: $e');
      }
      return null;
    }
  }

  final DateFormat _shortTimeFormat = DateFormat('HH:mm');
  final DateFormat _shortIntTimeFormat = DateFormat('HHmm');

  String formatShortTime(DateTime time) {
    try {
      return _shortTimeFormat.format(time);
    } catch (e) {
      if (kDebugMode) {
        print('Error formatting short time: $e');
      }
      return '';
    }
  }

  DateTime parseShortTime(String formattedTime) {
    try {
      return _shortTimeFormat.parse(formattedTime);
    } catch (e) {
      if (kDebugMode) {
        print('Error parsing short time: $e');
      }
      return DateTime(0);
    }
  }

  int? formatDateInt(DateTime time) {
    try {
      return int.tryParse(_shortIntTimeFormat.format(time));
    } catch (e) {
      if (kDebugMode) {
        print('Error formatting date to int: $e');
      }
      return null;
    }
  }

  DateTime parseShortIntTime(int intTime) {
    try {
      String timeString = intTime.toString().padLeft(4, '0');
      return _shortTimeFormat
          .parse('${timeString.substring(0, 2)}:${timeString.substring(2, 4)}');
    } catch (e) {
      if (kDebugMode) {
        print('Error parsing short int time: $e');
      }
      return DateTime(0);
    }
  }

  int? getCurrentShortTime() {
    try {
      return formatDateInt(DateTime.now());
    } catch (e) {
      if (kDebugMode) {
        print('Error getting current short time: $e');
      }
      return null;
    }
  }

  int getCurrentWeekDayInt() {
    try {
      return DateTime
          .now()
          .weekday;
    } catch (e) {
      if (kDebugMode) {
        print('Error getting current weekday: $e');
      }
      return 0; // Assuming 0 represents an error or default value.
    }
  }

  ShortTimeAndWeekDay getTimeAndDay() {
    try {
      final date = DateTime.now();
      return ShortTimeAndWeekDay(formatDateInt(date), date.weekday);
    } catch (e) {
      if (kDebugMode) {
        print('Error getting time and day: $e');
      }
      return ShortTimeAndWeekDay(null, 0);
    }
  }

  String calculateDaysToGoFor(String targetDate) {
    try {
      DateTime currentDate = DateTime.now().toLocal();
      DateTime target;

      // Ensure targetDate is not null or empty
      if (targetDate.isEmpty) {
        return "";
        // return "Invalid date format";
      }

      // Handle UTC or local time format
      if (targetDate.endsWith("Z")) {
        target = DateTime.parse(targetDate).toLocal(); // Converts from UTC to local time
      } else {
        target = DateTime.parse(targetDate); // Local date parsing
      }

      Duration difference = currentDate.difference(target);

      if (difference.inSeconds < 60) {
        return AppString().justNow;
      } else if (difference.inMinutes < 60) {
        return "${difference.inMinutes} ${AppString().minAgo}";
      } else if (difference.inHours < 24) {
        return "${difference.inHours} ${AppString().hour}${difference.inHours > 1 ? '${AppString().s}' : ''} ${AppString().ago}";
      } else if (difference.inDays < 7) {
        return "${difference.inDays} ${AppString().day}${difference.inDays > 1 ? '${AppString().s}' : ''} ${AppString().ago}";
      } else if (difference.inDays < 30) {
        int weeks = (difference.inDays / 7).floor();
        return "$weeks ${AppString().week}${weeks > 1 ? '${AppString().s}' : ''} ${AppString().ago}";
      } else if (difference.inDays < 365) {
        int months = (difference.inDays / 30).floor();
        return "$months ${AppString().month}${months > 1 ? '${AppString().s}' : ''} ${AppString().ago}";
      } else {
        int years = (difference.inDays / 365).floor();
        return "$years ${AppString().year}${years > 1 ? '${AppString().s}' : ''} ${AppString().ago}";
      }
    } catch (e) {
      print("Error parsing date: $e");
      return "";
    }
  }





  // String calculateDaysToGoFor(String targetDate) {
  //   DateTime currentDate = DateTime.now().toLocal();
  //   currentDate =
  //       DateTime(currentDate.year, currentDate.month, currentDate.day);
  //
  //   DateTime target = DateTime.parse(targetDate).toLocal();
  //   target = DateTime(target.year, target.month, target.day);
  //
  //   int differenceInDays = target
  //       .difference(currentDate)
  //       .inDays;
  //
  //   String message;
  //
  //   if (differenceInDays == 0) {
  //     String formattedTime = target.hour == 0 && target.minute == 0
  //         ? ""
  //         : "${target.hour}:${target.minute.toString().padLeft(2, '0')}";
  //     message = formattedTime.isEmpty ? "Today" : "Today at $formattedTime";
  //   } else if (differenceInDays == 1) {
  //     message = "1 day to go";
  //   } else if (differenceInDays > 0) {
  //     message = "$differenceInDays days to go";
  //   } else if (differenceInDays == -1) {
  //     message = "1 day ago";
  //   } else if (differenceInDays < 0) {
  //     message = "${-differenceInDays} days ago";
  //   } else {
  //     String formattedDate = "${target.day}-${target.month}-${target.year}";
  //     message = "$formattedDate";
  //   }
  //
  //   return message;
  // }



  String calculateDaysToGo(String targetDate) {
    DateTime currentDate = DateTime.now().toLocal();
    currentDate =
        DateTime(currentDate.year, currentDate.month, currentDate.day);

    DateTime target = DateTime.parse(targetDate).toLocal();
    target = DateTime(target.year, target.month, target.day);

    int differenceInDays = target
        .difference(currentDate)
        .inDays;

    String message;

    if (differenceInDays == 0) {
      message = "Today";
    } else if (differenceInDays == 1) {
      message = "1 day to go";
    } else if (differenceInDays > 0) {
      message = "$differenceInDays days to go";
    } else {
      String formattedDate = "${target.day}-${target.month}-${target.year}";
      message = "$formattedDate";
    }

    return message;
  }
}

class ShortTimeAndWeekDay {
  final int? shortTime;
  final int weekDay;

  ShortTimeAndWeekDay(this.shortTime, this.weekDay);
}

//
// class AppDateFormatter {
//   DateTime fromTimeStamp(int milliSec) {
//     return DateTime.fromMillisecondsSinceEpoch(milliSec);
//   }
//
//   String parseFromTimeStamp(int milliSec, {String format = "dd MMM yyyy hh:mm a"}) {
//     final date = DateTime.fromMillisecondsSinceEpoch(milliSec);
//     final formatter = DateFormat(format);
//     return formatter.format(date);
//   }
//
//   String getCurrentDateString({String format = "dd MMM yyyy hh:mm a"}) {
//     final date = DateTime.now();
//     final formatter = DateFormat(format);
//     return formatter.format(date);
//   }
//
//   String getDateString({String format = "dd MMM yyyy", DateTime? date}) {
//     // final date = DateTime.now();
//     final formatter = DateFormat(format);
//     return formatter.format(date!);
//   }
//
//   String getCurrentDateStringForApis({String format = "yyyy-MM-dd HH:mm:ss"}) {
//     final date = DateTime.now();
//     final formatter = DateFormat(format);
//     return formatter.format(date);
//   }
//
//   DateTime? parseStringDateTime(String? dateTime, {String fromFormat = "yyyy-MM-dd HH:mm:ss"}) {
//     if(dateTime==null) return null;
//     try {
//       return DateFormat(fromFormat).parse(dateTime);
//     } catch (_) {
//       return null;
//     }
//   }
//
//   final DateFormat _shortTimeFormat = DateFormat('HH:mm');
//   final DateFormat _shortIntTimeFormat = DateFormat('HHmm');
//
//   String formatShortTime(DateTime time) {
//     return _shortTimeFormat.format(time);
//   }
//
//   DateTime parseShortTime(String formattedTime) {
//     return _shortTimeFormat.parse(formattedTime);
//   }
//
//   int? formatDateInt(DateTime time) {
//     return int.tryParse(_shortIntTimeFormat.format(time));
//   }
//
//   DateTime parseShortIntTime(int intTime) {
//     String timeString = intTime.toString().padLeft(4, '0');
//     return _shortTimeFormat.parse('${timeString.substring(0, 2)}:${timeString.substring(2, 4)}');
//   }
//
//   int? getCurrentShortTime() {
//     return formatDateInt(DateTime.now());
//   }
//
//   int getCurrentWeekDayInt() {
//     return DateTime.now().weekday;
//   }
//
//   ShortTimeAndWeekDay getTimeAndDay() {
//     final date = DateTime.now();
//     return ShortTimeAndWeekDay(formatDateInt(date), date.weekday);
//   }
// }
//
// class ShortTimeAndWeekDay {
//   final int? shortTime;
//   final int weekDay;
//
//   ShortTimeAndWeekDay(this.shortTime, this.weekDay);
// }
