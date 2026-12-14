import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/core/constant/app_border_radius.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:material_ui/material_ui.dart';

class ProbabilityCard extends StatelessWidget {
  final String percentageText;
  final String labelText;
  final int percentage;
  final Color color;
  final Color textColor;
  final Color labelColor;

  const ProbabilityCard({
    super.key,
    required this.percentageText,
    required this.labelText,
    required this.percentage,
    required this.color,
    this.textColor = Colors.black,
    this.labelColor = Colors.black87,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.xs.value, vertical: AppSpacing.xs.value),
      decoration: BoxDecoration(
        color: color,
        borderRadius: AppBorderRadius.large.radius,
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              percentageText,
              style: AppTypography.fS18W600.copyWith(color: textColor),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 2),
            Text(
              labelText.toUpperCase(),
              style: AppTypography.fS12W600.copyWith(color: labelColor),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
