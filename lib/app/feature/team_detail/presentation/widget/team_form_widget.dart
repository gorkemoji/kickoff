import 'package:kickoff/app/common/constant/app_colors.dart';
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
        Color dotColor = Colors.white;
        if (res == 'W') dotColor = AppColors.accent;
        if (res == 'L') dotColor = Colors.red;
        if (res == 'D') dotColor = Colors.white;

        return Container(width: 10, height: 10, margin: const .only(right: 2), decoration: BoxDecoration(color: dotColor));
      }),
    );
  }
}