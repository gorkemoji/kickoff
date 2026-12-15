import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/common/widget/base_header_widget.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_filter.dart';
import 'package:kickoff/app/feature/matches/presentation/cubit/match_cubit.dart';
import 'package:kickoff/app/feature/matches/presentation/widget/date_strip_widget.dart';
import 'package:kickoff/app/feature/matches/presentation/widget/filter_segment_widget.dart';
import 'package:kickoff/app/feature/matches/presentation/widget/league_match_section_widget.dart';
import 'package:kickoff/app/feature/matches/presentation/widget/match_empty_state_widget.dart';
import 'package:kickoff/app/feature/matches/presentation/widget/match_error_state_widget.dart';
import 'package:kickoff/app/feature/matches/presentation/widget/match_list_shimmer_widget.dart';
import 'package:kickoff/app/feature/matches/presentation/widget/match_refresh_container.dart';
import 'package:kickoff/core/constant/app_ratios.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/extension/l10n_extension.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:kickoff/core/util/media_query_util.dart';
import 'package:kickoff/core/util/snack_bar_util.dart';
import 'package:liquid_glass_easy/liquid_glass_easy.dart';
import 'package:material_ui/material_ui.dart';

class MatchListBody extends StatelessWidget {
  const MatchListBody({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<MatchCubit>();
    final double deviceHeight = MediaQueryUtil.getDeviceHeight(context);

    return Stack(
      children: [
        Positioned.fill(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BaseHeaderWidget(
                title: context.locale.explore,
                subtitle: context.locale.matches,
              ),
              FilterSegmentWidget(
                onFilterChanged: (filter) => cubit.setFilter(filter),
              ),
              BlocSelector<MatchCubit, MatchState, bool>(
                selector: (state) => state is MatchLoaded && state.filter == MatchFilter.live,
                builder: (context, isLive) {
                  if (isLive) return const SizedBox.shrink();
                  return DateStripWidget(
                    onDateSelected: (date) => cubit.fetchMatches(date: date),
                  );
                },
              ),
              Expanded(
                child: BlocListener<MatchCubit, MatchState>(
                  listener: (context, state) {
                    if (state is MatchLoaded && state.errorMessage != null) {
                      SnackBarUtil.showError(context, state.errorMessage!);
                    }
                  },
                  child: BlocBuilder<MatchCubit, MatchState>(
                    builder: (context, state) {
                      return switch (state) {
                        MatchLoading() => const MatchListShimmerWidget(),
                        MatchError(:final message) => MatchErrorStateWidget(
                            errorMessage: message,
                            onRefresh: () => cubit.refresh(),
                          ),
                        MatchLoaded(:final groups, :final filter) => groups.isEmpty
                            ? MatchEmptyStateWidget(
                                filter: filter,
                                onRefresh: () => cubit.refresh(),
                              )
                            : MatchRefreshContainer(
                                onRefresh: () => cubit.refresh(),
                                child: ListView.builder(
                                  physics: const AlwaysScrollableScrollPhysics(),
                                  padding: const EdgeInsets.only(bottom: 120),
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
              ),
            ],
          ).paddingSymmetric(horizontal: AppSpacing.xl.value),
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: IgnorePointer(
            child: LiquidGlassScrollEdge(
              edge: LiquidGlassEdge.bottom,
              height: deviceHeight * AppRatios.xs.value,
            ),
          ),
        ),
      ],
    );
  }
}
