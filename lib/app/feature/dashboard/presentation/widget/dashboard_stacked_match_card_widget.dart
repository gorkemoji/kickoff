import 'package:kickoff/app/feature/dashboard/presentation/widget/dashboard_match_card_widget.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_item.dart';
import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:material_ui/material_ui.dart';

class DashboardStackedMatchCardWidget extends StatelessWidget {
  final MatchItem match;
  final String leagueName;

  const DashboardStackedMatchCardWidget({super.key, required this.match, required this.leagueName});

  @override
  Widget build(BuildContext context) {
    return Stack(alignment: Alignment.topCenter,
      children: [
        Container(margin: const .only(top: 0, left: 48, right: 48), height: 140,
          decoration: BoxDecoration(color: AppColors.accent.withValues(alpha: 0.3), borderRadius: .circular(24)),
        ),
        Container(margin: const .only(top: 8, left: 32, right: 32), height: 140,
          decoration: BoxDecoration(color: AppColors.accent.withValues(alpha: 0.5), borderRadius: .circular(24)),
        ),
        DashboardMatchCardWidget(match: match, leagueName: leagueName).paddingOnly(top: 8),
      ],
    ).paddingSymmetric(horizontal: 16);
  }
}