import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/widget/base_circle_button.dart';
import 'package:kickoff/app/common/widget/language_switch_widget.dart';
import 'package:kickoff/app/di/service_locator.dart';
import 'package:kickoff/app/feature/auth/presentation/cubit/auth_cubit.dart';
import 'package:kickoff/app/feature/profile/presentation/cubit/profile_cubit.dart';
import 'package:kickoff/app/feature/profile/presentation/widget/profile_body.dart';
import 'package:kickoff/core/constant/app_assets.dart';
import 'package:kickoff/core/constant/app_sizes.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:kickoff/core/service/favorite_service.dart';
import 'package:kickoff/core/util/dialog_util.dart';
import 'package:kickoff/core/widget/base_app_bar.dart';
import 'package:kickoff/core/widget/base_scaffold.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProfileCubit(sl<FavoriteService>()),
      child: BaseScaffold(
        withSafeArea: true,
        appBar: BaseAppBar(
          backgroundColor: Colors.transparent,
          leadingWidth: AppSizes.displayMaximum.value,
          leading: Image.asset(AppAssets.appIcon, fit: BoxFit.contain).paddingOnly(left: AppSpacing.lg.value),
          actions: [
            const LanguageSwitchWidget(),
            AppSpacing.sm.horizontal,
            BaseCircleButton(
              bgColor: AppColors.darkGrey,
              icon: PhosphorIcons.trash,
              onTap: () => DialogUtil.showDeleteAccountDialog(
                context,
                onConfirm: () => context.read<AuthCubit>().deleteAccount(),
              ),
              iconColor: Colors.red,
              size: AppSizes.displaySmall.value,
            ),
            AppSpacing.sm.horizontal,
            BaseCircleButton(
              bgColor: AppColors.darkGrey,
              icon: PhosphorIcons.signOutBold,
              onTap: () => context.read<AuthCubit>().logout(),
              iconColor: Colors.red,
              size: AppSizes.displaySmall.value,
            ),
          ],
          actionsRightPadding: AppSpacing.xl.value,
        ),
        backgroundColor: AppColors.bgDark,
        body: const ProfileBody(),
      ),
    );
  }
}
