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

    return Column(
      children: List.generate(favoriteTeams.length, (index) {
        final team = favoriteTeams[index];
        final teamName = team['teamName']?.toString() ?? 'Team';
        final teamId = team['teamId']?.toString() ?? '189';
        final teamLogo = team['teamLogo']?.toString();

        final logoUrl = teamLogo != null && teamLogo.isNotEmpty
            ? (teamLogo.startsWith('http')
                ? teamLogo
                : 'https://lsm-static-prod.livescore.com/high/$teamLogo')
            : '';

        return Container(margin: const .only(bottom: 8),
          child: InkWell(borderRadius: .circular(16),
            onTap: () => NavigatorUtil.push(context, TeamDetailScreen(teamId: teamId, teamName: teamName, teamLogo: teamLogo)),
            child: Container(width: double.infinity,
              padding: const .symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(color: AppColors.darkGrey, borderRadius: .circular(16), border: .all(color: Colors.white12, width: 1)),
              child: Row(
                children: [
                  if (logoUrl.isNotEmpty) ...[
                    BaseNetworkImage(logoUrl, width: 36, height: 36, fit: BoxFit.contain,
                      errorWidget: const Icon(PhosphorIcons.soccerBallBold, color: AppColors.accent, size: 28),
                    ),
                    const SizedBox(width: 12),
                  ],
                  Expanded(
                    child: Text(teamName, style: AppTypography.s16W600, maxLines: 1, overflow: TextOverflow.ellipsis),
                  ),
                  const Icon(Icons.arrow_forward_ios_rounded, color: Colors.white38, size: 16),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }
}