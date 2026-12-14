import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/feature/search/presentation/cubit/search_cubit.dart';
import 'package:kickoff/app/feature/search/presentation/widget/recent_searches_widget.dart';
import 'package:kickoff/app/feature/search/presentation/widget/search_group_section_widget.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/widget/base_error_widget.dart';
import 'package:kickoff/core/widget/base_not_found_widget.dart';
import 'package:material_ui/material_ui.dart';

class SearchResultContentWidget extends StatelessWidget {
  const SearchResultContentWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SearchCubit>();

    return BlocBuilder<SearchCubit, SearchState>(
      builder: (context, state) {
        return switch (state) {
          SearchInitial(:final recentSearches) => RecentSearchesWidget(
              recentSearches: recentSearches,
              onSelect: (q) => cubit.search(q),
              onClear: () => cubit.clearRecentSearches(),
            ),
          SearchLoading() => const Center(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 40),
                child: CircularProgressIndicator(color: AppColors.accent),
              ),
            ),
          SearchError(:final message) => BaseErrorWidget(error: message, color: Colors.redAccent),
          SearchLoaded(:final result, :final recentSearches) => result.isEmpty
              ? Column(
                  children: [
                    const BaseNotFoundWidget(),
                    AppSpacing.lg.vertical,
                    RecentSearchesWidget(
                      recentSearches: recentSearches,
                      onSelect: (q) => cubit.search(q),
                      onClear: () => cubit.clearRecentSearches(),
                    ),
                  ],
                )
              : SearchGroupSectionWidget(
                  teams: result.teams,
                  leagues: result.leagues,
                  players: result.players,
                ),
          _ => const SizedBox.shrink(),
        };
      },
    );
  }
}
