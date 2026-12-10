import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/core/exception/firebase_exception_mapper.dart';
import 'package:kickoff/core/service/auth_service.dart';
import 'package:material_ui/material_ui.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final AuthService _authService;

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  LoginCubit(this._authService) : super(const LoginInitial());

  void togglePasswordVisibility() {
    emit(LoginFormUpdated(isPasswordObscure: !state.isPasswordObscure));
  }

  Future<void> login() async {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      emit(LoginError(errorCode: 'fill_all_fields', isPasswordObscure: state.isPasswordObscure));
      return;
    }

    emit(LoginLoading(isPasswordObscure: state.isPasswordObscure));

    try {
      final credential = await _authService.signInWithEmailAndPassword(email: email,
        password: password,
      );

      final user = credential?.user ?? _authService.currentUser;
      if (user != null) {
        emit(LoginSuccess(user: user, isPasswordObscure: state.isPasswordObscure));
      } else {
        emit(LoginError(errorCode: 'login_failed',
          isPasswordObscure: state.isPasswordObscure,
        ));
      }
    } catch (e) {
      final appException = FirebaseExceptionMapper.map(e);
      emit(LoginError(errorCode: appException.code ?? 'login_failed',
        isPasswordObscure: state.isPasswordObscure,
      ));
    }
  }

  @override
  Future<void> close() {
    emailController.dispose();
    passwordController.dispose();
    return super.close();
  }
}