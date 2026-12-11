import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/feature/matches/presentation/widget/match_list_shimmer_widget.dart';
import 'package:kickoff/app/feature/team_detail/presentation/cubit/team_detail_cubit.dart';
import 'package:kickoff/app/feature/team_detail/presentation/widget/team_detail_header_widget.dart';
import 'package:kickoff/app/feature/team_detail/presentation/widget/team_detail_tab_segment.dart';
import 'package:kickoff/app/feature/team_detail/presentation/widget/team_form_widget.dart';
import 'package:kickoff/app/feature/team_detail/presentation/widget/team_matches_list_widget.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/widget/base_error_widget.dart';
import 'package:material_ui/material_ui.dart';

class TeamDetailBody extends StatelessWidget {
  const TeamDetailBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TeamDetailCubit, TeamDetailState>(
      builder: (context, state) {
        return switch (state) {
          TeamDetailLoading() => const MatchListShimmerWidget(),
          TeamDetailError(:final message) => BaseErrorWidget(
              error: message,
              color: AppColors.textPrimary,
            ),
          TeamDetailLoaded(:final teamDetail, :final selectedTabIndex) => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TeamDetailHeaderWidget(
                  teamName: teamDetail.name,
                  country: teamDetail.country,
                  logoUrl: teamDetail.logoUrl,
                ),
                AppSpacing.sm.vertical,
                TeamFormWidget(formList: teamDetail.last5Form),
                AppSpacing.lg.vertical,
                const TeamDetailTabSegment(),
                AppSpacing.md.vertical,
                Expanded(
                  child: TeamMatchesListWidget(
                    matches: selectedTabIndex == 0 ? teamDetail.pastMatches : teamDetail.upcomingMatches,
                    leagueName: teamDetail.country.isNotEmpty ? teamDetail.country : 'LEAGUE',
                  ),
                ),
              ],
            ),
          _ => const SizedBox.shrink(),
        };
      },
    );
  }
}
