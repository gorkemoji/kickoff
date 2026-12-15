import 'package:kickoff/app/feature/league_detail/presentation/widget/league_info_tile_widget.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_group.dart';
import 'package:kickoff/core/extension/l10n_extension.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class LeagueInfoTabWidget extends StatelessWidget {
  final MatchGroup group;

  const LeagueInfoTabWidget({super.key, required this.group});

  @override
  Widget build(BuildContext context) {
    final liveMatchesCount = group.matches.where((m) => m.isLive).length;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: .start,
        children: [
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.3,
            padding: const .only(top: 16),
            children: [
              LeagueInfoTileWidget(label: context.locale.league, value: group.leagueName, icon: PhosphorIcons.trophyBold),
              LeagueInfoTileWidget(label: context.locale.country, value: group.country, icon: PhosphorIcons.globeStandBold),
              LeagueInfoTileWidget(label: context.locale.totalMatches, value: '${group.matches.length}', icon: PhosphorIcons.soccerBallBold),
              LeagueInfoTileWidget(label: context.locale.liveMatches, value: '$liveMatchesCount', icon: PhosphorIcons.broadcastBold),
            ],
          ),
        ],
      ),
    );
  }
}