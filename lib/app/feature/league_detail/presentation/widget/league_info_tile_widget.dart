import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/core/constant/app_border_radius.dart';
import 'package:kickoff/core/constant/app_sizes.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:material_ui/material_ui.dart';

class LeagueInfoTileWidget extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const LeagueInfoTileWidget({super.key, required this.label, required this.value, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppSpacing.lg.value),
      decoration: BoxDecoration(
        color: AppColors.darkGrey,
        borderRadius: AppBorderRadius.extraLarge.radius,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            padding: EdgeInsets.all(AppSpacing.xs.value),
            decoration: BoxDecoration(color: AppColors.accent.withValues(alpha: 0.15), shape: BoxShape.circle),
            child: Icon(icon, color: AppColors.accent, size: AppSizes.displaySmall.value),
          ),
          AppSpacing.xs.vertical,
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(label, style: AppTypography.s12W400.copyWith(color: AppColors.textPrimary)),
              const SizedBox(height: 2),
              Text(
                value,
                style: AppTypography.fS18W600.copyWith(color: Colors.white),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
