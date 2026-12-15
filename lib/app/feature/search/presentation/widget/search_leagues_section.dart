import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/app/common/constant/app_urls.dart';
import 'package:kickoff/app/feature/league_detail/presentation/view/league_detail_view.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_group.dart';
import 'package:kickoff/core/constant/app_border_radius.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/extension/l10n_extension.dart';
import 'package:kickoff/core/util/country_flag_util.dart';
import 'package:kickoff/core/util/navigator_util.dart';
import 'package:kickoff/core/widget/base_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class SearchLeaguesSection extends StatelessWidget {
  final List<MatchGroup> leagues;

  const SearchLeaguesSection({super.key, required this.leagues});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        Text(
          context.locale.leagues,
          style: AppTypography.s16W600.copyWith(color: AppColors.accent),
        ),
        AppSpacing.sm.vertical,
        Column(
          children: leagues.map((group) {
            final flag = CountryFlagUtil.getFlagEmoji(group.country);
            final badgeUrl = AppUrls.competitionBadgeHigh(group.badgeUrl);

            return Container(
              margin: .only(bottom: AppSpacing.xs.value),
              child: InkWell(
                borderRadius: AppBorderRadius.large.radius,
                onTap: () => NavigatorUtil.push(context, LeagueDetailView(group: group)),
                child: Container(
                  padding: .all(AppSpacing.md.value),
                  decoration: BoxDecoration(
                    color: AppColors.darkGrey,
                    borderRadius: AppBorderRadius.large.radius,
                  ),
                  child: Row(
                    children: [
                      if (badgeUrl.isNotEmpty)
                        BaseNetworkImage(badgeUrl, width: 32, height: 32, fit: BoxFit.contain, errorWidget: const Icon(PhosphorIcons.trophyBold, color: AppColors.accent, size: 28))
                      else
                        const Icon(PhosphorIcons.trophyBold, color: AppColors.accent, size: 28),
                      AppSpacing.md.horizontal,
                      Expanded(
                        child: Column(
                          crossAxisAlignment: .start,
                          children: [
                            Text(group.leagueName, style: AppTypography.s16W600),
                            AppSpacing.xs.vertical,
                            Row(
                              children: [
                                Text(flag, style: const TextStyle(fontSize: 12)),
                                AppSpacing.xs.horizontal,
                                Text(group.country, style: AppTypography.s12W400.copyWith(color: AppColors.textPrimary)),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.arrow_forward_ios_rounded, color: Colors.white38, size: 16),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        ),
        AppSpacing.lg.vertical,
      ],
    );
  }
}
