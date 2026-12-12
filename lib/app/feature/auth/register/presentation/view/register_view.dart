import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/di/service_locator.dart';
import 'package:kickoff/app/feature/auth/presentation/mixin/map_mixin.dart';
import 'package:kickoff/app/feature/auth/register/presentation/cubit/register_cubit.dart';
import 'package:kickoff/app/feature/auth/register/presentation/widget/register_body.dart';
import 'package:kickoff/core/exception/l10n_extension.dart';
import 'package:kickoff/core/util/snack_bar_util.dart';
import 'package:kickoff/core/widget/base_app_bar.dart';
import 'package:kickoff/core/widget/base_scaffold.dart';
import 'package:material_ui/material_ui.dart';

class RegisterView extends StatelessWidget with MapMixin {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (context) => sl<RegisterCubit>(),
      child: BaseScaffold(
        backgroundColor: AppColors.bgDark,
        withSafeArea: true,
        appBar: const BaseAppBar(),
        body: BlocListener<RegisterCubit, RegisterState>(
          listener: (context, state) {
            switch (state) {
              case RegisterSuccess():
                SnackBarUtil.showSuccess(context, context.locale.registerSuccess);
                Navigator.of(context).popUntil((route) => route.isFirst);
              case RegisterError(:final errorCode):
                SnackBarUtil.showError(context, mapCodeToMessage(context, errorCode));
            }
          },
          child: const RegisterBody(),
        ),
      ),
    );
  }
}