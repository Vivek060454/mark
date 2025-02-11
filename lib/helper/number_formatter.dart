import 'package:intl/intl.dart';

class NumberFormatter {
  String formatNumber(int number) {
    if (number < 1000) {
      return number.toString();
    }

    if (number >= 1000 && number < 100000) {
      return '${(number / 1000).toStringAsFixed(1)}K';
    } else if (number >= 100000 && number < 10000000) {
      return '${(number / 100000).toStringAsFixed(1)}L';
    } else if (number >= 10000000 && number < 1000000000) {
      return '${(number / 1000000).toStringAsFixed(1)}M';
    } else {
      return '${(number / 1000000000).toStringAsFixed(1)}B';
    }
  }



  String formatNumberComma(int number) {
    final formatter = NumberFormat('#,###');
    return formatter.format(number);
  }
}

