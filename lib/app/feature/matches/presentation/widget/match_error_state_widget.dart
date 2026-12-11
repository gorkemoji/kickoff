import 'package:kickoff/app/feature/matches/presentation/widget/match_refresh_container.dart';
import 'package:kickoff/core/constant/app_ratios.dart';
import 'package:kickoff/core/util/media_query_util.dart';
import 'package:kickoff/core/widget/base_error_widget.dart';
import 'package:material_ui/material_ui.dart';

class MatchErrorStateWidget extends StatelessWidget {
  final String errorMessage;
  final Future<void> Function() onRefresh;

  const MatchErrorStateWidget({
    super.key,
    required this.errorMessage,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    return MatchRefreshContainer(
      onRefresh: onRefresh,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          SizedBox(
            height: MediaQueryUtil.getDeviceHeight(context) * AppRatios.mdSm.value,
            child: BaseErrorWidget(
              error: errorMessage,
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }
}
