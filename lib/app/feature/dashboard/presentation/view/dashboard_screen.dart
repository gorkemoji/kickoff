import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/di/service_locator.dart';
import 'package:kickoff/app/feature/dashboard/presentation/cubit/dashboard_cubit.dart';
import 'package:kickoff/app/feature/dashboard/presentation/widget/dashboard_league_chip_widget.dart';
import 'package:kickoff/app/feature/dashboard/presentation/widget/dashboard_news_shimmer_widget.dart';
import 'package:kickoff/app/feature/dashboard/presentation/widget/dashboard_news_widget.dart';
import 'package:kickoff/app/feature/dashboard/presentation/widget/dashboard_stacked_match_card_widget.dart';
import 'package:kickoff/app/feature/league_detail/presentation/view/league_detail_screen.dart';
import 'package:kickoff/app/feature/matches/presentation/widget/match_list_shimmer_widget.dart';
import 'package:kickoff/app/feature/notification/presentation/view/notification_screen.dart';
import 'package:kickoff/core/constant/app_assets.dart';
import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:kickoff/core/util/navigator_util.dart';
import 'package:kickoff/core/widget/base_app_bar.dart';
import 'package:kickoff/app/common/widget/base_circle_button.dart';
import 'package:kickoff/app/common/widget/base_header_widget.dart';
import 'package:kickoff/core/widget/base_scaffold.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (context) => sl<DashboardCubit>()..loadDashboard(),
      child: Builder(
        builder: (context) {
          return BaseScaffold(
            withSafeArea: false,
            withSafeAreaBottom: false,
            appBar: BaseAppBar(
              backgroundColor: Colors.transparent,
              leadingWidth: 72,
              leading: Image.asset(
                AppAssets.appIcon,
                fit: BoxFit.contain,
                height: 100,
              ).paddingOnly(left: 16),
              actions: [
                BaseCircleButton(bgColor: AppColors.darkGrey, icon: PhosphorIcons.bellBold,
                  onTap: () => NavigatorUtil.push(context, const NotificationScreen()),
                  iconColor: AppColors.textPrimary, size: 40,
                ),
              ],
              actionsRightPadding: 20,
            ),
            backgroundColor: AppColors.bgDark,
            body: SingleChildScrollView(padding: const .only(bottom: 100),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const BaseHeaderWidget(title: 'HOME').paddingSymmetric(horizontal: 16),
                  const SizedBox(height: 16),
                  BlocBuilder<DashboardCubit, DashboardState>(
                    builder: (context, state) {
                      if (state is DashboardLoading) return const DashboardNewsShimmerWidget();
                      if (state is DashboardLoaded && state.newsList.isNotEmpty) return DashboardNewsWidget(newsList: state.newsList);
                      return const SizedBox.shrink();
                    },
                  ),
                  const SizedBox(height: 20),
                  Text('Popular Leagues', style: AppTypography.s16W600.copyWith(color: AppColors.accent)).paddingSymmetric(horizontal: 16),
                  const SizedBox(height: 10),
                  BlocBuilder<DashboardCubit, DashboardState>(
                    builder: (context, state) {
                      if (state is DashboardLoaded) {
                        return DashboardLeagueChipWidget(groups: state.leagueGroups, selectedIndex: state.selectedLeagueIndex,
                          onSelected: (index) => context.read<DashboardCubit>().selectLeague(index),
                        );
                      }
                      return const SizedBox.shrink();
                    },
                  ),
                  const SizedBox(height: 12),

                  BlocBuilder<DashboardCubit, DashboardState>(
                    builder: (context, state) {
                      if (state is DashboardLoading) return const MatchListShimmerWidget();
                      if (state is DashboardLoaded && state.selectedGroup != null) {
                        final group = state.selectedGroup!;
                        final priorityMatch = state.priorityMatch;

                        if (priorityMatch == null) return const SizedBox.shrink();

                        return Column(crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(group.leagueName, style: AppTypography.s16W600, overflow: TextOverflow.ellipsis),
                                ),
                                const SizedBox(width: 12),
                                InkWell(onTap: () => NavigatorUtil.push(context, LeagueDetailScreen(group: group)),
                                  child: Text('See All ➔', style: AppTypography.s12W400.copyWith(color: AppColors.accent)),
                                ),
                              ],
                            ).paddingSymmetric(horizontal: 16, vertical: 4),
                            DashboardStackedMatchCardWidget(match: priorityMatch, leagueName: group.leagueName),
                          ],
                        );
                      }
                      return const SizedBox.shrink();
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}