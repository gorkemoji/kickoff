import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/feature/dashboard/presentation/widget/card/card_details_row.dart';
import 'package:kickoff/app/feature/dashboard/presentation/widget/card/card_teams_row.dart';
import 'package:kickoff/app/feature/match_detail/presentation/view/match_detail_view.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_item.dart';
import 'package:kickoff/core/constant/app_border_radius.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/util/navigator_util.dart';
import 'package:material_ui/material_ui.dart';

class MatchCardWidget extends StatelessWidget {
  final MatchItem match;

  const MatchCardWidget({super.key, required this.match});

  @override
  Widget build(BuildContext context) {
    final effectiveLeagueName = match.leagueName ?? 'LEAGUE';

    return GestureDetector(
      onTap: () => NavigatorUtil.push(
        context,
        MatchDetailView(
          match: match,
          leagueName: effectiveLeagueName,
        ),
      ),
      child: Container(
        width: double.infinity,
        margin: EdgeInsets.all(AppSpacing.md.value),
        decoration: BoxDecoration(
          color: AppColors.accent,
          borderRadius: AppBorderRadius.extraLarge.radius,
        ),
        child: Column(
          children: [
            CardTeamsRow(match: match),
            Container(
              padding: EdgeInsets.symmetric(
                vertical: AppSpacing.sm.value,
                horizontal: AppSpacing.md.value,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(
                  bottom: AppBorderRadius.extraLarge.circularRadius,
                  top: AppBorderRadius.large.circularRadius,
                ),
              ),
              child: CardDetailsRow(match: match),
            ),
          ],
        ),
      ),
    );
  }
}
