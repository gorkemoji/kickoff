import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/core/exception/l10n_extension.dart';
import 'package:material_ui/material_ui.dart';

class BaseNotFoundWidget extends StatelessWidget {
  const BaseNotFoundWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.info_outline, size: 48, color: AppColors.textPrimary),
          const SizedBox(height: 8),
          Text(context.locale.notFound, style: AppTypography.s14W400.copyWith(color: AppColors.textPrimary)),
        ],
      ),
    );
  }
}