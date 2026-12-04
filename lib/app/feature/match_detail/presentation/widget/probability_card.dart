import 'package:kickoff/core/constant/app_typography.dart';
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
    final double cardHeight = (percentage * 2).toDouble();

    return Container(height: cardHeight,
      padding: const .only(bottom: 8),
      decoration: BoxDecoration(color: color, borderRadius: .circular(16)),
      child: Align(alignment: Alignment.bottomCenter,
        child: Row(mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Text(percentageText, style: AppTypography.fS18W600.copyWith(color: textColor)),
            const SizedBox(width: 4),
            Text(labelText, style: AppTypography.fS12W600.copyWith(color: labelColor)),
          ],
        ),
      ),
    );
  }
}