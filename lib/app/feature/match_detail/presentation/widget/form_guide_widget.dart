import 'package:kickoff/core/constant/app_colors.dart';
import 'package:kickoff/core/constant/app_typography.dart';
import 'package:material_ui/material_ui.dart';

class FormGuideWidget extends StatelessWidget {
  final String teamAbbr;
  final List<String> formList;

  const FormGuideWidget({super.key, required this.teamAbbr, required this.formList});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(teamAbbr, style: AppTypography.fS12W600),
        const SizedBox(height: 3),
        Row(mainAxisSize: MainAxisSize.min,
          children: .generate(5, (index) {
            final res = index < formList.length ? formList[index] : 'D';
            Color dotColor = Colors.white.withValues(alpha: 0.25);
            if (res == 'W') dotColor = Colors.white;
            if (res == 'D') dotColor = AppColors.accent;

            return Container(width: 10, height: 10, margin: const .only(right: 2),
              decoration: BoxDecoration(color: dotColor),
            );
          }),
        ),
      ],
    );
  }
}