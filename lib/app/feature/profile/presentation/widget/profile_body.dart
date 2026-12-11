import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/app/common/widget/base_header_widget.dart';
import 'package:kickoff/app/feature/profile/presentation/cubit/profile_cubit.dart';
import 'package:kickoff/app/feature/profile/presentation/widget/favorite_teams_widget.dart';
import 'package:kickoff/app/feature/profile/presentation/widget/profile_header_widget.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/exception/l10n_extension.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:material_ui/material_ui.dart';

class ProfileBody extends StatelessWidget {
  const ProfileBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (context, state) {
        final email = state is ProfileLoaded ? state.email : '';
        final favoriteTeams = state is ProfileLoaded ? state.favoriteTeams : <Map<String, dynamic>>[];

        return SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 120),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BaseHeaderWidget(subtitle: context.locale.profile, title: '').paddingSymmetric(horizontal: AppSpacing.lg.value),
              AppSpacing.lg.vertical,
              ProfileHeaderWidget(email: email).paddingSymmetric(horizontal: AppSpacing.lg.value),
              AppSpacing.xl.vertical,
              Text(
                context.locale.favoriteTeams,
                style: AppTypography.s16W600.copyWith(color: AppColors.accent),
              ).paddingSymmetric(horizontal: AppSpacing.lg.value),
              AppSpacing.md.vertical,
              FavoriteTeamsWidget(favoriteTeams: favoriteTeams).paddingSymmetric(horizontal: AppSpacing.lg.value),
            ],
          ),
        );
      },
    );
  }
}
