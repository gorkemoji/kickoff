import 'package:kickoff/app/common/constant/app_typography.dart';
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
    this.labelColor = Colors.black54,
  });

  @override
  Widget build(BuildContext context) {
    final double computedHeight = (percentage * 0.55) + 22.0;
    final double cardHeight = computedHeight.clamp(20.0, 75.0);

    return Container(height: cardHeight,
      padding: const .symmetric(horizontal: 4, vertical: 4),
      decoration: BoxDecoration(color: color, borderRadius: .circular(12),),
      child: Center(
        child: FittedBox(fit: BoxFit.scaleDown,
          child: Row(mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(percentageText, style: AppTypography.fS12W600.copyWith(color: textColor)),
              const SizedBox(width: 3),
              Text(labelText,
                style: AppTypography.fS12W600.copyWith(color: labelColor),
              ),
            ],
          ),
        ),
      ),
    );
  }
}