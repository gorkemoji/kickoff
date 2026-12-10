import 'package:kickoff/app/feature/matches/domain/entity/match_group.dart';
import 'package:kickoff/app/feature/matches/presentation/widget/match_card_widget.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/app/common/constant/app_urls.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:kickoff/core/widget/base_network_image.dart';
import 'package:material_ui/material_ui.dart';

class LeagueMatchSectionWidget extends StatelessWidget {
  final MatchGroup group;

  const LeagueMatchSectionWidget({super.key, required this.group});

  @override
  Widget build(BuildContext context) {
    final badgeUrl = AppUrls.competitionBadgeHigh(group.badgeUrl);

    return Column(crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Row(
                children: [
                  if (badgeUrl.isNotEmpty) ...[
                    BaseNetworkImage(badgeUrl, width: 22, height: 22, fit: BoxFit.contain, errorWidget: const SizedBox.shrink()),
                    const SizedBox(width: 8),
                  ],
                  Expanded(child: Text(group.leagueName, style: AppTypography.s14W400, overflow: TextOverflow.ellipsis)),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Text(group.country, style: AppTypography.s12W400),
          ],
        ).paddingOnly(top: 16),
        ...group.matches.map((m) => MatchCardWidget(match: m, leagueName: group.leagueName)),
      ],
    );
  }
}