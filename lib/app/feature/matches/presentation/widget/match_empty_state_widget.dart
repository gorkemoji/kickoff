import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_filter.dart';
import 'package:kickoff/app/feature/matches/presentation/widget/match_refresh_container.dart';
import 'package:kickoff/core/constant/app_ratios.dart';
import 'package:kickoff/core/util/media_query_util.dart';
import 'package:material_ui/material_ui.dart';

class MatchEmptyStateWidget extends StatelessWidget {
  final MatchFilter filter;
  final RefreshCallback onRefresh;

  const MatchEmptyStateWidget({super.key, required this.filter, required this.onRefresh});

  @override
  Widget build(BuildContext context) {
    final String message;
    switch (filter) {
      case MatchFilter.live:
        message = 'No live matches in progress right now.';
        break;
      case MatchFilter.finished:
        message = 'No finished matches for this date.';
        break;
      case MatchFilter.all:
        message = 'No matches scheduled for this date.';
        break;
    }

    return MatchRefreshContainer(
      onRefresh: onRefresh,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          SizedBox(
            height: MediaQueryUtil.getDeviceHeight(context) * AppRatios.mdSm.value,
            child: Center(
              child: Text(message, textAlign: TextAlign.center, style: AppTypography.s14W400),
            ),
          ),
        ],
      ),
    );
  }
}
