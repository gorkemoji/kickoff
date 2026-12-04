import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/feature/auth/presentation/cubit/auth_cubit.dart';
import 'package:kickoff/app/feature/auth/reset_password/presentation/reset_password_screen.dart';
import 'package:material_ui/material_ui.dart';

mixin ResetPasswordMixin on State<ResetPasswordScreen> {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  void onResetPasswordPressed(BuildContext context) {
    if (formKey.currentState?.validate() ?? false) {
      context.read<AuthCubit>().sendPasswordReset(email: emailController.text);
    }
  }
}