import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/core/extension/l10n_extension.dart';
import 'package:material_ui/material_ui.dart';

class RecentSearchesRow extends StatelessWidget {
  final VoidCallback onClear;

  const RecentSearchesRow({
    super.key,
    required this.onClear
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: .spaceBetween,
      children: [
        Text(
          context.locale.recentSearches,
          style: AppTypography.s16W600.copyWith(color: AppColors.accent),
        ),
        TextButton(
          onPressed: onClear,
          child: Text(
            context.locale.clearHistory,
            style: AppTypography.s12W400.copyWith(color: Colors.redAccent),
          ),
        ),
      ],
    );
  }
}