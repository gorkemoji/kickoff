import 'package:kickoff/app/feature/matches/domain/entity/match_item.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_status.dart';
import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:material_ui/material_ui.dart';

class MatchHeaderScoreWidget extends StatelessWidget {
  final MatchItem match;

  const MatchHeaderScoreWidget({super.key, required this.match});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          match.status == MatchStatus.upcoming
              ? (match.startTime != null
                  ? '${match.startTime!.hour.toString().padLeft(2, '0')}:${match.startTime!.minute.toString().padLeft(2, '0')}'
                  : match.statusDescription)
              : '${match.homeScore ?? 0}:${match.awayScore ?? 0}',
          style: AppTypography.fS72W600,
        ),
        if (match.isLive) ...[
          const SizedBox(height: 2),
          Text(match.statusDescription, style: AppTypography.fS12W600.copyWith(color: AppColors.accent)),
        ],
      ],
    );
  }
}