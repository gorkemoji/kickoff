import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/app/common/widget/language_switch_widget.dart';
import 'package:kickoff/app/feature/auth/presentation/cubit/auth_cubit.dart';
import 'package:kickoff/app/feature/settings/presentation/view/kvkk_view.dart';
import 'package:kickoff/app/feature/settings/presentation/widget/settings_tile_widget.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/extension/l10n_extension.dart';
import 'package:kickoff/core/util/dialog_util.dart';
import 'package:kickoff/core/util/navigator_util.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class SettingsBody extends StatelessWidget {
  const SettingsBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Text(
            context.locale.settings.toUpperCase(),
            style: AppTypography.fS36W600.copyWith(color: Colors.white),
          ),
          AppSpacing.xl.vertical,
          SettingsTileWidget(
            icon: PhosphorIcons.translateBold,
            title: context.locale.language,
            trailing: const LanguageSwitchWidget(),
          ),
          AppSpacing.xl.vertical,
          Text(
            context.locale.legalAndPrivacy,
            style: AppTypography.s16W600.copyWith(color: AppColors.accent),
          ),
          AppSpacing.sm.vertical,
          SettingsTileWidget(
            icon: PhosphorIcons.shieldCheckBold,
            title: context.locale.privacyPolicy,
            subtitle: context.locale.touchToRead,
            onTap: () => NavigatorUtil.push(context, const KvkkView()),
          ),
          AppSpacing.xl.vertical,
          Text(
            context.locale.accountSettings,
            style: AppTypography.s16W600.copyWith(color: AppColors.accent),
          ),
          AppSpacing.sm.vertical,
          SettingsTileWidget(
            icon: PhosphorIcons.signOutBold,
            title: context.locale.signOut,
            iconColor: Colors.amber,
            titleColor: Colors.amber,
            onTap: () async {
              final nav = NavigatorUtil.navigatorKey.currentState;
              await context.read<AuthCubit>().logout();
              nav?.popUntil((route) => route.isFirst);
            },
          ),
          SettingsTileWidget(
            icon: PhosphorIcons.trashBold,
            title: context.locale.deleteAccount,
            iconColor: Colors.red,
            titleColor: Colors.red,
            onTap: () => DialogUtil.showDeleteAccountDialog(
              context,
              onConfirm: () async {
                final nav = NavigatorUtil.navigatorKey.currentState;
                await context.read<AuthCubit>().deleteAccount();
                nav?.popUntil((route) => route.isFirst);
              },
            ),
          ),
        ],
      ),
    );
  }
}