import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/di/service_locator.dart';
import 'package:kickoff/app/feature/auth/presentation/cubit/auth_cubit.dart';
import 'package:kickoff/app/common/widget/base_circle_button.dart';
import 'package:kickoff/app/common/widget/language_switch_widget.dart';
import 'package:kickoff/app/feature/profile/presentation/cubit/profile_cubit.dart';
import 'package:kickoff/app/feature/profile/presentation/widget/favorite_teams_widget.dart';
import 'package:kickoff/app/feature/profile/presentation/widget/profile_header_widget.dart';
import 'package:kickoff/core/constant/app_assets.dart';
import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/core/exception/l10n_extension.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:kickoff/core/service/favorite_service.dart';
import 'package:kickoff/core/util/dialog_util.dart';
import 'package:kickoff/core/widget/base_app_bar.dart';
import 'package:kickoff/app/common/widget/base_header_widget.dart';
import 'package:kickoff/core/widget/base_scaffold.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProfileCubit(sl<FavoriteService>()),
      child: Builder(
        builder: (context) {
          return BaseScaffold(
            withSafeArea: true,
            appBar: BaseAppBar(
              backgroundColor: Colors.transparent,
              leadingWidth: 72,
              leading: Image.asset(AppAssets.appIcon, fit: BoxFit.contain).paddingOnly(left: 16),
              actions: [
                const LanguageSwitchWidget(),
                const SizedBox(width: 8),
                BaseCircleButton(
                  bgColor: AppColors.darkGrey,
                  icon: PhosphorIcons.trash,
                  onTap: () => DialogUtil.showDeleteAccountDialog(
                    context,
                    onConfirm: () => context.read<AuthCubit>().deleteAccount(),
                  ),
                  iconColor: Colors.red,
                  size: 40,
                ),
                const SizedBox(width: 8),
                BaseCircleButton(
                  bgColor: AppColors.darkGrey,
                  icon: PhosphorIcons.signOutBold,
                  onTap: () => context.read<AuthCubit>().logout(),
                  iconColor: Colors.red,
                  size: 40,
                ),
              ],
              actionsRightPadding: 20,
            ),
            backgroundColor: AppColors.bgDark,
            body: BlocBuilder<ProfileCubit, ProfileState>(
              builder: (context, state) {
                final email = state is ProfileLoaded ? state.email : '';
                final favoriteTeams = state is ProfileLoaded ? state.favoriteTeams : <Map<String, dynamic>>[];

                return SingleChildScrollView(
                  padding: const EdgeInsets.only(bottom: 120),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      BaseHeaderWidget(subtitle: context.locale.profile, title: '',).paddingSymmetric(horizontal: 16),
                      const SizedBox(height: 16),
                      ProfileHeaderWidget(email: email).paddingSymmetric(horizontal: 16),
                      const SizedBox(height: 24),
                      Text(
                        'Favorite Teams',
                        style: AppTypography.s16W600.copyWith(color: AppColors.accent),
                      ).paddingSymmetric(horizontal: 16),
                      const SizedBox(height: 12),
                      FavoriteTeamsWidget(favoriteTeams: favoriteTeams).paddingSymmetric(horizontal: 16),
                    ],
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
