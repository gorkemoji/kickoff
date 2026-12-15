import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/core/constant/app_border_radius.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/extension/l10n_extension.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class NotificationPermissionBannerWidget extends StatelessWidget {
  const NotificationPermissionBannerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: AppSpacing.lg.value, vertical: AppSpacing.sm.value),
      padding: EdgeInsets.all(AppSpacing.md.value),
      decoration: BoxDecoration(
        color: Colors.amber.shade900.withValues(alpha: 0.25),
        borderRadius: AppBorderRadius.extraLarge.radius,
        border: Border.all(color: Colors.amber.shade600, width: 1),
      ),
      child: Row(
        children: [
          Icon(PhosphorIcons.warningCircleBold, color: Colors.amber.shade400, size: 28),
          AppSpacing.md.horizontal,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.locale.notificationPermissionWarningTitle,
                  style: AppTypography.s14W400.copyWith(color: Colors.amber.shade400, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 2),
                Text(
                  context.locale.notificationPermissionWarningMessage,
                  style: AppTypography.s12W400,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
