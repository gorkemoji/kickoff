extension ApiDateParsingExtension on Object? {
  DateTime? parseEsd() { //gelen 20261130140500 şeklindeki tarih saati ayıklar
    if (this == null) return null;

    final value = toString();
    if (value.length != 14) return null;

    try {
      final y = int.parse(value.substring(0, 4));
      final m = int.parse(value.substring(4, 6));
      final d = int.parse(value.substring(6, 8));
      final hh = int.parse(value.substring(8, 10));
      final mm = int.parse(value.substring(10, 12));
      final ss = int.parse(value.substring(12, 14));

      return DateTime(y, m, d, hh, mm, ss);
    } catch (_) { return null; }
  }
}