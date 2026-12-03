import 'package:kickoff/app/feature/matches/domain/entity/match_item.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_status.dart';
import 'package:kickoff/core/constant/app_colors.dart';
import 'package:kickoff/core/constant/app_typography.dart';
import 'package:material_ui/material_ui.dart';

class MatchScoreContainer extends StatelessWidget {
  final MatchItem match;

  const MatchScoreContainer({super.key, required this.match});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const .symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(color: match.isLive ? Colors.red : AppColors.accent,
        borderRadius: .circular(8),
      ),
      child: Column(
        children: [
          Text(
            match.status == MatchStatus.upcoming
                ? match.statusDescription
                : '${match.homeScore ?? 0} - ${match.awayScore ?? 0}',
            style: AppTypography.s14W400.copyWith(color: AppColors.textSecondary),
          ),
          if (match.isLive) ...[
            const SizedBox(height: 2),
            Text(match.statusDescription, style: AppTypography.s12W400.copyWith(color: AppColors.textSecondary)),
          ],
        ],
      ),
    );
  }
}