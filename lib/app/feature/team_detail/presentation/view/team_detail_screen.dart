import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/widget/base_circle_button.dart';
import 'package:kickoff/app/di/service_locator.dart';
import 'package:kickoff/app/feature/matches/presentation/widget/match_list_shimmer_widget.dart';
import 'package:kickoff/app/feature/team_detail/presentation/cubit/team_detail_cubit.dart';
import 'package:kickoff/app/feature/team_detail/presentation/widget/team_detail_header_widget.dart';
import 'package:kickoff/app/feature/team_detail/presentation/widget/team_detail_tab_segment.dart';
import 'package:kickoff/app/feature/team_detail/presentation/widget/team_form_widget.dart';
import 'package:kickoff/app/feature/team_detail/presentation/widget/team_matches_list_widget.dart';
import 'package:kickoff/core/exception/l10n_extension.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:kickoff/core/util/snack_bar_util.dart';
import 'package:kickoff/core/widget/base_app_bar.dart';
import 'package:kickoff/core/widget/base_error_widget.dart';
import 'package:kickoff/core/widget/base_scaffold.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class TeamDetailScreen extends StatelessWidget {
  final String teamId;
  final String teamName;
  final String? teamLogo;

  const TeamDetailScreen({super.key, required this.teamId, required this.teamName,
    this.teamLogo,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<TeamDetailCubit>()..loadTeamDetail(teamId),
      child: Builder(
        builder: (context) {
          return BlocBuilder<TeamDetailCubit, TeamDetailState>(
            builder: (context, state) {
              final isFavorite = state is TeamDetailLoaded ? state.isFavorite : false;

              return BaseScaffold(
                backgroundColor: AppColors.bgDark,
                withSafeArea: true,
                appBar: BaseAppBar(
                  backgroundColor: Colors.transparent,
                  leading: BaseCircleButton(
                    bgColor: AppColors.darkGrey,
                    onTap: () => Navigator.pop(context),
                    icon: Icons.arrow_back_ios_new_outlined,
                    iconColor: AppColors.textPrimary,
                  ).paddingOnly(left: 16),
                  actions: [
                    BaseCircleButton(
                      bgColor: isFavorite ? Colors.red.shade900.withValues(alpha: 0.5) : AppColors.darkGrey,
                      onTap: () async {
                        final cubit = context.read<TeamDetailCubit>();
                        final newFav = await cubit.toggleFavorite();
                        if (context.mounted) {
                          if (newFav) {
                            SnackBarUtil.showSuccess(context, context.locale.teamAddedFavorites(teamName));
                          } else {
                            SnackBarUtil.showSuccess(context, context.locale.teamRemovedFavorites(teamName));
                          }
                        }
                      },
                      icon: isFavorite ? PhosphorIcons.heartFill : PhosphorIcons.heartBold,
                      iconColor: isFavorite ? Colors.red : AppColors.textPrimary,
                      size: 40,
                    ),
                  ],
                  actionsRightPadding: 16,
                ),
                body: switch (state) {
                  TeamDetailLoading() => const MatchListShimmerWidget(),
                  TeamDetailError(:final message) => BaseErrorWidget(
                      error: message,
                      color: AppColors.textPrimary,
                    ),
                  TeamDetailLoaded(:final teamDetail, :final selectedTabIndex) => Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TeamDetailHeaderWidget(teamName: teamDetail.name, country: teamDetail.country, logoUrl: teamDetail.logoUrl),
                        const SizedBox(height: 8),
                        TeamFormWidget(formList: teamDetail.last5Form),
                        const SizedBox(height: 16),
                        const TeamDetailTabSegment(),
                        const SizedBox(height: 12),
                        Expanded(
                          child: TeamMatchesListWidget(
                            matches: selectedTabIndex == 0 ? teamDetail.pastMatches : teamDetail.upcomingMatches,
                            leagueName: teamDetail.country.isNotEmpty ? teamDetail.country : 'LEAGUE',
                          ),
                        ),
                      ],
                    ),
                  _ => const SizedBox.shrink(),
                },
              );
            },
          );
        },
      ),
    );
  }
}
