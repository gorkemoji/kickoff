import 'package:equatable/equatable.dart';

class StatisticItem extends Equatable {
  final String label; // "Topla Oynama", "Şut", "Korner", "Faul" vs.
  final int homeValue;
  final int awayValue;

  const StatisticItem({
    required this.label,
    required this.homeValue,
    required this.awayValue,
  });

  // Karşılaştırma çubuğu için ev sahibi oranı (0.0 - 1.0)
  double get homePercentage {
    final total = homeValue + awayValue;
    if (total == 0) return 0.5;
    return homeValue / total;
  }

  // Karşılaştırma çubuğu için deplasman oranı (0.0 - 1.0)
  double get awayPercentage {
    final total = homeValue + awayValue;
    if (total == 0) return 0.5;
    return awayValue / total;
  }

  @override
  List<Object?> get props => [label, homeValue, awayValue];
}