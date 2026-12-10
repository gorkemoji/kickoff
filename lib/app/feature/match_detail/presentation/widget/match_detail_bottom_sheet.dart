import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/feature/match_detail/presentation/cubit/match_detail_cubit.dart';
import 'package:kickoff/app/feature/match_detail/presentation/widget/incidents_tab_widget.dart';
import 'package:kickoff/app/feature/match_detail/presentation/widget/lineups_tab_widget.dart';
import 'package:kickoff/app/feature/match_detail/presentation/widget/match_detail_shimmer_widget.dart';
import 'package:kickoff/app/feature/match_detail/presentation/widget/match_detail_tab_segment.dart';
import 'package:kickoff/app/feature/match_detail/presentation/widget/statistics_tab_widget.dart';
import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/core/util/media_query_util.dart';
import 'package:kickoff/core/widget/base_error_widget.dart';
import 'package:material_ui/material_ui.dart';

class MatchDetailBottomSheet extends StatelessWidget {
  const MatchDetailBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(height: MediaQueryUtil.getDeviceHeight(context) * 0.70,
      child: Column(
        children: [
          const MatchDetailTabSegment(),
          const SizedBox(height: 16),
          Expanded(
            child: BlocBuilder<MatchDetailCubit, MatchDetailState>(
              builder: (context, state) {
                return switch (state) {
                  MatchDetailLoading() => const MatchDetailShimmerWidget(),
                  MatchDetailError(:final message) => BaseErrorWidget(error: message, color: AppColors.textPrimary),
                  MatchDetailLoaded(:final incidents, :final lineups, :final statistics, :final selectedTabIndex) => switch (selectedTabIndex) {
                      1 => LineupsTabWidget(lineups: lineups),
                      2 => StatisticsTabWidget(statistics: statistics),
                      _ => IncidentsTabWidget(incidents: incidents),
                    },
                  _ => const SizedBox.shrink(),
                };
              },
            ),
          ),
        ],
      ),
    );
  }
}