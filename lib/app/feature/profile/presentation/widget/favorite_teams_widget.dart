import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/app/common/constant/app_urls.dart';
import 'package:kickoff/app/feature/team_detail/presentation/view/team_detail_screen.dart';
import 'package:kickoff/core/constant/app_border_radius.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/exception/l10n_extension.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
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
      return Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.darkGrey,
          borderRadius: AppBorderRadius.extraLarge.radius,
        ),
        child: const BaseNotFoundWidget(),
      ).paddingAll(AppSpacing.xl.value);
    }

    return Column(
      children: List.generate(favoriteTeams.length, (index) {
        final team = favoriteTeams[index];
        final teamName = team['teamName']?.toString() ?? 'Team';
        final teamId = team['teamId']?.toString() ?? '189';
        final teamLogo = team['teamLogo']?.toString();

        final logoUrl = AppUrls.teamLogoHigh(teamLogo);

        return Container(
          margin: EdgeInsets.only(bottom: AppSpacing.sm.value),
          child: InkWell(
            borderRadius: AppBorderRadius.extraLarge.radius,
            onTap: () => NavigatorUtil.push(
              context,
              TeamDetailScreen(teamId: teamId, teamName: teamName, teamLogo: teamLogo),
            ),
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.darkGrey,
                borderRadius: AppBorderRadius.extraLarge.radius,
                border: Border.all(color: Colors.white12, width: 1),
              ),
              child: Row(
                children: [
                  if (logoUrl.isNotEmpty) ...[
                    BaseNetworkImage(
                      logoUrl,
                      width: 36,
                      height: 36,
                      fit: BoxFit.contain,
                      errorWidget: const Icon(PhosphorIcons.soccerBallBold, color: AppColors.accent, size: 28),
                    ),
                    AppSpacing.md.horizontal,
                  ],
                  Expanded(
                    child: Text(teamName, style: AppTypography.s16W600, maxLines: 1, overflow: TextOverflow.ellipsis),
                  ),
                  const Icon(Icons.arrow_forward_ios_rounded, color: Colors.white38, size: 16),
                ],
              ).paddingSymmetric(
                horizontal: AppSpacing.lg.value,
                vertical: AppSpacing.md.value,
              ),
            ),
          ),
        );
      }),
    );
  }
}
