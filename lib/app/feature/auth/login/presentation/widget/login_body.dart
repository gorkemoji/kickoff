import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/app/common/model/base_button_model.dart';
import 'package:kickoff/app/common/widget/base_button.dart';
import 'package:kickoff/app/common/widget/base_email_textfield.dart';
import 'package:kickoff/app/common/widget/base_password_textfield.dart';
import 'package:kickoff/app/feature/auth/login/presentation/cubit/login_cubit.dart';
import 'package:kickoff/app/feature/auth/presentation/widget/auth_bottom_prompt_widget.dart';
import 'package:kickoff/app/feature/auth/presentation/widget/auth_header_widget.dart';
import 'package:kickoff/app/feature/auth/reset_password/presentation/view/reset_password_view.dart';
import 'package:kickoff/core/constant/app_border_radius.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/exception/l10n_extension.dart';
import 'package:kickoff/core/util/navigator_util.dart';
import 'package:material_ui/material_ui.dart';

class LoginBody extends StatelessWidget {
  const LoginBody({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<LoginCubit>();

    return Form(
      key: cubit.formKey,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AuthHeaderWidget(
              title: context.locale.welcomeBack,
              description: context.locale.signInDescription,
            ),
            AppSpacing.xxl.vertical,
            BaseEmailTextField(
              controller: cubit.emailController,
              labelText: context.locale.email,
              hintText: context.locale.emailHint,
            ),
            AppSpacing.lg.vertical,
            BlocBuilder<LoginCubit, LoginState>(
              builder: (context, state) {
                return BasePasswordTextField(
                  controller: cubit.passwordController,
                  labelText: context.locale.password,
                  hintText: context.locale.passwordHint,
                  isObscure: state.isPasswordObscure,
                  onToggleVisibility: () => cubit.togglePasswordVisibility(),
                );
              },
            ),
            AppSpacing.sm.vertical,
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () => NavigatorUtil.push(context, const ResetPasswordView()),
                child: Text(
                  context.locale.forgotPassword,
                  style: AppTypography.s12W400.copyWith(color: AppColors.accent),
                ),
              ),
            ),
            AppSpacing.sm.vertical,
            BlocBuilder<LoginCubit, LoginState>(
              builder: (context, state) {
                return SizedBox(
                  width: double.infinity,
                  child: BaseButton(
                    model: BaseButtonModel(
                      borderRadius: AppBorderRadius.extraLarge.value,
                      title: context.locale.signIn,
                      isLoading: state is LoginLoading,
                      onTap: () {
                        if (cubit.formKey.currentState?.validate() ?? false) {
                          cubit.login();
                        }
                      },
                    ),
                  ),
                );
              },
            ),
            AppSpacing.xl.vertical,
            AuthBottomPromptWidget(
              promptText: context.locale.dontHaveAccount,
              actionText: context.locale.signUp,
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }
}
