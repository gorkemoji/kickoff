import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/feature/auth/cubit/auth_cubit.dart';
import 'package:kickoff/app/feature/auth/presentation/widget/auth_bottom_prompt_widget.dart';
import 'package:kickoff/app/feature/auth/presentation/widget/auth_header_widget.dart';
import 'package:kickoff/app/feature/auth/register/mixin/register_mixin.dart';
import 'package:kickoff/core/constant/app_colors.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:kickoff/core/util/snack_bar_util.dart';
import 'package:kickoff/core/widget/base_app_bar.dart';
import 'package:kickoff/core/widget/base_button.dart';
import 'package:kickoff/core/widget/base_email_textfield.dart';
import 'package:kickoff/core/widget/base_password_textfield.dart';
import 'package:kickoff/core/widget/base_scaffold.dart';
import 'package:material_ui/material_ui.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> with RegisterMixin {
  @override
  Widget build(BuildContext context) {
    return BaseScaffold(
      backgroundColor: AppColors.bgDark,
      withSafeArea: true,
      appBar: const BaseAppBar(backgroundColor: Colors.transparent),
      body: BlocListener<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is Authenticated) { navigateToLogin(context); }
          else if (state is AuthError) { SnackBarUtil.showError(context, state.message); }
        },
        child: Form(
          key: formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const AuthHeaderWidget(
                  title: 'Join Kickoff!',
                  description: 'Create an account to follow live scores and customize your match feed.',
                ),
                const SizedBox(height: 32),
                BaseEmailTextField(controller: emailController, labelText: 'Email', hintText: 'user@example.com'),
                const SizedBox(height: 16),
                BasePasswordTextField(
                  controller: passwordController,
                  labelText: 'Password',
                  hintText: '********',
                  isObscure: isPasswordObscure,
                  onToggleVisibility: togglePasswordVisibility,
                ),
                const SizedBox(height: 16),
                BasePasswordTextField(
                  controller: confirmPasswordController,
                  labelText: 'Confirm Password',
                  hintText: '********',
                  isObscure: isConfirmPasswordObscure,
                  onToggleVisibility: toggleConfirmPasswordVisibility,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) return 'Please confirm your password';
                    if (value.trim() != passwordController.text.trim()) return 'Passwords do not match';
                    return null;
                  },
                ),
                const SizedBox(height: 32),
                BlocBuilder<AuthCubit, AuthState>(
                  builder: (context, state) {
                    final isLoading = state is AuthLoading;
                    return SizedBox(
                      width: double.infinity,
                      child: BaseButton(
                        borderRadius: 24,
                        title: 'Register',
                        isLoading: isLoading,
                        color: AppColors.accent,
                        titleColor: Colors.black,
                        shadowColor: AppColors.accent,
                        onTap: () => onRegisterPressed(context),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 24),
                AuthBottomPromptWidget(promptText: 'Already have an account? ', actionText: 'Sign In', onTap: () => navigateToLogin(context)),
              ],
            ).paddingAll(20),
          ),
        ),
      ),
    );
  }
}
