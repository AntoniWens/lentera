import 'package:intl/intl.dart';

class Util {
  static String toRupiah(int number) {
    final formatter = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);
    return formatter.format(number);
  }
  static String hari(int dayOfWeek) {
    switch (dayOfWeek) {
      case 7:
        return 'Senin';
      case 2:
        return 'Selasa';
      case 3:
        return 'Rabu';
      case 4:
        return 'Kamis';
      case 5:
        return 'Jumat';
      case 6:
        return 'Sabtu';
      case 1:
        return 'Minggu';
      default:
        return '';
    }
  }

}