import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/app/common/constant/app_urls.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_group.dart';
import 'package:kickoff/app/feature/matches/presentation/widget/match_card_widget.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/extension/l10n_extension.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:kickoff/core/widget/base_network_image.dart';
import 'package:material_ui/material_ui.dart';

class LeagueMatchSectionWidget extends StatelessWidget {
  final MatchGroup group;

  const LeagueMatchSectionWidget({super.key, required this.group});

  @override
  Widget build(BuildContext context) {
    final badgeUrl = AppUrls.competitionBadgeHigh(group.badgeUrl);
    final isLiveNowSection = group.stageId == 'live_now_section';

    final displayName = isLiveNowSection ? context.locale.liveNow : group.leagueName;
    final displayCountry = isLiveNowSection ? '' : group.country;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Row(
                children: [
                  if (badgeUrl.isNotEmpty) ...[
                    BaseNetworkImage(badgeUrl, width: 22, height: 22, fit: BoxFit.contain, errorWidget: const SizedBox.shrink()),
                    AppSpacing.sm.horizontal,
                  ],
                  Expanded(child: Text(displayName, style: AppTypography.s14W400, overflow: TextOverflow.ellipsis)),
                ],
              ),
            ),
            if (displayCountry.isNotEmpty) ...[
              AppSpacing.sm.horizontal,
              Text(displayCountry, style: AppTypography.s12W400),
            ],
          ],
        ).paddingOnly(top: AppSpacing.lg.value),
        ...group.matches.map((m) => MatchCardWidget(match: m, leagueName: group.leagueName)),
      ],
    );
  }
}
