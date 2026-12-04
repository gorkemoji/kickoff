import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/feature/auth/login/presentation/view/login_screen.dart';
import 'package:kickoff/app/feature/auth/presentation/cubit/auth_cubit.dart';
import 'package:kickoff/app/feature/auth/register/presentation/register_screen.dart';
import 'package:kickoff/core/util/navigator_util.dart';
import 'package:material_ui/material_ui.dart';

mixin RegisterMixin on State<RegisterScreen> {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  bool isPasswordObscure = true;
  bool isConfirmPasswordObscure = true;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  void togglePasswordVisibility() => setState(() { isPasswordObscure = !isPasswordObscure; });
  void toggleConfirmPasswordVisibility() => setState(() { isConfirmPasswordObscure = !isConfirmPasswordObscure; });

  void onRegisterPressed(BuildContext context) {
    if (formKey.currentState?.validate() ?? false) {
      context.read<AuthCubit>().register(email: emailController.text, password: passwordController.text);
    }
  }

  void navigateToLogin(BuildContext context) => NavigatorUtil.push(context, const LoginScreen());
}