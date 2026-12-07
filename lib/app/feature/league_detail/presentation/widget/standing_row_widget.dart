import 'package:kickoff/app/feature/league_detail/domain/entity/standing_item.dart';
import 'package:kickoff/app/feature/team_detail/presentation/view/team_detail_screen.dart';
import 'package:kickoff/core/constant/app_colors.dart';
import 'package:kickoff/core/constant/app_typography.dart';
import 'package:kickoff/core/util/navigator_util.dart';
import 'package:kickoff/core/widget/base_network_image.dart';
import 'package:material_ui/material_ui.dart';

class StandingRowWidget extends StatelessWidget {
  final StandingItem item;

  const StandingRowWidget({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final isTop3 = item.rank <= 3;
    final logoUrl = item.teamLogo != null && item.teamLogo!.isNotEmpty
        ? 'https://lsm-static-prod.livescore.com/medium/${item.teamLogo}'
        : '';

    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: () => NavigatorUtil.push(
        context,
        TeamDetailScreen(
          teamId: '189', // Default Galatasaray ID or item team ID
          teamName: item.teamName,
          teamLogo: item.teamLogo,
        ),
      ),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        decoration: BoxDecoration(
          color: isTop3 ? AppColors.accent.withValues(alpha: 0.12) : AppColors.darkGrey.withValues(alpha: 0.6),
          borderRadius: BorderRadius.circular(8),
          border: isTop3 ? Border.all(color: AppColors.accent.withValues(alpha: 0.3), width: 1) : null,
        ),
        child: Row(
          children: [
            SizedBox(
              width: 30,
              child: Text(
                '${item.rank}',
                style: AppTypography.s12W400.copyWith(color: isTop3 ? AppColors.accent : Colors.white),
              ),
            ),
            Expanded(
              child: Row(
                children: [
                  if (logoUrl.isNotEmpty) ...[
                    BaseNetworkImage(
                      logoUrl,
                      width: 22,
                      height: 22,
                      fit: BoxFit.contain,
                      errorWidget: const SizedBox.shrink(),
                    ),
                    const SizedBox(width: 8),
                  ],
                  Expanded(
                    child: Text(
                      item.teamName,
                      style: AppTypography.s14W400.copyWith(color: Colors.white, fontWeight: isTop3 ? FontWeight.bold : FontWeight.normal),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              width: 30,
              child: Text('${item.played}', textAlign: TextAlign.center, style: AppTypography.s12W400),
            ),
            SizedBox(
              width: 30,
              child: Text('${item.win}', textAlign: TextAlign.center, style: AppTypography.s12W400),
            ),
            SizedBox(
              width: 30,
              child: Text('${item.draw}', textAlign: TextAlign.center, style: AppTypography.s12W400),
            ),
            SizedBox(
              width: 30,
              child: Text('${item.loss}', textAlign: TextAlign.center, style: AppTypography.s12W400),
            ),
            SizedBox(
              width: 35,
              child: Text(
                '${item.goalDifference > 0 ? '+' : ''}${item.goalDifference}',
                textAlign: TextAlign.center,
                style: AppTypography.s12W400,
              ),
            ),
            SizedBox(
              width: 35,
              child: Text(
                '${item.points}',
                textAlign: TextAlign.center,
                style: AppTypography.s14W400.copyWith(fontWeight: FontWeight.bold, color: isTop3 ? AppColors.accent : Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
