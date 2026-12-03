import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/feature/auth/cubit/auth_cubit.dart';
import 'package:kickoff/app/feature/auth/login/presentation/login_screen.dart';
import 'package:kickoff/app/feature/auth/register/presentation/register_screen.dart';
import 'package:kickoff/app/feature/auth/reset_password/presentation/reset_password_screen.dart';
import 'package:kickoff/core/util/navigator_util.dart';
import 'package:material_ui/material_ui.dart';

mixin LoginMixin on State<LoginScreen> {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool isPasswordObscure = true;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void togglePasswordVisibility() => setState(() { isPasswordObscure = !isPasswordObscure; });

  void onLoginPressed(BuildContext context) {
    if (formKey.currentState?.validate() ?? false) {
      context.read<AuthCubit>().login(email: emailController.text, password: passwordController.text);
    }
  }

  void onLoginSuccess(BuildContext context) => Navigator.of(context).popUntil((route) => route.isFirst);
  void navigateToRegister(BuildContext context) => Navigator.pop(context);
  void navigateToResetPassword(BuildContext context) => NavigatorUtil.push(context, const ResetPasswordScreen());
}