import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/common/model/base_button_model.dart';
import 'package:kickoff/app/common/widget/base_button.dart';
import 'package:kickoff/app/common/widget/base_email_textfield.dart';
import 'package:kickoff/app/common/widget/base_password_textfield.dart';
import 'package:kickoff/app/feature/auth/login/presentation/view/login_view.dart';
import 'package:kickoff/app/feature/auth/presentation/widget/auth_bottom_prompt_widget.dart';
import 'package:kickoff/app/feature/auth/presentation/widget/auth_header_widget.dart';
import 'package:kickoff/app/feature/auth/register/presentation/cubit/register_cubit.dart';
import 'package:kickoff/core/constant/app_border_radius.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/exception/l10n_extension.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:kickoff/core/util/navigator_util.dart';
import 'package:material_ui/material_ui.dart';

class RegisterBody extends StatelessWidget {
  const RegisterBody({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<RegisterCubit>();

    return Form(
      key: cubit.formKey,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AuthHeaderWidget(
              title: context.locale.createAccount,
              description: context.locale.signUpDescription,
            ),
            AppSpacing.xxl.vertical,
            BaseEmailTextField(
              controller: cubit.emailController,
              labelText: context.locale.email,
              hintText: context.locale.emailHint,
            ),
            AppSpacing.lg.vertical,
            BlocBuilder<RegisterCubit, RegisterState>(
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
            AppSpacing.lg.vertical,
            BlocBuilder<RegisterCubit, RegisterState>(
              builder: (context, state) {
                return BasePasswordTextField(
                  controller: cubit.confirmPasswordController,
                  labelText: context.locale.password,
                  hintText: context.locale.passwordHint,
                  isObscure: state.isConfirmPasswordObscure,
                  onToggleVisibility: () => cubit.toggleConfirmPasswordVisibility(),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) return context.locale.password_confirm;
                    if (value.trim() != cubit.passwordController.text.trim()) return context.locale.password_not_match;
                    return null;
                  },
                );
              },
            ),
            AppSpacing.xxl.vertical,
            BlocBuilder<RegisterCubit, RegisterState>(
              builder: (context, state) {
                return SizedBox(
                  width: double.infinity,
                  child: BaseButton(
                    model: BaseButtonModel(
                      borderRadius: AppBorderRadius.extraLarge.value,
                      title: context.locale.signUp,
                      isLoading: state is RegisterLoading,
                      onTap: () {
                        if (cubit.formKey.currentState?.validate() ?? false) {
                          cubit.register();
                        }
                      },
                    ),
                  ),
                );
              },
            ),
            AppSpacing.xl.vertical,
            AuthBottomPromptWidget(
              promptText: context.locale.alreadyHaveAccount,
              actionText: context.locale.signIn,
              onTap: () => NavigatorUtil.push(context, const LoginView()),
            ),
          ],
        ).paddingSymmetric(horizontal: AppSpacing.md.value),
      ),
    );
  }
}
