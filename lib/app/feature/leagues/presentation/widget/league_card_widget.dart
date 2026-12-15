import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/app/common/constant/app_urls.dart';
import 'package:kickoff/app/feature/league_detail/presentation/view/league_detail_view.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_group.dart';
import 'package:kickoff/core/constant/app_border_radius.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/util/country_flag_util.dart';
import 'package:kickoff/core/util/navigator_util.dart';
import 'package:kickoff/core/widget/base_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class LeagueCardWidget extends StatelessWidget {
  final MatchGroup group;

  const LeagueCardWidget({super.key, required this.group});

  @override
  Widget build(BuildContext context) {
    final flag = CountryFlagUtil.getFlagEmoji(group.country);
    final badgeUrl = AppUrls.competitionBadgeHigh(group.badgeUrl);

    final displayName = (group.leagueName == 'League Stage' && group.country.isNotEmpty)
        ? group.country
        : group.leagueName;

    return InkWell(
      borderRadius: AppBorderRadius.extraLarge.radius,
      onTap: () => NavigatorUtil.push(context, LeagueDetailView(group: group)),
      child: Container(
        margin: EdgeInsets.only(bottom: AppSpacing.md.value),
        padding: EdgeInsets.all(AppSpacing.lg.value),
        decoration: BoxDecoration(
          color: AppColors.darkGrey,
          borderRadius: AppBorderRadius.extraLarge.radius,
          border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
        ),
        child: Row(
          children: [
            if (badgeUrl.isNotEmpty)
              BaseNetworkImage(
                badgeUrl,
                width: 40,
                height: 40,
                fit: BoxFit.contain,
                errorWidget: const Icon(PhosphorIcons.trophyBold, color: AppColors.accent, size: 32),
              )
            else
              const Icon(PhosphorIcons.trophyBold, color: AppColors.accent, size: 32),
            AppSpacing.lg.horizontal,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    displayName,
                    style: AppTypography.s16W600,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  AppSpacing.xs.vertical,
                  Row(
                    children: [
                      Text(flag, style: const TextStyle(fontSize: 13)),
                      AppSpacing.xs.horizontal,
                      Text(
                        group.country,
                        style: AppTypography.s12W400.copyWith(color: AppColors.textPrimary),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios_rounded, color: Colors.white38, size: 16),
          ],
        ),
      ),
    );
  }
}
