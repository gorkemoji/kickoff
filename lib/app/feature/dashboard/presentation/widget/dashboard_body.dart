import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/app/common/widget/base_header_widget.dart';
import 'package:kickoff/app/feature/dashboard/domain/entity/news_item.dart';
import 'package:kickoff/app/feature/dashboard/presentation/cubit/dashboard_cubit.dart';
import 'package:kickoff/app/feature/dashboard/presentation/widget/dashboard_league_chip_widget.dart';
import 'package:kickoff/app/feature/dashboard/presentation/widget/dashboard_news_shimmer_widget.dart';
import 'package:kickoff/app/feature/dashboard/presentation/widget/dashboard_news_widget.dart';
import 'package:kickoff/app/feature/dashboard/presentation/widget/dashboard_stacked_match_card_widget.dart';
import 'package:kickoff/app/feature/league_detail/presentation/view/league_detail_screen.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_group.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_item.dart';
import 'package:kickoff/app/feature/matches/presentation/widget/match_list_shimmer_widget.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/exception/l10n_extension.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:kickoff/core/util/navigator_util.dart';
import 'package:material_ui/material_ui.dart';

class DashboardBody extends StatelessWidget {
  const DashboardBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: .start,
      children: [
        BaseHeaderWidget(title: context.locale.explore, subtitle: context.locale.home,
        ).paddingSymmetric(horizontal: AppSpacing.xl.value),
        AppSpacing.md.vertical,
        Text(context.locale.latestNews,
          style: AppTypography.s16W600.copyWith(color: AppColors.accent),
        ).paddingSymmetric(horizontal: AppSpacing.xl.value),
        AppSpacing.md.vertical,

        BlocSelector<DashboardCubit, DashboardState, ({bool isLoading, List<NewsItem> newsList})>(
          selector: (state) => (isLoading: state is DashboardLoading,
            newsList: state is DashboardLoaded ? state.newsList : const [],
          ),
          builder: (context, newsData) {
            if (newsData.isLoading) return const DashboardNewsShimmerWidget();
            if (newsData.newsList.isNotEmpty) return DashboardNewsWidget(newsList: newsData.newsList);
            return const SizedBox.shrink();
          },
        ),
        AppSpacing.md.vertical,
        Text(context.locale.popularLeagues,
          style: AppTypography.s16W600.copyWith(color: AppColors.accent),
        ).paddingSymmetric(horizontal: AppSpacing.xl.value),
        AppSpacing.sm.vertical,

        BlocSelector<DashboardCubit, DashboardState, ({List<MatchGroup> groups, int selectedIndex})>(
          selector: (state) => (groups: state is DashboardLoaded ? state.leagueGroups : const [],
            selectedIndex: state is DashboardLoaded ? state.selectedLeagueIndex : 0,
          ),
          builder: (context, chipsData) {
            if (chipsData.groups.isEmpty) return const SizedBox.shrink();
            return DashboardLeagueChipWidget(groups: chipsData.groups,
              selectedIndex: chipsData.selectedIndex,
              onSelected: (index) => context.read<DashboardCubit>().selectLeague(index),
            );
          },
        ),
        AppSpacing.md.vertical,

        BlocSelector<DashboardCubit, DashboardState, ({bool isLoading, MatchGroup? group, MatchItem? priorityMatch})>(
          selector: (state) => (isLoading: state is DashboardLoading,
            group: state is DashboardLoaded ? state.selectedGroup : null,
            priorityMatch: state is DashboardLoaded ? state.priorityMatch : null,
          ),
          builder: (context, matchData) {
            if (matchData.isLoading) return const MatchListShimmerWidget();
            if (matchData.group != null && matchData.priorityMatch != null) {
              final group = matchData.group!;
              final priorityMatch = matchData.priorityMatch!;

              return Column(crossAxisAlignment: .start,
                children: [
                  Row(mainAxisAlignment: .spaceBetween,
                    children: [
                      Expanded(child: Text(group.leagueName, style: AppTypography.s16W600, overflow: TextOverflow.ellipsis)),
                      AppSpacing.md.vertical,
                      InkWell(onTap: () => NavigatorUtil.push(context, LeagueDetailScreen(group: group)),
                        child: Text(context.locale.seeAll, style: AppTypography.s12W400.copyWith(color: AppColors.accent)),
                      ),
                    ],
                  ).paddingSymmetric(horizontal: AppSpacing.xl.value, vertical: AppSpacing.xs.value),
                  DashboardStackedMatchCardWidget(match: priorityMatch, leagueName: group.leagueName),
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