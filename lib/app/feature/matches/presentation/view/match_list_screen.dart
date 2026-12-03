import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/di/service_locator.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_filter.dart';
import 'package:kickoff/app/feature/matches/presentation/cubit/match_cubit.dart';
import 'package:kickoff/app/feature/matches/presentation/mixin/match_list_mixin.dart';
import 'package:kickoff/app/feature/matches/presentation/widget/date_strip_widget.dart';
import 'package:kickoff/app/feature/matches/presentation/widget/filter_segment_widget.dart';
import 'package:kickoff/app/feature/matches/presentation/widget/league_match_section_widget.dart';
import 'package:kickoff/app/feature/matches/presentation/widget/match_empty_state_widget.dart';
import 'package:kickoff/app/feature/matches/presentation/widget/match_error_state_widget.dart';
import 'package:kickoff/app/feature/matches/presentation/widget/match_refresh_container.dart';
import 'package:kickoff/core/constant/app_colors.dart';
import 'package:kickoff/core/widget/base_app_bar.dart';
import 'package:kickoff/core/widget/base_scaffold.dart';
import 'package:material_ui/material_ui.dart';

class MatchListScreen extends StatefulWidget {
  const MatchListScreen({super.key});

  @override
  State<MatchListScreen> createState() => _MatchListScreenState();
}

class _MatchListScreenState extends State<MatchListScreen> with MatchListMixin {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<MatchCubit>()..fetchMatches(),
      child: Builder(
        builder: (context) {
          return BaseScaffold(withSafeArea: true, withSafeAreaBottom: false,
            backgroundColor: AppColors.bgDark,
            body: Column(
              children: [
                FilterSegmentWidget(onFilterChanged: (filter) => onSelectFilter(context, filter)),
                BlocSelector<MatchCubit, MatchState, bool>(
                  selector: (state) => state is MatchLoaded && state.filter == MatchFilter.live,
                  builder: (context, isLive) {
                    if (isLive) return const SizedBox.shrink();
                    return DateStripWidget(onDateSelected: (date) => onSelectDate(context, date));
                  },
                ),
                Expanded(
                  child: BlocBuilder<MatchCubit, MatchState>(
                    builder: (context, state) {
                      return switch (state) {
                        MatchLoading() => const Center(child: CircularProgressIndicator(color: AppColors.accent)),
                        MatchError(:final message) => MatchErrorStateWidget(errorMessage: message, onRefresh: () => onRefresh(context)),
                        MatchLoaded(:final groups, :final filter) => groups.isEmpty
                            ? MatchEmptyStateWidget(filter: filter, onRefresh: () => onRefresh(context))
                            : MatchRefreshContainer(
                                onRefresh: () => onRefresh(context),
                                child: ListView.builder(
                                  physics: const AlwaysScrollableScrollPhysics(),
                                  padding: const EdgeInsets.only(bottom: 24),
                                  itemCount: groups.length,
                                  itemBuilder: (context, index) {
                                    return LeagueMatchSectionWidget(group: groups[index]);
                                  },
                                ),
                              ),
                        _ => const SizedBox.shrink(),
                      };
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}