import 'dart:ui';
import 'package:kickoff/app/common/constant/app_colors.dart';

extension ParseColor on String {
  Color parseTeamColor() {
    if (trim().isEmpty) return AppColors.accent;
    final cleanHex = trim().replaceAll('#', '');
    if (cleanHex.length == 6) {
      try {
        return Color(int.parse('FF$cleanHex', radix: 16));
      } catch (_) {}
    }
    return AppColors.accent;
  }
}