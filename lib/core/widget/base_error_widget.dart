import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/core/extension/l10n_extension.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:material_ui/material_ui.dart';

class BaseErrorWidget extends StatelessWidget {
  final String error;
  final Color color;

  const BaseErrorWidget({super.key, required this.error, required this.color});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, size: 64, color: color),
          const SizedBox(height: 8),
          Text(context.locale.errorTitle, textAlign: TextAlign.center, style: AppTypography.s18W600.copyWith(color: color)),
          const SizedBox(height: 8),
          Text(error, textAlign: TextAlign.center, style: AppTypography.s14W400.copyWith(color: Colors.grey)),
        ],
      ).paddingAll(24),
    );
  }
}