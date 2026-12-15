import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/app/common/constant/app_urls.dart';
import 'package:kickoff/app/feature/match_detail/presentation/view/match_detail_view.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_item.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_status.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_team.dart';
import 'package:kickoff/core/constant/app_border_radius.dart';
import 'package:kickoff/core/util/navigator_util.dart';
import 'package:kickoff/core/widget/base_network_image.dart';
import 'package:material_ui/material_ui.dart';

class FavoriteMatchesWidget extends StatelessWidget {
  final List<Map<String, dynamic>> favoriteMatches;

  const FavoriteMatchesWidget({super.key, required this.favoriteMatches});

  @override
  Widget build(BuildContext context) {
    if (favoriteMatches.isEmpty) return const SizedBox.shrink();

    return Column(
      children: List.generate(favoriteMatches.length, (index) {
        final item = favoriteMatches[index];
        final matchId = item['matchId']?.toString() ?? '';
        final homeName = item['homeTeamName']?.toString() ?? 'Home';
        final awayName = item['awayTeamName']?.toString() ?? 'Away';
        final homeLogo = item['homeLogo']?.toString();
        final awayLogo = item['awayLogo']?.toString();
        final homeScore = int.tryParse(item['homeScore']?.toString() ?? '0') ?? 0;
        final awayScore = int.tryParse(item['awayScore']?.toString() ?? '0') ?? 0;
        final statusStr = item['status']?.toString() ?? 'upcoming';
        final statusDesc = item['statusDescription']?.toString() ?? 'NS';
        final leagueName = item['leagueName']?.toString() ?? 'KICKOFF';
        final startTimeIso = item['startTimeIso']?.toString();

        DateTime? startTime;
        if (startTimeIso != null && startTimeIso.isNotEmpty) {
          startTime = DateTime.tryParse(startTimeIso);
        }

        final status = MatchStatus.values.firstWhere(
          (s) => s.name == statusStr,
          orElse: () => MatchStatus.upcoming,
        );

        final homeLogoUrl = AppUrls.teamLogoHigh(homeLogo);
        final awayLogoUrl = AppUrls.teamLogoHigh(awayLogo);

        final fullMatch = MatchItem(
          id: matchId,
          homeTeam: MatchTeam(id: '', name: homeName, logoPath: homeLogo),
          awayTeam: MatchTeam(id: '', name: awayName, logoPath: awayLogo),
          homeScore: homeScore,
          awayScore: awayScore,
          status: status,
          statusDescription: statusDesc,
          startTime: startTime,
          leagueName: leagueName,
        );

        return Container(
          margin: const EdgeInsets.symmetric(vertical: 4),
          child: InkWell(
            borderRadius: AppBorderRadius.medium.radius,
            onTap: () => NavigatorUtil.push(
              context,
              MatchDetailView(match: fullMatch, leagueName: leagueName),
            ),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: AppColors.darkGrey,
                borderRadius: AppBorderRadius.medium.radius,
              ),
              child: Row(
                children: [
                  if (homeLogoUrl.isNotEmpty)
                    BaseNetworkImage(homeLogoUrl, width: 26, height: 26, fit: BoxFit.contain, errorWidget: const SizedBox.shrink()),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Flexible(
                          child: Text(
                            homeName,
                            textAlign: TextAlign.end,
                            style: AppTypography.s14W400.copyWith(color: Colors.white),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: status == MatchStatus.live ? AppColors.accent : Colors.white10,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              status == MatchStatus.upcoming
                                  ? 'VS'
                                  : '$homeScore - $awayScore',
                              style: AppTypography.s12W400.copyWith(
                                color: status == MatchStatus.live ? AppColors.textSecondary : Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        Flexible(
                          child: Text(
                            awayName,
                            textAlign: TextAlign.start,
                            style: AppTypography.s14W400.copyWith(color: Colors.white),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  if (awayLogoUrl.isNotEmpty)
                    BaseNetworkImage(awayLogoUrl, width: 26, height: 26, fit: BoxFit.contain, errorWidget: const SizedBox.shrink()),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }
}
