import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/feature/auth/cubit/auth_cubit.dart';
import 'package:kickoff/app/feature/auth/presentation/widget/auth_header_widget.dart';
import 'package:kickoff/app/feature/auth/reset_password/mixin/reset_password_mixin.dart';
import 'package:kickoff/core/constant/app_colors.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:kickoff/core/util/snack_bar_util.dart';
import 'package:kickoff/core/widget/base_app_bar.dart';
import 'package:kickoff/core/widget/base_button.dart';
import 'package:kickoff/core/widget/base_email_textfield.dart';
import 'package:kickoff/core/widget/base_scaffold.dart';
import 'package:material_ui/material_ui.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> with ResetPasswordMixin {
  @override
  Widget build(BuildContext context) {
    return BaseScaffold(
      backgroundColor: AppColors.bgDark,
      withSafeArea: true,
      appBar: const BaseAppBar(backgroundColor: Colors.transparent, iconColor: AppColors.accent),
      body: BlocListener<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthSuccess && state.message != null) { SnackBarUtil.showSuccess(context, state.message!); }
          else if (state is AuthError) { SnackBarUtil.showError(context, state.message); }
        },
        child: Form(
          key: formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const AuthHeaderWidget(
                  title: 'Forgot Password?',
                  description: 'Enter your email address and we will send you a password reset link.',
                ),
                const SizedBox(height: 32),
                BaseEmailTextField(controller: emailController, labelText: 'E-mail', hintText: 'user@example.com'),
                const SizedBox(height: 32),
                BlocBuilder<AuthCubit, AuthState>(
                  builder: (context, state) {
                    final isLoading = state is AuthLoading;
                    return SizedBox(
                      width: double.infinity,
                      child: BaseButton(
                        borderRadius: 24,
                        title: 'Send Reset Link',
                        isLoading: isLoading,
                        color: AppColors.accent,
                        titleColor: Colors.black,
                        shadowColor: AppColors.accent,
                        onTap: () => onResetPasswordPressed(context),
                      ),
                    );
                  },
                ),
              ],
            ).paddingAll(20),
          ),
        ),
      ),
    );
  }
}
