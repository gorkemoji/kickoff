import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/extension/l10n_extension.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:material_ui/material_ui.dart';

class BaseErrorWidget extends StatelessWidget {
  final String error;
  final VoidCallback? onRetry;
  final Color color;

  const BaseErrorWidget({
    super.key,
    required this.error,
    this.onRetry,
    this.color = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.error_outline_rounded, color: color, size: 48),
        AppSpacing.sm.vertical,
        Text(
          context.locale.errorTitle,
          style: AppTypography.s16W600.copyWith(color: color),
        ),
        AppSpacing.xs.vertical,
        Text(
          error,
          style: AppTypography.s12W400.copyWith(color: color.withValues(alpha: 0.7)),
          textAlign: TextAlign.center,
        ),
        if (onRetry != null) ...[
          AppSpacing.md.vertical,
          ElevatedButton(
            onPressed: onRetry,
            child: const Text('Retry'),
          ),
        ],
      ],
    ).paddingAll(AppSpacing.lg.value);
  }
}