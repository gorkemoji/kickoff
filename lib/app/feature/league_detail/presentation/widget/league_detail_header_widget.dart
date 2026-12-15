import 'package:kickoff/app/common/constant/app_urls.dart';
import 'package:kickoff/app/common/widget/base_header_widget.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_group.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/extension/l10n_extension.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:kickoff/core/widget/base_network_image.dart';
import 'package:material_ui/material_ui.dart';

class LeagueDetailHeaderWidget extends StatelessWidget {
  final MatchGroup group;

  const LeagueDetailHeaderWidget({super.key, required this.group});

  @override
  Widget build(BuildContext context) {
    final String fullBadgeUrl = AppUrls.competitionBadgeHigh(group.badgeUrl);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: BaseHeaderWidget(
            title: context.locale.explore,
            subtitle: group.leagueName,
          ),
        ),
        if (fullBadgeUrl.isNotEmpty) ...[
          BaseNetworkImage(fullBadgeUrl, width: 44, height: 44, fit: BoxFit.contain),
        ],
      ],
    );
  }
}