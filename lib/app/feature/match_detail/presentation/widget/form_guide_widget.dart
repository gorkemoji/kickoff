import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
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
          children: List.generate(5, (index) {
            final res = index < formList.length ? formList[index] : '';
            Color dotColor = Colors.white24;
            if (res == 'W') dotColor = AppColors.accent;
            if (res == 'L') dotColor = Colors.red;
            if (res == 'D') dotColor = Colors.white;

            return Container(width: 10, height: 10, margin: const .only(right: 3), decoration: BoxDecoration(color: dotColor));
          }),
        ),
      ],
    );
  }
}