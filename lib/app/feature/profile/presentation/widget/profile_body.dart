import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/app/common/widget/base_header_widget.dart';
import 'package:kickoff/app/feature/profile/presentation/cubit/profile_cubit.dart';
import 'package:kickoff/app/feature/profile/presentation/widget/favorite_matches_widget.dart';
import 'package:kickoff/app/feature/profile/presentation/widget/favorite_teams_widget.dart';
import 'package:kickoff/app/feature/profile/presentation/widget/profile_header_widget.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/extension/l10n_extension.dart';
import 'package:material_ui/material_ui.dart';

class ProfileBody extends StatelessWidget {
  const ProfileBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (context, state) {
        final email = state is ProfileLoaded ? state.email : '';
        final favoriteTeams = state is ProfileLoaded ? state.favoriteTeams : <Map<String, dynamic>>[];
        final favoriteMatches = state is ProfileLoaded ? state.favoriteMatches : <Map<String, dynamic>>[];

        return SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 100),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BaseHeaderWidget(subtitle: context.locale.profile, title: ''),
              AppSpacing.lg.vertical,
              ProfileHeaderWidget(email: email),
              AppSpacing.xl.vertical,
              Text(
                context.locale.favoriteTeams,
                style: AppTypography.s16W600.copyWith(color: AppColors.accent),
              ),
              AppSpacing.md.vertical,
              FavoriteTeamsWidget(favoriteTeams: favoriteTeams),
              if (favoriteMatches.isNotEmpty) ...[
                AppSpacing.xl.vertical,
                Text(
                  context.locale.favoriteMatches,
                  style: AppTypography.s16W600.copyWith(color: AppColors.accent),
                ),
                AppSpacing.md.vertical,
                FavoriteMatchesWidget(favoriteMatches: favoriteMatches),
              ],
            ],
          ),
        );
      },
    );
  }
}
