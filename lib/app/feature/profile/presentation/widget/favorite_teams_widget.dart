import 'package:kickoff/app/feature/team_detail/presentation/view/team_detail_screen.dart';
import 'package:kickoff/core/constant/app_colors.dart';
import 'package:kickoff/core/constant/app_typography.dart';
import 'package:kickoff/core/util/navigator_util.dart';
import 'package:kickoff/core/widget/base_network_image.dart';
import 'package:kickoff/core/widget/base_not_found_widget.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class FavoriteTeamsWidget extends StatelessWidget {
  final List<Map<String, dynamic>> favoriteTeams;

  const FavoriteTeamsWidget({super.key, required this.favoriteTeams});

  @override
  Widget build(BuildContext context) {
    if (favoriteTeams.isEmpty) {
      return Container(width: double.infinity, padding: const .all(20),
        decoration: BoxDecoration(color: AppColors.darkGrey, borderRadius: .circular(16)),
        child: BaseNotFoundWidget()
      );
    }

    return SizedBox(
      height: 100,
      child: ListView.builder(
        itemCount: favoriteTeams.length,
        itemBuilder: (context, index) {
          final team = favoriteTeams[index];
          final teamName = team['teamName']?.toString() ?? 'Team';
          final teamId = team['teamId']?.toString() ?? '189';
          final teamLogo = team['teamLogo']?.toString();

          final logoUrl = teamLogo != null && teamLogo.isNotEmpty
              ? (teamLogo.startsWith('http')
                  ? teamLogo
                  : 'https://lsm-static-prod.livescore.com/high/$teamLogo')
              : '';

          return InkWell(borderRadius: .circular(16),
            onTap: () => NavigatorUtil.push(context,
              TeamDetailScreen(teamId: teamId, teamName: teamName, teamLogo: teamLogo),
            ),
            child: Container(width: double.infinity, margin: const .only(right: 12), padding: const .all(12),
              decoration: BoxDecoration(color: AppColors.darkGrey, borderRadius: .circular(16)),
              child: Row(mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  if (logoUrl.isNotEmpty) ...[
                    BaseNetworkImage(logoUrl, width: 48, height: 48, fit: BoxFit.contain,
                      errorWidget: const Icon(PhosphorIcons.soccerBallBold, color: AppColors.accent, size: 28),
                    ),
                    const SizedBox(height: 6),
                  ],
                  Text(teamName, style: AppTypography.fS18W600, maxLines: 1,
                    overflow: TextOverflow.ellipsis, textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}