import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/app/feature/match_detail/presentation/widget/lineup_player_list_widget.dart';
import 'package:kickoff/app/feature/matches/domain/entity/lineup_item.dart';
import 'package:kickoff/core/extension/l10n_extension.dart';
import 'package:kickoff/core/widget/base_not_found_widget.dart';
import 'package:material_ui/material_ui.dart';

class LineupsTabWidget extends StatelessWidget {
  final LineupItem lineups;

  const LineupsTabWidget({super.key, required this.lineups});

  @override
  Widget build(BuildContext context) {
    if (lineups.homeStarting11.isEmpty && lineups.awayStarting11.isEmpty) return const BaseNotFoundWidget();

    return SingleChildScrollView(padding: const .all(16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(context.locale.lineupStarting11, style: AppTypography.s16W600.copyWith(color: AppColors.accent)),
          const SizedBox(height: 10),
          LineupPlayerListWidget(homePlayers: lineups.homeStarting11, awayPlayers: lineups.awayStarting11),
          const SizedBox(height: 24),
          Text(context.locale.lineupSubstitutes, style: AppTypography.s16W600.copyWith(color: AppColors.accent)),
          const SizedBox(height: 10),
          LineupPlayerListWidget(homePlayers: lineups.homeSubstitutes, awayPlayers: lineups.awaySubstitutes),
          if (lineups.homeCoach != null || lineups.awayCoach != null) ...[
            const SizedBox(height: 24),
            Text(context.locale.lineupCoach, style: AppTypography.s16W600.copyWith(color: AppColors.accent)),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(child: Text(lineups.homeCoach ?? '-', style: AppTypography.s14W400)),
                Expanded(child: Text(lineups.awayCoach ?? '-', textAlign: TextAlign.end, style: AppTypography.s14W400)),
              ],
            ),
          ],
        ],
      ),
    );
  }
}