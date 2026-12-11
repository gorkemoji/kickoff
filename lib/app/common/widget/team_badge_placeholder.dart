import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/core/extension/color_extension.dart';
import 'package:material_ui/material_ui.dart';

class TeamBadgePlaceholder extends StatelessWidget {
  final String teamName;
  final String? abbreviation;
  final String? firstColorHex;
  final double size;

  const TeamBadgePlaceholder({
    super.key,
    required this.teamName,
    this.abbreviation,
    this.firstColorHex,
    this.size = 48,
  });

  @override
  Widget build(BuildContext context) {
    final primaryColor = (firstColorHex != null && firstColorHex!.trim().isNotEmpty)
        ? firstColorHex!.parseTeamColor()
        : AppColors.accent;

    final abbr = (abbreviation != null && abbreviation!.trim().isNotEmpty)
        ? abbreviation!.trim().toUpperCase()
        : (teamName.length >= 3
            ? teamName.substring(0, 3).toUpperCase()
            : teamName.toUpperCase());

    final fontSize = size * 0.32;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            primaryColor,
            primaryColor.withValues(alpha: 0.7),
            Colors.black87,
          ],
        ),
        border: Border.all(
          color: primaryColor.withValues(alpha: 0.6),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: primaryColor.withValues(alpha: 0.25),
            blurRadius: 6,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Center(
        child: Text(
          abbr,
          style: AppTypography.fS12W600.copyWith(
            fontSize: fontSize,
            color: Colors.white,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.5,
          ),
        ),
      ),
    );
  }
}
