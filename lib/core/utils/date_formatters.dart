import 'package:intl/intl.dart';

abstract final class DateFormatters {
  static String gregorian(DateTime date, {String locale = 'ar'}) {
    return DateFormat.yMMMEd(locale).format(date);
  }

  static String gregorianShort(DateTime date, {String locale = 'ar'}) {
    return DateFormat.MMMd(locale).format(date);
  }

  static String isoDate(DateTime date) {
    return DateFormat('yyyy-MM-dd').format(date);
  }
}
