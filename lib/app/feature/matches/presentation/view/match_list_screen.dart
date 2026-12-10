import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/di/service_locator.dart';
import 'package:kickoff/app/common/widget/base_circle_button.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_filter.dart';
import 'package:kickoff/app/feature/matches/presentation/cubit/match_cubit.dart';
import 'package:kickoff/app/feature/matches/presentation/mixin/match_list_mixin.dart';
import 'package:kickoff/app/feature/matches/presentation/widget/date_strip_widget.dart';
import 'package:kickoff/app/feature/matches/presentation/widget/filter_segment_widget.dart';
import 'package:kickoff/app/feature/matches/presentation/widget/league_match_section_widget.dart';
import 'package:kickoff/app/feature/matches/presentation/widget/match_empty_state_widget.dart';
import 'package:kickoff/app/feature/matches/presentation/widget/match_error_state_widget.dart';
import 'package:kickoff/app/feature/matches/presentation/widget/match_list_shimmer_widget.dart';
import 'package:kickoff/app/feature/matches/presentation/widget/match_refresh_container.dart';
import 'package:kickoff/core/constant/app_assets.dart';
import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/core/exception/l10n_extension.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:kickoff/core/util/snack_bar_util.dart';
import 'package:kickoff/core/widget/base_app_bar.dart';
import 'package:kickoff/app/common/widget/base_header_widget.dart';
import 'package:kickoff/core/widget/base_scaffold.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class MatchListScreen extends StatefulWidget {
  const MatchListScreen({super.key});

  @override
  State<MatchListScreen> createState() => _MatchListScreenState();
}

class _MatchListScreenState extends State<MatchListScreen> with WidgetsBindingObserver, MatchListMixin<MatchListScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (context) => sl<MatchCubit>()..fetchMatches(),
      child: Builder(
        builder: (context) {
          matchCubit = context.read<MatchCubit>();

          return BaseScaffold(withSafeArea: true, withSafeAreaBottom: false,
            extendBody: true,
            appBar: BaseAppBar(
              leading: Image.asset(AppAssets.appIcon, fit: BoxFit.contain).paddingOnly(left: 16),
              actions: [
                BaseCircleButton(
                  onTap: () {},
                  bgColor: AppColors.darkGrey,
                  icon: PhosphorIcons.magnifyingGlassBold,
                  iconColor: AppColors.textPrimary,
                )
              ],
              actionsRightPadding: 20,
            ),
            backgroundColor: AppColors.bgDark,
            body: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BaseHeaderWidget(title: context.locale.explore,
                  subtitle: context.locale.matches
                ),
                FilterSegmentWidget(onFilterChanged: (filter) => onSelectFilter(context, filter)),
                BlocSelector<MatchCubit, MatchState, bool>(
                  selector: (state) => state is MatchLoaded && state.filter == MatchFilter.live,
                  builder: (context, isLive) {
                    if (isLive) return const SizedBox.shrink();
                    return DateStripWidget(onDateSelected: (date) => onSelectDate(context, date));
                  },
                ),
                Expanded(
                  child: BlocListener<MatchCubit, MatchState>(
                    listener: (context, state) {
                      if (state is MatchLoaded && state.errorMessage != null) SnackBarUtil.showError(context, state.errorMessage!);
                    },
                    child: BlocBuilder<MatchCubit, MatchState>(
                      builder: (context, state) {
                        return switch (state) {
                          MatchLoading() => const MatchListShimmerWidget(),
                          MatchError(:final message) => MatchErrorStateWidget(errorMessage: message, onRefresh: () => onRefresh(context)),
                          MatchLoaded(:final groups, :final filter) => groups.isEmpty
                              ? MatchEmptyStateWidget(filter: filter, onRefresh: () => onRefresh(context))
                              : MatchRefreshContainer(
                                  onRefresh: () => onRefresh(context),
                                  child: ListView.builder(
                                    physics: const AlwaysScrollableScrollPhysics(),
                                    padding: const EdgeInsets.only(bottom: 100),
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
            ),
          );
        },
      ),
    );
  }
}