import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/extension/l10n_extension.dart';
import 'package:material_ui/material_ui.dart';

class BaseNotFoundWidget extends StatelessWidget {
  const BaseNotFoundWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.search_off_rounded, color: AppColors.accent, size: 48),
          AppSpacing.sm.vertical,
          Text(context.locale.notFound, style: AppTypography.s16W600),
        ],
      ),
    );
  }
}
