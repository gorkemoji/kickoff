import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/app/feature/dashboard/domain/entity/news_item.dart';
import 'package:kickoff/app/feature/dashboard/presentation/cubit/dashboard_cubit.dart';
import 'package:kickoff/app/feature/dashboard/presentation/widget/dashboard_news_shimmer_widget.dart';
import 'package:kickoff/app/feature/dashboard/presentation/widget/dashboard_news_widget.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/exception/l10n_extension.dart';
import 'package:material_ui/material_ui.dart';

class DashboardNewsSection extends StatelessWidget {
  const DashboardNewsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        Text(
          context.locale.latestNews,
          style: AppTypography.s16W600.copyWith(color: AppColors.accent),
        ),
        AppSpacing.md.vertical,

        BlocSelector<DashboardCubit, DashboardState, ({bool isLoading, List<NewsItem> newsList})>(
          selector: (state) => (
            isLoading: state is DashboardLoading,
            newsList: state is DashboardLoaded ? state.newsList : const [],
          ),
          builder: (context, newsData) {
            if (newsData.isLoading) return const DashboardNewsShimmerWidget();
            if (newsData.newsList.isNotEmpty) return DashboardNewsWidget(newsList: newsData.newsList);
            return const SizedBox.shrink();
          },
        ),
      ],
    );
  }
}