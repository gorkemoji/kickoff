import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/core/exception/firebase_exception_mapper.dart';
import 'package:kickoff/core/service/auth_service.dart';
import 'package:material_ui/material_ui.dart';

part 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  final AuthService _authService;

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  RegisterCubit(this._authService) : super(const RegisterInitial());

  void togglePasswordVisibility() {
    emit(RegisterFormUpdated(isPasswordObscure: !state.isPasswordObscure,
      isConfirmPasswordObscure: state.isConfirmPasswordObscure,
    ));
  }

  void toggleConfirmPasswordVisibility() {
    emit(RegisterFormUpdated(isPasswordObscure: state.isPasswordObscure,
      isConfirmPasswordObscure: !state.isConfirmPasswordObscure,
    ));
  }

  Future<void> register() async {
    final trimmedEmail = emailController.text.trim();
    final trimmedPassword = passwordController.text.trim();
    final trimmedConfirm = confirmPasswordController.text.trim();

    if (trimmedEmail.isEmpty || trimmedPassword.isEmpty) {
      emit(RegisterError(errorCode: 'fill_all_fields',
        isPasswordObscure: state.isPasswordObscure,
        isConfirmPasswordObscure: state.isConfirmPasswordObscure,
      ));
      return;
    }

    if (trimmedPassword != trimmedConfirm) {
      emit(RegisterError(errorCode: 'passwords_dont_match',
        isPasswordObscure: state.isPasswordObscure,
        isConfirmPasswordObscure: state.isConfirmPasswordObscure,
      ));
      return;
    }

    emit(RegisterLoading(isPasswordObscure: state.isPasswordObscure,
      isConfirmPasswordObscure: state.isConfirmPasswordObscure,
    ));

    try {
      final credential = await _authService.createUserWithEmailAndPassword(email: trimmedEmail,
        password: trimmedPassword,
      );

      final user = credential?.user ?? _authService.currentUser;
      if (user != null) {
        emit(RegisterSuccess(user: user,
          isPasswordObscure: state.isPasswordObscure,
          isConfirmPasswordObscure: state.isConfirmPasswordObscure,
        ));
      } else {
        emit(RegisterError(errorCode: 'registration_failed',
          isPasswordObscure: state.isPasswordObscure,
          isConfirmPasswordObscure: state.isConfirmPasswordObscure,
        ));
      }
    } catch (e) {
      final appException = FirebaseExceptionMapper.map(e);
      emit(RegisterError(
        errorCode: appException.code ?? 'registration_failed',
        isPasswordObscure: state.isPasswordObscure,
        isConfirmPasswordObscure: state.isConfirmPasswordObscure,
      ));
    }
  }

  @override
  Future<void> close() {
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    return super.close();
  }
}