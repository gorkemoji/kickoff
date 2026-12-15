import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/app/common/constant/app_urls.dart';
import 'package:kickoff/app/feature/league_detail/domain/entity/standing_item.dart';
import 'package:kickoff/app/feature/team_detail/presentation/view/team_detail_view.dart';
import 'package:kickoff/core/constant/app_border_radius.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/util/navigator_util.dart';
import 'package:kickoff/core/widget/base_network_image.dart';
import 'package:material_ui/material_ui.dart';

class StandingRowWidget extends StatelessWidget {
  final StandingItem item;

  const StandingRowWidget({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final isTop3 = item.rank <= 3;
    final logoUrl = AppUrls.teamLogoMedium(item.teamLogo);

    return InkWell(
      borderRadius: AppBorderRadius.medium.radius,
      onTap: () => NavigatorUtil.push(
        context,
        TeamDetailView(
          teamId: item.teamId,
          teamName: item.teamName,
          teamLogo: item.teamLogo,
        ),
      ),
      child: Container(
        margin: EdgeInsets.symmetric(vertical: AppSpacing.xs.value),
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.sm.value,
          vertical: AppSpacing.sm.value,
        ),
        decoration: BoxDecoration(
          color: isTop3 ? AppColors.accent.withValues(alpha: 0.12) : AppColors.darkGrey.withValues(alpha: 0.6),
          borderRadius: AppBorderRadius.medium.radius,
          border: isTop3 ? Border.all(color: AppColors.accent.withValues(alpha: 0.3), width: 1) : null,
        ),
        child: Row(
          children: [
            SizedBox(
              width: 20,
              child: Text(
                '${item.rank}',
                textAlign: TextAlign.center,
                style: AppTypography.s12W400.copyWith(
                  color: isTop3 ? AppColors.accent : Colors.white,
                  fontWeight: isTop3 ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),
            AppSpacing.xs.horizontal,
            Expanded(
              child: Row(
                children: [
                  if (logoUrl.isNotEmpty) ...[
                    BaseNetworkImage(logoUrl, width: 20, height: 20, fit: BoxFit.contain, errorWidget: const SizedBox.shrink()),
                    AppSpacing.xs.horizontal,
                  ],
                  Expanded(
                    child: Text(
                      item.teamName,
                      style: AppTypography.s12W400.copyWith(color: Colors.white, height: 1.2),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: 28, child: Text('${item.played}', textAlign: TextAlign.center, style: AppTypography.s12W400)),
            SizedBox(width: 28, child: Text('${item.win}', textAlign: TextAlign.center, style: AppTypography.s12W400)),
            SizedBox(width: 28, child: Text('${item.draw}', textAlign: TextAlign.center, style: AppTypography.s12W400)),
            SizedBox(width: 28, child: Text('${item.loss}', textAlign: TextAlign.center, style: AppTypography.s12W400)),
            SizedBox(
              width: 32,
              child: Text(
                '${item.goalDifference > 0 ? '+' : ''}${item.goalDifference}',
                textAlign: TextAlign.center,
                style: AppTypography.s12W400,
              ),
            ),
            SizedBox(
              width: 32,
              child: Text(
                '${item.points}',
                textAlign: TextAlign.center,
                style: AppTypography.s14W400.copyWith(
                  fontWeight: FontWeight.bold,
                  color: isTop3 ? AppColors.accent : Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
