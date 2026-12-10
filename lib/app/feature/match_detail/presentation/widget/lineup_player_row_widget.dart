import 'package:kickoff/app/feature/matches/domain/entity/player_item.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:material_ui/material_ui.dart';

class LineupPlayerRowWidget extends StatelessWidget {
  final PlayerItem? homePlayer;
  final PlayerItem? awayPlayer;

  const LineupPlayerRowWidget({super.key, this.homePlayer, this.awayPlayer});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(homePlayer != null ? '${homePlayer!.number ?? ''} ${homePlayer!.name}' : '-',
            style: AppTypography.s12W400, overflow: TextOverflow.ellipsis,
          ),
        ),
        Expanded(
          child: Text(awayPlayer != null ? '${awayPlayer!.name} ${awayPlayer!.number ?? ''}' : '-',
            textAlign: TextAlign.end, style: AppTypography.s12W400, overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    ).paddingSymmetric(vertical: 4);
  }
}