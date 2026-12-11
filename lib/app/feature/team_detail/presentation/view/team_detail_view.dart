import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/widget/base_circle_button.dart';
import 'package:kickoff/app/di/service_locator.dart';
import 'package:kickoff/app/feature/team_detail/presentation/cubit/team_detail_cubit.dart';
import 'package:kickoff/app/feature/team_detail/presentation/widget/team_detail_body.dart';
import 'package:kickoff/core/constant/app_sizes.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/exception/l10n_extension.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:kickoff/core/util/snack_bar_util.dart';
import 'package:kickoff/core/widget/base_app_bar.dart';
import 'package:kickoff/core/widget/base_scaffold.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class TeamDetailView extends StatelessWidget {
  final String teamId;
  final String teamName;
  final String? teamLogo;

  const TeamDetailView({
    super.key,
    required this.teamId,
    required this.teamName,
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
                  ).paddingOnly(left: AppSpacing.lg.value),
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
                      size: AppSizes.displaySmall.value,
                    ),
                  ],
                  actionsRightPadding: AppSpacing.lg.value,
                ),
                body: const TeamDetailBody(),
              );
            },
          );
        },
      ),
    );
  }
}
