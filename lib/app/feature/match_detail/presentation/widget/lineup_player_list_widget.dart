import 'package:kickoff/app/feature/match_detail/presentation/widget/lineup_player_row_widget.dart';
import 'package:kickoff/app/feature/matches/domain/entity/player_item.dart';
import 'package:material_ui/material_ui.dart';

class LineupPlayerListWidget extends StatelessWidget {
  final List<PlayerItem> homePlayers;
  final List<PlayerItem> awayPlayers;

  const LineupPlayerListWidget({super.key, required this.homePlayers, required this.awayPlayers});

  @override
  Widget build(BuildContext context) {
    final maxLen = homePlayers.length > awayPlayers.length ? homePlayers.length : awayPlayers.length;

    return Column(
      children: List.generate(maxLen, (index) {
        final hPlayer = index < homePlayers.length ? homePlayers[index] : null;
        final aPlayer = index < awayPlayers.length ? awayPlayers[index] : null;

        return LineupPlayerRowWidget(homePlayer: hPlayer, awayPlayer: aPlayer);
      }),
    );
  }
}