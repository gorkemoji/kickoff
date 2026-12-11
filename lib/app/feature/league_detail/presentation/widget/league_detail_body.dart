// ignore_for_file: implementation_imports
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/app/common/constant/app_urls.dart';
import 'package:kickoff/app/common/widget/base_header_widget.dart';
import 'package:kickoff/app/feature/league_detail/presentation/cubit/league_detail_cubit.dart';
import 'package:kickoff/app/feature/league_detail/presentation/widget/league_fixtures_tab_widget.dart';
import 'package:kickoff/app/feature/league_detail/presentation/widget/standings_tab_widget.dart';
import 'package:kickoff/app/feature/match_detail/presentation/widget/match_detail_shimmer_widget.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_group.dart';
import 'package:kickoff/core/exception/l10n_extension.dart';
import 'package:kickoff/core/widget/base_error_widget.dart';
import 'package:kickoff/core/widget/base_network_image.dart';
import 'package:liquid_glass_easy/src/widgets/components/liquid_glass_segmented.dart';
import 'package:material_ui/material_ui.dart';

class LeagueDetailBody extends StatelessWidget {
  final MatchGroup group;

  const LeagueDetailBody({super.key, required this.group});

  @override
  Widget build(BuildContext context) {
    final String fullBadgeUrl = AppUrls.competitionBadgeHigh(group.badgeUrl);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: BaseHeaderWidget(
                title: context.locale.explore,
                subtitle: group.leagueName,
              ),
            ),
            if (fullBadgeUrl.isNotEmpty) ...[
              BaseNetworkImage(fullBadgeUrl, width: 44, height: 44, fit: BoxFit.contain),
            ],
          ],
        ),
        BlocBuilder<LeagueDetailCubit, LeagueDetailState>(
          builder: (context, state) {
            final selectedIndex = state is LeagueDetailLoaded ? state.selectedTabIndex : 0;
            final segments = [context.locale.standings, context.locale.fixtures];

            return SizedBox(
              width: double.infinity,
              child: LiquidGlassSegmented(
                segments: segments,
                selectedIndex: selectedIndex,
                onChanged: (index) => context.read<LeagueDetailCubit>().changeTab(index),
                width: double.infinity,
                height: 48,
                pillStyle: const LiquidGlassSegmentedPillStyle(
                  glass: true,
                  animated: true,
                  duration: Duration(milliseconds: 280),
                ),
                labelStyle: const LiquidGlassSegmentedLabelStyle(
                  selectedColor: Colors.white,
                  unselectedColor: AppColors.textPrimary,
                ),
                segmentBuilder: (context, index, selected, color) {
                  final title = segments[index];
                  return Text(
                    title,
                    style: AppTypography.s12W400.copyWith(
                      color: selected ? Colors.white : AppColors.textPrimary,
                    ),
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
