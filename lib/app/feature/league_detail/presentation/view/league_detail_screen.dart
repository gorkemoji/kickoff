// ignore_for_file: implementation_imports
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/di/service_locator.dart';
import 'package:kickoff/app/feature/league_detail/presentation/cubit/league_detail_cubit.dart';
import 'package:kickoff/app/feature/league_detail/presentation/widget/league_fixtures_tab_widget.dart';
import 'package:kickoff/app/feature/league_detail/presentation/widget/league_info_tab_widget.dart';
import 'package:kickoff/app/feature/league_detail/presentation/widget/standings_tab_widget.dart';
import 'package:kickoff/app/feature/match_detail/presentation/widget/match_detail_shimmer_widget.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_group.dart';
import 'package:kickoff/core/constant/app_colors.dart';
import 'package:kickoff/core/constant/app_typography.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:kickoff/core/widget/base_app_bar.dart';
import 'package:kickoff/core/widget/base_circle_button.dart';
import 'package:kickoff/core/widget/base_error_widget.dart';
import 'package:kickoff/core/widget/base_header_widget.dart';
import 'package:kickoff/core/widget/base_network_image.dart';
import 'package:kickoff/core/widget/base_scaffold.dart';
import 'package:liquid_glass_easy/src/widgets/components/liquid_glass_segmented.dart';
import 'package:material_ui/material_ui.dart';

class LeagueDetailScreen extends StatelessWidget {
  final MatchGroup group;

  const LeagueDetailScreen({super.key, required this.group});

  @override
  Widget build(BuildContext context) {
    final String fullBadgeUrl = group.badgeUrl != null && group.badgeUrl!.trim().isNotEmpty
        ? (group.badgeUrl!.trim().startsWith('http')
            ? group.badgeUrl!.trim()
            : 'https://storage.livescore.com/images/competition/high/${group.badgeUrl!.trim()}')
        : '';

    return BlocProvider(
      create: (context) => sl<LeagueDetailCubit>()
        ..loadLeagueDetail(
          compId: group.stageId,
          ccd: group.countryCode,
          scd: group.stageCode,
        ),
      child: Builder(
        builder: (context) {
          return BaseScaffold(backgroundColor: AppColors.bgDark, withSafeArea: true,
            appBar: BaseAppBar(backgroundColor: Colors.transparent,
              leading: BaseCircleButton(bgColor: AppColors.darkGrey, onTap: () => Navigator.pop(context),
                icon: Icons.arrow_back_ios_new_outlined, iconColor: AppColors.textPrimary,
              ).paddingOnly(left: 16),
            ),
            body: Column(crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(child: BaseHeaderWidget(title: group.leagueName)),
                    if (fullBadgeUrl.isNotEmpty) ...[
                      BaseNetworkImage(fullBadgeUrl, width: 44, height: 44, fit: BoxFit.contain),
                    ],
                  ],
                ),
                BlocBuilder<LeagueDetailCubit, LeagueDetailState>(
                  builder: (context, state) {
                    final selectedIndex = state is LeagueDetailLoaded ? state.selectedTabIndex : 0;

                    return SizedBox(width: double.infinity,
                      child: LiquidGlassSegmented(segments: const ['Puan Durumu', 'Maçlar', 'Lig Bilgisi'], selectedIndex: selectedIndex,
                        onChanged: (index) => context.read<LeagueDetailCubit>().changeTab(index),
                        width: double.infinity, height: 48,
                        pillStyle: const LiquidGlassSegmentedPillStyle(glass: true, animated: true, duration: Duration(milliseconds: 280)),
                        labelStyle: const LiquidGlassSegmentedLabelStyle(selectedColor: Colors.white, unselectedColor: AppColors.textPrimary,),
                        segmentBuilder: (context, index, selected, color) {
                          final title = const ['Puan Durumu', 'Maçlar', 'Lig Bilgisi'][index];
                          return Text(title,
                            style: AppTypography.s12W400.copyWith(color: selected ? Colors.white: AppColors.textPrimary),
                          );
                        },
                      ),
                    );
                  },
                ),
                Expanded(
                  child: BlocBuilder<LeagueDetailCubit, LeagueDetailState>(
                    builder: (context, state) {
                      return switch (state) {
                        LeagueDetailLoading() => const MatchDetailShimmerWidget(),
                        LeagueDetailError(:final message) => BaseErrorWidget(error: message, color: AppColors.textPrimary,),
                        LeagueDetailLoaded(:final standings, :final selectedTabIndex) => switch (selectedTabIndex) {
                            1 => LeagueFixturesTabWidget(matches: group.matches, leagueName: group.leagueName),
                            2 => LeagueInfoTabWidget(group: group),
                            _ => StandingsTabWidget(standings: standings),
                          },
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