import 'package:kickoff/app/common/widget/base_header_widget.dart';
import 'package:kickoff/app/feature/dashboard/presentation/widget/dashboard_league_section.dart';
import 'package:kickoff/app/feature/dashboard/presentation/widget/dashboard_popular_leagues.dart';
import 'package:kickoff/app/feature/dashboard/presentation/widget/dashboard_news_section.dart';
import 'package:kickoff/core/constant/app_sizes.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/extension/l10n_extension.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:material_ui/material_ui.dart';

class DashboardBody extends StatelessWidget {
  const DashboardBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        BaseHeaderWidget(
          title: context.locale.explore,
          subtitle: context.locale.home
        ).paddingSymmetric(horizontal: AppSpacing.xl.value),
        AppSpacing.md.vertical,
        Expanded(
          child: SingleChildScrollView(
            padding: .only(bottom: AppSizes.displayMaximum.value),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                DashboardNewsSection(),
                AppSpacing.md.vertical,
                DashboardPopularLeagues(),
                AppSpacing.md.vertical,
                DashboardLeagueSection()
              ],
            ).paddingSymmetric(horizontal: AppSpacing.xl.value),
          )
        )
      ],
    );
  }
}