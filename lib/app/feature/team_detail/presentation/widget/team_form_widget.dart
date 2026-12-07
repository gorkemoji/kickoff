import 'package:kickoff/core/constant/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class TeamFormWidget extends StatelessWidget {
  final List<String> formList;

  const TeamFormWidget({super.key, required this.formList});

  @override
  Widget build(BuildContext context) {
    if (formList.isEmpty) return const SizedBox.shrink();

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        final res = index < formList.length ? formList[index] : 'D';
        Color dotColor = Colors.white.withValues(alpha: 0.25);
        if (res == 'W') dotColor = Colors.white;
        if (res == 'D') dotColor = AppColors.accent;

        return Container(width: 10, height: 10, margin: const .only(right: 2), decoration: BoxDecoration(color: dotColor));
      }),
    );
  }
}