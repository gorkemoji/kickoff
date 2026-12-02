import 'package:intl/intl.dart';

extension DateTimeExtension on DateTime {
  // api isteği için istenen format YYYYMMDD formatına çevirir
  String toApiDateString() {
    final y = year.toString().padLeft(4, '0');
    final m = month.toString().padLeft(2, '0');
    final d = day.toString().padLeft(2, '0');
    return '$y$m$d';
  }

  // saati hh:mm şeklinde formatlar
  String toFormattedTime() => DateFormat('HH:mm').format(this);

  // tam tarih şeklinde formatlar (29 Kasım 2026)
  String toFormattedFullDate({String locale = 'tr_TR'}) => DateFormat('d MMMM yyyy', locale).format(this);

  // kısa şekilde formatlar (29 Kas)
  String toFormattedShortDate({String locale = 'tr_TR'}) => DateFormat('d MMM', locale).format(this);

  // bugün mü kontrolü
  bool get isToday {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }
}