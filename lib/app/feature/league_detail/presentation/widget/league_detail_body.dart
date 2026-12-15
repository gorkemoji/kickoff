import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/feature/league_detail/presentation/cubit/league_detail_cubit.dart';
import 'package:kickoff/app/feature/league_detail/presentation/widget/league_detail_header_widget.dart';
import 'package:kickoff/app/feature/league_detail/presentation/widget/league_detail_segmented_widget.dart';
import 'package:kickoff/app/feature/league_detail/presentation/widget/league_fixtures_tab_widget.dart';
import 'package:kickoff/app/feature/league_detail/presentation/widget/standings_tab_widget.dart';
import 'package:kickoff/app/feature/match_detail/presentation/widget/match_detail_shimmer_widget.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_group.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/widget/base_error_widget.dart';
import 'package:material_ui/material_ui.dart';

class LeagueDetailBody extends StatelessWidget {
  final MatchGroup group;

  const LeagueDetailBody({super.key, required this.group});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LeagueDetailHeaderWidget(group: group),
        AppSpacing.sm.vertical,
        const LeagueDetailSegmentedWidget(),
        AppSpacing.sm.vertical,
        Expanded(
          child: BlocBuilder<LeagueDetailCubit, LeagueDetailState>(
            builder: (context, state) {
              return switch (state) {
                LeagueDetailLoading() => const MatchDetailShimmerWidget(),
                LeagueDetailError(:final message) => BaseErrorWidget(
                    error: message,
                    color: AppColors.textPrimary,
                  ),
                LeagueDetailLoaded(:final standings, :final selectedTabIndex) => switch (selectedTabIndex) {
                    1 => LeagueFixturesTabWidget(matches: group.matches, leagueName: group.leagueName),
                    _ => StandingsTabWidget(standings: standings),
                  },
                _ => const SizedBox.shrink(),
              };
            },
          ),
        ),
      ],
    );
  }
}