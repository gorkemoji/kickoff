import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:material_ui/material_ui.dart';

class AuthBottomPromptWidget extends StatelessWidget {
  final String promptText;
  final String actionText;
  final VoidCallback onTap;

  const AuthBottomPromptWidget({super.key, required this.promptText, required this.actionText, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Row(mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(promptText, style: AppTypography.s14W400),
        GestureDetector(onTap: onTap,
          child: Text(" $actionText", style: AppTypography.s14W400.copyWith(color: AppColors.accent)),
        ),
      ],
    );
  }
}