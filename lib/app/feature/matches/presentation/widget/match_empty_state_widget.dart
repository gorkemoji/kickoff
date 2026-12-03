import 'package:kickoff/app/feature/matches/domain/entity/match_filter.dart';
import 'package:kickoff/app/feature/matches/presentation/widget/match_refresh_container.dart';
import 'package:material_ui/material_ui.dart';

class MatchEmptyStateWidget extends StatelessWidget {
  final MatchFilter filter;
  final RefreshCallback onRefresh;

  const MatchEmptyStateWidget({
    super.key,
    required this.filter,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    final message = filter == MatchFilter.live
        ? 'No live matches in progress right now.'
        : 'No matches scheduled for this date.';

    return MatchRefreshContainer(
      onRefresh: onRefresh,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.4,
            child: Center(
              child: Text(
                message,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white60, fontSize: 14),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
