import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/core/exception/firebase_exception_mapper.dart';
import 'package:kickoff/core/service/auth_service.dart';
import 'package:material_ui/material_ui.dart';

part 'reset_password_state.dart';

class ResetPasswordCubit extends Cubit<ResetPasswordState> {
  final AuthService _authService;

  final TextEditingController emailController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  ResetPasswordCubit(this._authService) : super(const ResetPasswordInitial());

  Future<void> sendPasswordReset() async {
    final email = emailController.text.trim();

    if (email.isEmpty) {
      emit(const ResetPasswordError('enter_email'));
      return;
    }

    emit(const ResetPasswordLoading());

    try {
      await _authService.sendPasswordResetEmail(email: email);
      emit(const ResetPasswordSuccess(
        'If an account exists for this email, a reset link has been sent.',
      ));
    } catch (e) {
      final appException = FirebaseExceptionMapper.map(e);
      emit(ResetPasswordError(appException.code ?? 'unexpectedError'));
    }
  }

  @override
  Future<void> close() {
    emailController.dispose();
    return super.close();
  }
}