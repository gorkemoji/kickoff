import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/di/service_locator.dart';
import 'package:kickoff/app/feature/auth/reset_password/presentation/cubit/reset_password_cubit.dart';
import 'package:kickoff/app/feature/auth/reset_password/presentation/widget/reset_password_body.dart';
import 'package:kickoff/core/exception/l10n_extension.dart';
import 'package:kickoff/core/util/snack_bar_util.dart';
import 'package:kickoff/core/widget/base_app_bar.dart';
import 'package:kickoff/core/widget/base_scaffold.dart';
import 'package:material_ui/material_ui.dart';
import 'package:kickoff/app/feature/auth/presentation/mixin/map_mixin.dart';

class ResetPasswordView extends StatelessWidget with MapMixin {
  const ResetPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<ResetPasswordCubit>(),
      child: BaseScaffold(backgroundColor: AppColors.bgDark, withSafeArea: true,
        appBar: const BaseAppBar(iconColor: AppColors.accent),
        body: BlocListener<ResetPasswordCubit, ResetPasswordState>(
          listener: (context, state) {
            switch (state) {
              case ResetPasswordSuccess():
                SnackBarUtil.showSuccess(context, context.locale.passwordResetSent);
              case ResetPasswordError(:final errorCode):
                SnackBarUtil.showError(context, mapCodeToMessage(context, errorCode));
            }
          },
          child: const ResetPasswordBody(),
        ),
      ),
    );
  }
}