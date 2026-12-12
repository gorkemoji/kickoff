import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/feature/dashboard/presentation/cubit/dashboard_cubit.dart';
import 'package:kickoff/app/feature/dashboard/presentation/widget/card/stacked_card_widget.dart';
import 'package:kickoff/app/feature/dashboard/presentation/widget/dashboard_league_name_row.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_group.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_item.dart';
import 'package:kickoff/app/feature/matches/presentation/widget/match_list_shimmer_widget.dart';
import 'package:material_ui/material_ui.dart';

class DashboardLeagueSection extends StatelessWidget {
  const DashboardLeagueSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        BlocSelector<DashboardCubit, DashboardState, ({bool isLoading, MatchGroup? group, MatchItem? priorityMatch})>(
          selector: (state) => (
            isLoading: state is DashboardLoading,
            group: state is DashboardLoaded ? state.selectedGroup : null,
            priorityMatch: state is DashboardLoaded ? state.priorityMatch : null,
          ),
          builder: (context, matchData) {
            if (matchData.isLoading) return const MatchListShimmerWidget();
            if (matchData.group != null && matchData.priorityMatch != null) {
              final group = matchData.group!;
              final priorityMatch = matchData.priorityMatch!;

              return Column(
                crossAxisAlignment: .start,
                children: [
                  DashboardLeagueNameRow(group: group),
                  StackedCardWidget(match: priorityMatch),
                ],
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ],
    );
  }
}