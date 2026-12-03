import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/feature/auth/cubit/auth_cubit.dart';
import 'package:kickoff/app/feature/auth/login/mixin/login_mixin.dart';
import 'package:kickoff/app/feature/auth/presentation/widget/auth_bottom_prompt_widget.dart';
import 'package:kickoff/app/feature/auth/presentation/widget/auth_header_widget.dart';
import 'package:kickoff/core/constant/app_colors.dart';
import 'package:kickoff/core/constant/app_typography.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:kickoff/core/util/snack_bar_util.dart';
import 'package:kickoff/core/widget/base_app_bar.dart';
import 'package:kickoff/core/widget/base_button.dart';
import 'package:kickoff/core/widget/base_email_textfield.dart';
import 'package:kickoff/core/widget/base_password_textfield.dart';
import 'package:kickoff/core/widget/base_scaffold.dart';
import 'package:material_ui/material_ui.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> with LoginMixin {
  @override
  Widget build(BuildContext context) {
    return BaseScaffold(
      backgroundColor: AppColors.bgDark,
      withSafeArea: true,
      appBar: const BaseAppBar(backgroundColor: Colors.transparent, iconColor: AppColors.accent),
      body: BlocListener<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is Authenticated) { onLoginSuccess(context); }
          else if (state is AuthError) { SnackBarUtil.showError(context, state.message); }
        },
        child: Form(
          key: formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const AuthHeaderWidget(title: 'Welcome Back!', description: 'Sign in to access your favorite matches and notifications.'),
                const SizedBox(height: 32),
                BaseEmailTextField(controller: emailController, labelText: 'E-mail', hintText: 'user@example.com'),
                const SizedBox(height: 16),
                BasePasswordTextField(
                  controller: passwordController,
                  labelText: 'Password',
                  hintText: '********',
                  isObscure: isPasswordObscure,
                  onToggleVisibility: togglePasswordVisibility,
                ),
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () => navigateToResetPassword(context),
                    child: Text('Forgot Password?', style: AppTypography.s12W400.copyWith(color: AppColors.accent)),
                  ),
                ),
                const SizedBox(height: 24),
                BlocBuilder<AuthCubit, AuthState>(
                  builder: (context, state) {
                    final isLoading = state is AuthLoading;
                    return SizedBox(
                      width: double.infinity,
                      child: BaseButton(
                        borderRadius: 24,
                        title: 'Sign In',
                        isLoading: isLoading,
                        color: AppColors.accent,
                        titleColor: Colors.black,
                        shadowColor: AppColors.accent,
                        onTap: () => onLoginPressed(context),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 24),
                AuthBottomPromptWidget(promptText: "Don't have an account? ", actionText: 'Register', onTap: () => navigateToRegister(context)),
              ],
            ).paddingAll(20),
          ),
        ),
      ),
    );
  }
}
