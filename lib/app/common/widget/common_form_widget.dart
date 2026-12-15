import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:material_ui/material_ui.dart';

class CommonFormWidget extends StatelessWidget {
  final List<String> formList;

  const CommonFormWidget({super.key, required this.formList});

  @override
  Widget build(BuildContext context) {
    if (formList.isEmpty) return const SizedBox.shrink();

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        if (index >= formList.length) return const SizedBox.shrink();
        final res = formList[index];

        Color dotColor = Colors.white24;

        if (res == 'W') {
          dotColor = AppColors.accent;
        } else if (res == 'L') {
          dotColor = Colors.redAccent;
        } else if (res == 'D') {
          dotColor = Colors.white;
        }

        return Container(
          width: 10,
          height: 10,
          margin: .only(right: AppSpacing.xs.value),
          decoration: BoxDecoration(
            color: dotColor,
            borderRadius: .circular(2.5),
          ),
        );
      }),
    );
  }
}