import 'package:kickoff/app/feature/match_detail/presentation/view/match_detail_screen.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_item.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_status.dart';
import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/app/common/constant/app_urls.dart';
import 'package:kickoff/core/extension/date_extension.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:kickoff/core/util/navigator_util.dart';
import 'package:kickoff/core/widget/base_network_image.dart';
import 'package:material_ui/material_ui.dart';

class DashboardMatchCardWidget extends StatelessWidget {
  final MatchItem match;
  final String leagueName;

  const DashboardMatchCardWidget({super.key, required this.match, required this.leagueName});

  @override
  Widget build(BuildContext context) {
    final String homeLogo = AppUrls.teamLogoHigh(match.homeTeam.logoPath);
    final String awayLogo = AppUrls.teamLogoHigh(match.awayTeam.logoPath);

    return InkWell(borderRadius: .circular(24),
      onTap: () => NavigatorUtil.push(context, MatchDetailScreen(match: match, leagueName: leagueName)),
      child: Container(margin: const .symmetric(vertical: 10, horizontal: 16),
        decoration: BoxDecoration(color: AppColors.accent, borderRadius: BorderRadius.circular(24)),
        child: Column(
          children: [
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: const BoxDecoration(color: Colors.black26, shape: BoxShape.circle),
                        child: BaseNetworkImage(
                          homeLogo,
                          width: 48,
                          height: 48,
                          fit: BoxFit.contain,
                          errorWidget: Center(
                            child: Text(match.homeTeam.name.isNotEmpty ? match.homeTeam.name[0].toUpperCase() : 'Home',
                              style: AppTypography.fS18W600.copyWith(color: AppColors.textSecondary),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(match.homeTeam.name.toUpperCase(), textAlign: TextAlign.center,
                        style: AppTypography.fS18W600.copyWith(color: AppColors.textSecondary),
                        maxLines: 2, overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                Text('VS', style: AppTypography.fS18W600.copyWith(color: AppColors.textSecondary)),
                Expanded(
                  child: Column(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: const BoxDecoration(color: Colors.black26, shape: BoxShape.circle),
                        child: BaseNetworkImage(
                          awayLogo,
                          width: 48,
                          height: 48,
                          fit: BoxFit.contain,
                          errorWidget: Center(
                            child: Text(
                              match.awayTeam.name.isNotEmpty ? match.awayTeam.name[0].toUpperCase() : 'Away',
                              style: AppTypography.fS18W600.copyWith(color: Colors.black),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        match.awayTeam.name.toUpperCase(),
                        textAlign: TextAlign.center,
                        style: AppTypography.fS18W600.copyWith(color: AppColors.textSecondary),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ).paddingOnly(left: 16, top: 20, right: 16, bottom: 16),
            Container(
              padding: const.symmetric(horizontal: 16, vertical: 14),
              decoration: const BoxDecoration(color: Colors.white,
                borderRadius: .vertical(bottom: .circular(24), top: .circular(20)),
              ),
              child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(padding: const .symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(color: AppColors.lightGrey, borderRadius: .circular(12)),
                    child: Text(leagueName.toUpperCase(), style: AppTypography.fS12W600.copyWith(color: AppColors.textSecondary)),
                  ),
                  Text(
                    match.status == MatchStatus.upcoming
                        ? (match.startTime != null ? match.startTime!.toFormattedTime() : match.statusDescription)
                        : '${match.homeScore ?? 0}:${match.awayScore ?? 0}',
                    style: AppTypography.fS18W600.copyWith(fontSize: 26, color: AppColors.textSecondary),
                  ),
                  Container(
                    padding: const .symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(color: AppColors.lightGrey, borderRadius: .circular(12)),
                    child: Text(match.startTime != null ? match.startTime!.toFormattedShortDate() : match.statusDescription,
                      style: AppTypography.fS12W600.copyWith(color: AppColors.textSecondary),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}