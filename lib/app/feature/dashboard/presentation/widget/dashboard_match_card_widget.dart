import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/app/common/constant/app_urls.dart';
import 'package:kickoff/app/feature/match_detail/presentation/view/match_detail_screen.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_item.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_status.dart';
import 'package:kickoff/core/constant/app_border_radius.dart';
import 'package:kickoff/core/constant/app_sizes.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/extension/date_extension.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:kickoff/core/util/navigator_util.dart';
import 'package:kickoff/core/widget/base_network_image.dart';
import 'package:material_ui/material_ui.dart';

class DashboardMatchCardWidget extends StatelessWidget {
  final MatchItem match;
  final String leagueName;

  const DashboardMatchCardWidget({super.key, required this.match, required this.leagueName});

  @override
  Widget build(BuildContext context) {
    final String homeLogo = AppUrls.teamLogoHigh(match.homeTeam.logoPath);
    final String awayLogo = AppUrls.teamLogoHigh(match.awayTeam.logoPath);

    return InkWell(
      borderRadius: AppBorderRadius.extraLarge.radius,
      onTap: () => NavigatorUtil.push(context, MatchDetailScreen(match: match, leagueName: leagueName)),
      child: Container(
        margin: EdgeInsets.symmetric(vertical: AppSpacing.sm.value, horizontal: AppSpacing.lg.value),
        decoration: BoxDecoration(color: AppColors.accent, borderRadius: AppBorderRadius.extraLarge.radius),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    children: [
                      Container(
                        width: AppSizes.displayExtraLarge.value,
                        height: AppSizes.displayExtraLarge.value,
                        decoration: const BoxDecoration(color: Colors.black26, shape: BoxShape.circle),
                        child: BaseNetworkImage(
                          homeLogo,
                          width: AppSizes.displayExtraLarge.value,
                          height: AppSizes.displayExtraLarge.value,
                          fit: BoxFit.contain,
                          errorWidget: Center(
                            child: Text(
                              match.homeTeam.name.isNotEmpty ? match.homeTeam.name[0].toUpperCase() : 'Home',
                              style: AppTypography.fS18W600.copyWith(color: AppColors.textSecondary),
                            ),
                          ),
                        ),
                      ),
                      AppSpacing.sm.vertical,
                      Text(
                        match.homeTeam.name.toUpperCase(),
                        textAlign: TextAlign.center,
                        style: AppTypography.fS18W600.copyWith(color: AppColors.textSecondary),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                Text('VS', style: AppTypography.fS18W600.copyWith(color: AppColors.textSecondary)),
                Expanded(
                  child: Column(
                    children: [
                      Container(
                        width: AppSizes.displayExtraLarge.value,
                        height: AppSizes.displayExtraLarge.value,
                        decoration: const BoxDecoration(color: Colors.black26, shape: BoxShape.circle),
                        child: BaseNetworkImage(
                          awayLogo,
                          width: AppSizes.displayExtraLarge.value,
                          height: AppSizes.displayExtraLarge.value,
                          fit: BoxFit.contain,
                          errorWidget: Center(
                            child: Text(
                              match.awayTeam.name.isNotEmpty ? match.awayTeam.name[0].toUpperCase() : 'Away',
                              style: AppTypography.fS18W600.copyWith(color: Colors.black),
                            ),
                          ),
                        ),
                      ),
                      AppSpacing.sm.vertical,
                      Text(
                        match.awayTeam.name.toUpperCase(),
                        textAlign: TextAlign.center,
                        style: AppTypography.fS18W600.copyWith(color: AppColors.textSecondary),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ).paddingOnly(left: AppSpacing.lg.value, top: AppSpacing.xl.value, right: AppSpacing.lg.value, bottom: AppSpacing.lg.value),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(bottom: AppBorderRadius.extraLarge.circularRadius, top: AppBorderRadius.large.circularRadius),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    decoration: BoxDecoration(color: AppColors.lightGrey, borderRadius: AppBorderRadius.large.radius),
                    child: Text(leagueName.toUpperCase(), style: AppTypography.fS12W600.copyWith(color: AppColors.textSecondary))
                        .paddingSymmetric(horizontal: AppSpacing.md.value, vertical: AppSpacing.xs.value),
                  ),
                  Text(
                    match.status == MatchStatus.upcoming
                        ? (match.startTime != null ? match.startTime!.toFormattedTime() : match.statusDescription)
                        : '${match.homeScore ?? 0}:${match.awayScore ?? 0}',
                    style: AppTypography.fS18W600.copyWith(fontSize: AppSizes.displayMedium.value, color: AppColors.textSecondary),
                  ),
                  Container(
                    decoration: BoxDecoration(color: AppColors.lightGrey, borderRadius: AppBorderRadius.large.radius),
                    child: Text(
                      match.startTime != null ? match.startTime!.toFormattedShortDate() : match.statusDescription,
                      style: AppTypography.fS12W600.copyWith(color: AppColors.textSecondary),
                    ).paddingSymmetric(horizontal: AppSpacing.md.value, vertical: AppSpacing.xs.value),
                  ),
                ],
              ).paddingSymmetric(horizontal: AppSpacing.lg.value, vertical: AppSpacing.md.value),
            ),
          ],
        ),
      ),
    );
  }
}