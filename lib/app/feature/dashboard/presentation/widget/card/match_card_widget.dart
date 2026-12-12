import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/app/common/constant/app_urls.dart';
import 'package:kickoff/app/common/widget/team_badge_placeholder.dart';
import 'package:kickoff/app/feature/dashboard/presentation/widget/card/card_details_row.dart';
import 'package:kickoff/app/feature/dashboard/presentation/widget/card/card_teams_row.dart';
import 'package:kickoff/app/feature/match_detail/presentation/view/match_detail_view.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_item.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_status.dart';
import 'package:kickoff/core/constant/app_border_radius.dart';
import 'package:kickoff/core/constant/app_sizes.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/extension/date_extension.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:kickoff/core/util/navigator_util.dart';
import 'package:kickoff/core/widget/base_network_image.dart';
import 'package:material_ui/material_ui.dart';

class MatchCardWidget extends StatelessWidget {
  final MatchItem match;

  const MatchCardWidget({super.key, required this.match});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: AppBorderRadius.extraLarge.radius,
      onTap: () => NavigatorUtil.push(context,
        MatchDetailView(
          match: match,
          leagueName: match.leagueName!
        )
      ),
      child: Container(
        width: .infinity,
        margin: .all(AppSpacing.md.value),
        decoration: BoxDecoration(
          color: AppColors.accent,
          borderRadius: AppBorderRadius.extraLarge.radius
        ),
        child: Column(
          children: [
            CardTeamsRow(match: match),
            Container(
              padding: .symmetric(
                vertical: AppSpacing.sm.value,
                horizontal: AppSpacing.md.value
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: .vertical(
                  bottom: AppBorderRadius.extraLarge.circularRadius,
                  top: AppBorderRadius.large.circularRadius
                ),
              ),
              child: CardDetailsRow(match: match)
            ),
          ],
        ),
      ),
    );
  }
}