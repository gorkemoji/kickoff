import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/widget/base_header_widget.dart';
import 'package:kickoff/app/feature/leagues/presentation/cubit/leagues_cubit.dart';
import 'package:kickoff/app/feature/leagues/presentation/widget/league_card_widget.dart';
import 'package:kickoff/app/feature/matches/presentation/widget/match_list_shimmer_widget.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/extension/l10n_extension.dart';
import 'package:kickoff/core/widget/base_error_widget.dart';
import 'package:kickoff/core/widget/base_not_found_widget.dart';
import 'package:material_ui/material_ui.dart';

class LeaguesBody extends StatelessWidget {
  const LeaguesBody({super.key});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      color: AppColors.accent,
      onRefresh: () => context.read<LeaguesCubit>().loadLeagues(forceRefresh: true),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BaseHeaderWidget(
            title: context.locale.explore,
            subtitle: context.locale.leaguesTitle,
          ),
          AppSpacing.md.vertical,
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 120),
              child: BlocBuilder<LeaguesCubit, LeaguesState>(
                builder: (context, state) {
                  return switch (state) {
                    LeaguesLoading() => const MatchListShimmerWidget(),
                    LeaguesError(:final message) => BaseErrorWidget(
                        error: message,
                        color: AppColors.textPrimary,
                      ),
                    LeaguesLoaded(:final leagues) => leagues.isEmpty
                        ? const BaseNotFoundWidget()
                        : Column(
                            children: leagues.map((g) => LeagueCardWidget(group: g)).toList(),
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
  }
}
