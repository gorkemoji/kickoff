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

  // tarih ve saati birlikte formatlar (29 Kas 18:00)
  String toFormattedDateTime({String locale = 'tr_TR'}) => DateFormat('d MMM HH:mm', locale).format(this);

  // tam tarih şeklinde formatlar (29 Kasım 2026)
  String toFormattedFullDate({String locale = 'tr_TR'}) => DateFormat('d MMMM yyyy', locale).format(this);

  // kısa şekilde formatlar (29 Kas)
  String toFormattedShortDate({String locale = 'tr_TR'}) => DateFormat('d MMM', locale).format(this);

  // gün kısaltması: Pzt, Sal, Çar (veya locale'e göre Mon, Tue)
  String toFormattedWeekday({String? locale}) => DateFormat.E(locale).format(this);

  // ay kısaltması: Kas, Ara (veya locale'e göre Nov, Dec)
  String toFormattedMonth({String? locale}) => DateFormat.MMM(locale).format(this);

  // bugün mü kontrolü
  bool get isToday {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }
}