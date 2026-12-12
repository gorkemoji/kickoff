import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_item.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_status.dart';
import 'package:kickoff/core/constant/app_border_radius.dart';
import 'package:kickoff/core/constant/app_sizes.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/extension/date_extension.dart';
import 'package:material_ui/material_ui.dart';

class CardDetailsRow extends StatelessWidget {
  final MatchItem match;

  const CardDetailsRow({super.key, required this.match});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          flex: 1,
          child: Container(
            padding: .symmetric(vertical: AppSpacing.sm.value, horizontal: AppSpacing.md.value),
            decoration: BoxDecoration(color: AppColors.lightGrey, borderRadius: AppBorderRadius.large.radius),
            child: Text(
              match.startTime != null ? match.startTime!.toFormattedShortDate() : match.statusDescription,
              style: AppTypography.fS12W600.copyWith(color: AppColors.textSecondary),
            ),
          ),
        ),
        Flexible(
          flex: 1,
          child: Text(
            match.status == MatchStatus.upcoming
                ? (match.startTime != null ? match.startTime!.toFormattedTime() : match.statusDescription)
                : '${match.homeScore ?? 0}:${match.awayScore ?? 0}',
            style: AppTypography.fS18W600.copyWith(fontSize: AppSizes.displayMedium.value, color: AppColors.textSecondary),
          ),
        ),
        Flexible(
          flex: 1,
          child: Container(
            padding: .symmetric(vertical: AppSpacing.sm.value, horizontal: AppSpacing.md.value),
            decoration: BoxDecoration(color: AppColors.lightGrey, borderRadius: AppBorderRadius.large.radius),
            child: Text(
              match.startTime != null ? match.startTime!.toFormattedTime() : match.statusDescription,
              style: AppTypography.fS12W600.copyWith(color: AppColors.textSecondary),
            ),
          ),
        ),
      ],
    );
  }
}